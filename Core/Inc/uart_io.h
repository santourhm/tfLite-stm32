#ifndef INC_UART_IO_H_
#define INC_UART_IO_H_

/**
 * @brief Initialize interrupt-driven UART I/O (TX ring buffer + RX ring buffer).
 *        Must be called after MX_USART3_UART_Init().
 *        After this, printf/scanf are forwarded through USART3 via interrupts.
 */
void UART_IO_Init(void);

#endif /* INC_UART_IO_H_ */
