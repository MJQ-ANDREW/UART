`timescale 1ns / 1ps


module UART#(
    localparam CLOCK_RATE = 100_000_000, 
    localparam BAUD_RATE = 9600, 
    localparam ERROR_COUNT = 2, //  оличество возможных ошибок основного автомата
    localparam DIGIT_COUNT = 4 // –азр€дность входных данных, представленных в 16-ричном виде
)
(
    input clk, 
    input RsRx, 
    output RsTx 
);

wire [15:0] FSM_Data_Input; 
wire RI; 
wire RO; 
wire [31:0] FSM_Data_Output; 
wire err; 
wire reset;

UART_Input_Manager #(.DIGIT_COUNT(DIGIT_COUNT)) uart_input_manager(
    .clk(clk), 
    .reset(reset),
    .RsRx(RsRx),
    .out(FSM_Data_Input),
    .ready_out(RI) 
);

algor aut(
    .clk(clk),
    .re(reset),
    .RI(RI),
    .RO(RO),
    .data(FSM_Data_Input),
    .res(FSM_Data_Output),
    .err(err)
);

wire error_mode; assign error_mode = err == 0;

UART_Output_Manager #(.ERROR_COUNT(ERROR_COUNT)) uart_output_manager(
    .clk(clk), 
    .reset(reset),
    .ready_in(RO), //RO
    .data_in(FSM_Data_Output), //FSM_Data_Output
    .error_in(err),
    .error_mode(error_mode),
    .RsTx(RsTx)
);

endmodule
