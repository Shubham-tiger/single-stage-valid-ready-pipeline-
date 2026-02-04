`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.02.2026 00:50:48
// Design Name: 
// Module Name: single_stage_pipeline
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module single_stage_pipeline #(
    parameter DATA_WIDTH = 32
)(
    input  logic                  clk,
    input  logic                  rst_n,

    // Input interface
    input  logic                  in_valid,
    output logic                  in_ready,
    input  logic [DATA_WIDTH-1:0] in_data,

    // Output interface
    output logic                  out_valid,
    input  logic                  out_ready,
    output logic [DATA_WIDTH-1:0] out_data
);

    logic [DATA_WIDTH-1:0] data_reg;
    logic                  full;

    // Ready when buffer is empty OR output is consuming data
    assign in_ready  = ~full || (out_ready);

    // Output valid when buffer is full
    assign out_valid = full;
    assign out_data  = data_reg;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            full     <= 1'b0;
            data_reg <= '0;
        end
        else begin
            case ({in_valid && in_ready, out_valid && out_ready})

                // 00: no input, no output
                2'b00: begin
                    full <= full;
                end

                // 01: output consumes data
                2'b01: begin
                    full <= 1'b0;
                end

                // 10: input writes data
                2'b10: begin
                    data_reg <= in_data;
                    full     <= 1'b1;
                end

                // 11: simultaneous input and output (pass-through)
                2'b11: begin
                    data_reg <= in_data;
                    full     <= 1'b1;
                end

            endcase
        end
    end

endmodule

