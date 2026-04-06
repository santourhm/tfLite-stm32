/**
 * @file    uart_io.c
 * @brief   Interrupt-driven UART I/O — redirects printf/scanf to USART3.
 *
 * TX path:  __io_putchar  ->  TX ring buffer  ->  HAL_UART_Transmit_IT  ->  TxCpltCallback
 * RX path:  HAL_UART_Receive_IT  ->  RxCpltCallback  ->  RX ring buffer  ->  __io_getchar
 *
 * syscalls.c already routes:
 *   _write (printf)  ->  __io_putchar
 *   _read  (scanf)   ->  __io_getchar
 */

#include "uart_io.h"
#include "main.h"
#include <stdint.h>

/* ---- configuration ---------------------------------------------------- */
#define TX_BUF_SIZE  256u
#define RX_BUF_SIZE  256u

/* ---- TX state ---------------------------------------------------------- */
static uint8_t  tx_buf[TX_BUF_SIZE];
static volatile uint16_t tx_head = 0;   /* written by __io_putchar (foreground) */
static volatile uint16_t tx_tail = 0;   /* read    by TxCpltCallback (ISR)      */
static volatile uint8_t  tx_busy = 0;   /* 1 while HAL TX in progress           */
static          uint8_t  tx_byte;       /* single byte handed to HAL each time  */

/* ---- RX state ---------------------------------------------------------- */
static uint8_t  rx_buf[RX_BUF_SIZE];
static volatile uint16_t rx_head = 0;   /* written by RxCpltCallback (ISR)      */
static volatile uint16_t rx_tail = 0;   /* read    by __io_getchar (foreground)  */
static          uint8_t  rx_byte;       /* HAL single-byte DMA target           */

extern UART_HandleTypeDef huart3;

/* ----------------------------------------------------------------------- */
void UART_IO_Init(void)
{
    /* Kick off the first 1-byte RX interrupt.  Each RxCpltCallback
       re-arms itself, so the RX pipeline runs continuously. */
    HAL_UART_Receive_IT(&huart3, &rx_byte, 1);
}

/* ---- TX callback ------------------------------------------------------ */
/**
 * Called by HAL when the previous byte has been fully shifted out.
 * If more data is waiting in the ring buffer, send the next byte;
 * otherwise clear the busy flag.
 */
void HAL_UART_TxCpltCallback(UART_HandleTypeDef *huart)
{
    if (huart->Instance != USART3)
        return;

    if (tx_tail != tx_head)
    {
        tx_byte = tx_buf[tx_tail];
        tx_tail = (uint16_t)((tx_tail + 1u) % TX_BUF_SIZE);
        HAL_UART_Transmit_IT(&huart3, &tx_byte, 1);
    }
    else
    {
        tx_busy = 0;
    }
}

/* ---- RX callback ------------------------------------------------------ */
/**
 * Called by HAL when one byte has been received into rx_byte.
 * Store it in the ring buffer and re-arm the interrupt.
 */
void HAL_UART_RxCpltCallback(UART_HandleTypeDef *huart)
{
    if (huart->Instance != USART3)
        return;

    uint16_t next = (uint16_t)((rx_head + 1u) % RX_BUF_SIZE);
    if (next != rx_tail)          /* drop byte if buffer full */
    {
        rx_buf[rx_head] = rx_byte;
        rx_head = next;
    }

    HAL_UART_Receive_IT(&huart3, &rx_byte, 1);
}

/* ---- stdio hooks ------------------------------------------------------ */

/**
 * @brief  Output one character over USART3 (called by _write → printf).
 *         Puts the byte into the TX ring buffer, then starts the HAL TX
 *         interrupt chain if it is not already running.
 */
int __io_putchar(int ch)
{
    uint16_t next = (uint16_t)((tx_head + 1u) % TX_BUF_SIZE);

    /* Block (spin) if the TX ring buffer is full — keeps printf simple. */
    while (next == tx_tail)
        ;

    tx_buf[tx_head] = (uint8_t)ch;
    tx_head = next;

    /* Critical section: start TX only if the ISR chain is idle. */
    __disable_irq();
    if (!tx_busy)
    {
        tx_busy  = 1;
        tx_byte  = tx_buf[tx_tail];
        tx_tail  = (uint16_t)((tx_tail + 1u) % TX_BUF_SIZE);
        HAL_UART_Transmit_IT(&huart3, &tx_byte, 1);
    }
    __enable_irq();

    return ch;
}

/**
 * @brief  Receive one character over USART3 (called by _read → scanf/getchar).
 *         Blocks until a byte is available in the RX ring buffer.
 */
int __io_getchar(void)
{
    while (rx_head == rx_tail)
        ;   /* wait for data from ISR */

    uint8_t byte = rx_buf[rx_tail];
    rx_tail = (uint16_t)((rx_tail + 1u) % RX_BUF_SIZE);
    return (int)byte;
}
