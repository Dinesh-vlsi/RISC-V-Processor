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

reg [7:0] regfile [0:3];
reg [7:0] pc;
reg [7:0] result;

wire reset = ~rst_n;

reg [7:0] rom [0:15];

initial begin
    rom[0] = 8'b00010001; // ADD R0,R1
    rom[1] = 8'b00100010; // SUB R0,R2
    rom[2] = 8'b00110011; // AND R0,R3
    rom[3] = 8'b01000001; // OR  R0,R1
    rom[4] = 8'b11110000; // HALT
end

wire [7:0] instr;

assign instr = rom[pc];

wire [3:0] opcode;
wire [1:0] rs;

assign opcode = instr[7:4];
assign rs     = instr[1:0];

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        pc <= 0;

        regfile[0] <= 8'd10;
        regfile[1] <= 8'd20;
        regfile[2] <= 8'd5;
        regfile[3] <= 8'd3;

        result <= 0;
    end
    else
    begin
        case(opcode)

        4'b0001:
            result <= regfile[0] + regfile[rs];

        4'b0010:
            result <= regfile[0] - regfile[rs];

        4'b0011:
            result <= regfile[0] & regfile[rs];

        4'b0100:
            result <= regfile[0] | regfile[rs];

        4'b0101:
            result <= regfile[0] ^ regfile[rs];

        4'b1111:
            result <= result;

        default:
            result <= 8'h00;

        endcase

        if(opcode != 4'b1111)
            pc <= pc + 1;
    end
end

assign uo_out = result;

assign uio_out = 8'b0;
assign uio_oe  = 8'b0;

endmodule
