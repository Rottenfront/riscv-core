module bitAdder (
    input logic a,
    b,
    c,

    output logic result,
    carry
);
    assign result = a ^ b ^ c;
    assign carry  = (a & b) | (a & c) | (b & c);
endmodule

module rippleCarryAdder #(
    parameter int N = 32

) (
    input logic [N-1:0] a,
    b,
    input logic c,
    output logic [N-1:0] result,
    output logic carry
);
    logic [N:0] carries;

    assign carries[0] = c;
    assign carry = carries[N];

    generate
        for (genvar i = 0; i < N; ++i) begin : gen_adder
            bitAdder adder (
                .a     (a[i]),
                .b     (b[i]),
                .c     (carries[i]),
                .result(result[i]),
                .carry (carries[i+1])
            );
        end
    endgenerate
endmodule

module adder #(
    parameter int N = 32
) (
    input logic [N-1:0] a,
    b,
    input logic c,
    output logic [N-1:0] result,
    output logic carry
);
    assign {carry, result} = {1'b0, a} + {1'b0, b} + {32'b0, c};
endmodule

module constLShift #(
    parameter int unsigned shift = 0
) (
    input logic [31:0] a,

    output logic [31:0] result
);

    if (shift >= 32) assign result = 32'b0;
    else assign result = {a[31-shift:0], {shift{1'b0}}};
endmodule

