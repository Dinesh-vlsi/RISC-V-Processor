module tt_um_dinesh_risc_cpu (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);

assign uo_out = ui_in;
assign uio_out = 8'b0;
assign uio_oe  = 8'b0;

endmodule
