// Pipelined 32x32 -> 64 multiplier for CPU7B (SoC2).
//
// Two 32-bit operands, sign-extended to 33 bits when mul_signed (so one
// datapath covers signed and unsigned 32x32 multiplication), and a 64-bit
// product. Three-cycle schedule, started by mul_validin in the E stage:
//   cycle 0 (E) : capture operands and controls (opa/opb are the bypassed operands)
//   cycle 1     : four 17x17 signed partial products in DSP blocks; pp1 + pp2
//   cycle 2     : one carry-save add + one 64-bit add; hi/lo select, sign-extend
// mul_done is high in cycle 2; mul_res_out is valid in that cycle only.
//
//   A = Ah * 2^16 + Al,  B = Bh * 2^16 + Bl   (Ah/Bh signed 17-bit, Al/Bl 16-bit)
//   P = (Ah*Bh) * 2^32 + (Ah*Bl + Al*Bh) * 2^16 + Al*Bl
//
// Output:
//   mul_short            : 32-bit result (mul.w / mulh.w / mulh.wu),
//                          sign-extended to 64 bits; mul_hi selects the high word.
//   !mul_short           : full 64-bit product; with mul_double && mul_hi, the
//                          high 64 bits of the sign/zero-extended 64x64 product.
module mul (
    input  wire        clk,
    input  wire        rstn,

    input  wire        mul_validin,
    input  wire [31:0] opa,
    input  wire [31:0] opb,
    input  wire        mul_signed,
    input  wire        mul_double,
    input  wire        mul_hi,
    input  wire        mul_short,

    output wire [63:0] mul_res_out,
    output wire        mul_done
);

    // ---------------- cycle 0 -> 1: operand capture ----------------
    reg [32:0] opa_s1, opb_s1;       // sign/zero-extended operands
    reg        sgn_s1, dbl_s1, hi_s1, short_s1;
    reg        vld_s1, vld_s2;

    always @(posedge clk) begin
        if (!rstn) begin
            vld_s1 <= 1'b0;
            vld_s2 <= 1'b0;
        end else begin
            vld_s1 <= mul_validin;
            vld_s2 <= vld_s1;
        end
    end

    always @(posedge clk) begin
        if (mul_validin) begin
            opa_s1   <= {mul_signed & opa[31], opa};
            opb_s1   <= {mul_signed & opb[31], opb};
            sgn_s1   <= mul_signed;
            dbl_s1   <= mul_double;
            hi_s1    <= mul_hi;
            short_s1 <= mul_short;
        end
    end

    // ---------------- cycle 1: partial products (DSP blocks) ----------------
    wire signed [16:0] ah = opa_s1[32:16];
    wire signed [16:0] al = {1'b0, opa_s1[15:0]};
    wire signed [16:0] bh = opb_s1[32:16];
    wire signed [16:0] bl = {1'b0, opb_s1[15:0]};

    wire signed [33:0] pp0 = al * bl;
    wire signed [33:0] pp1 = ah * bl;
    wire signed [33:0] pp2 = al * bh;
    wire signed [33:0] pp3 = ah * bh;
    wire signed [34:0] pp12 = {pp1[33], pp1} + {pp2[33], pp2};

    reg [31:0] pp0_s2;
    reg [34:0] pp12_s2;
    reg [33:0] pp3_s2;
    reg        sgn_s2, dbl_s2, hi_s2, short_s2;

    always @(posedge clk) begin
        if (vld_s1) begin
            pp0_s2   <= pp0[31:0];
            pp12_s2  <= pp12;
            pp3_s2   <= pp3;
            sgn_s2   <= sgn_s1;
            dbl_s2   <= dbl_s1;
            hi_s2    <= hi_s1;
            short_s2 <= short_s1;
        end
    end

    // ---------------- cycle 2: final sum and selection ----------------
    // P = pp3 * 2^32 + pp12 * 2^16 + pp0  (mod 2^64), one CSA level + one adder
    wire [63:0] t0 = {32'b0, pp0_s2};
    wire [63:0] t1 = {{13{pp12_s2[34]}}, pp12_s2, 16'b0};
    wire [63:0] t2 = {pp3_s2[31:0], 32'b0};

    wire [63:0] csa_s = t0 ^ t1 ^ t2;
    wire [63:0] csa_c = (t0 & t1) | (t0 & t2) | (t1 & t2);
    wire [63:0] prod  = csa_s + {csa_c[62:0], 1'b0};

    reg [63:0] res;
    always @(*) begin
        if (short_s2)
            res = hi_s2 ? {{32{prod[63]}}, prod[63:32]}
                        : {{32{prod[31]}}, prod[31:0]};
        else if (dbl_s2 && hi_s2)
            res = {64{prod[63] & sgn_s2}};
        else
            res = prod;
    end

    assign mul_res_out = res;
    assign mul_done    = vld_s2;

endmodule
