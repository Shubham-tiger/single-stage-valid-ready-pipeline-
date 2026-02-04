`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.02.2026 00:51:53
// Design Name: 
// Module Name: single_stage_pipeline_tb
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


module single_stage_pipeline_tb;

    localparam DATA_WIDTH = 32;

    logic clk;
    logic rst_n;

    logic in_valid;
    logic in_ready;
    logic [DATA_WIDTH-1:0] in_data;

    logic out_valid;
    logic out_ready;
    logic [DATA_WIDTH-1:0] out_data;

    single_stage_pipeline #(
        .DATA_WIDTH(DATA_WIDTH)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .in_valid(in_valid),
        .in_ready(in_ready),
        .in_data(in_data),
        .out_valid(out_valid),
        .out_ready(out_ready),
        .out_data(out_data)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst_n = 0;

        in_valid = 0;
        in_data  = 0;
        out_ready = 0;

        // Reset
        #20;
        rst_n = 1;

        // -------- Test 1: Normal transfer --------
        @(posedge clk);
        in_valid = 1;
        in_data  = 32'hA5A5A5A5;
        out_ready = 1;

        @(posedge clk);
        in_valid = 0;

        // -------- Test 2: Backpressure --------
        @(posedge clk);
        in_valid = 1;
        in_data  = 32'hDEADBEEF;
        out_ready = 0;   // Stall output

        repeat (3) @(posedge clk);

        out_ready = 1;   // Release stall
        in_valid  = 0;

        // -------- Test 3: Continuous streaming --------
        repeat (5) begin
            @(posedge clk);
            in_valid = 1;
            in_data  = $random;
            out_ready = 1;
        end

        @(posedge clk);
        in_valid = 0;

        #50;
        $finish;
    end

endmodule

