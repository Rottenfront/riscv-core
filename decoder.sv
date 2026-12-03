module commandDecoder (
    input logic [31:0] cmd,

    output logic [6:0] opcode,

    output logic [4:0] rd,
    output logic [4:0] rs1,
    output logic [4:0] rs2,

    output logic [2:0] funct3,
    output logic [6:0] funct7,

    output logic [31:0] bimm12,
    output logic [11:0] iimm12,
    output logic [11:0] simm12,
    output logic [19:0] uimm20,
    output logic [20:0] jimm20
);
    assign opcode = cmd[6:0];

    assign funct3 = cmd[14:12];

    assign funct7 = cmd[31:25];

    assign bimm12 = {{19{cmd[31]}}, cmd[31], cmd[7], cmd[30:25], cmd[11:8], 1'b0};

    assign rd = cmd[11:7];
    assign rs1 = cmd[19:15];
    assign rs2 = cmd[24:20];

    assign simm12 = {cmd[31:25], cmd[11:7]};
    assign iimm12 = cmd[31:20];
    assign uimm20 = cmd[31:12];

    assign jimm20 = {cmd[31], cmd[19:12], cmd[20], cmd[30:21], 1'b0};
endmodule
