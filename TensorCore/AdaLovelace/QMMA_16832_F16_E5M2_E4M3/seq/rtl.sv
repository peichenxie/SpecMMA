module fdpa_adalovelace_qmma_16832_f16_e5m2_e4m3_seq (
    input wire clk,
    input wire [127:0] a,
    input wire [127:0] b,
    input wire [15:0] c,
    output logic [15:0] d
);
    localparam logic [31:0] AE = 5, AF = 2, BE = 4, BF = 3, F = 13, ZERO_EXP = 236;
    typedef logic [31:0] word_t;
    typedef struct packed {
        word_t mag;
        word_t expo;
        logic neg;
        logic isNan;
        logic isInf;
    } term_t;

    function automatic word_t maximum(input word_t x, input word_t y);
        maximum = (x < y) ? y : x;
    endfunction

    function automatic word_t lowMask(input word_t n);
        lowMask = (32'd1 << n) - 32'd1;
    endfunction

    function automatic term_t decode(input word_t bits, input word_t eb, input word_t fb, input word_t drop, input logic topFinite);
        word_t ex;
        word_t fr;
        word_t bias;
        logic special;
        word_t mag;
        word_t expo;
        logic neg;
        ex = (bits >> (fb + drop)) & lowMask(eb);
        fr = (bits >> drop) & lowMask(fb);
        bias = lowMask(eb - 32'd1);
        special = ex == lowMask(eb);
        mag = ex == 32'd0 ? fr : ((32'd1 << fb) | fr);
        expo = maximum(32'd1, ex) + 32'd256 - bias;
        neg = ((bits >> (eb + fb + drop)) & 32'd1) != 32'd0;
        decode = {mag, expo, neg, special && (topFinite ? fr == lowMask(fb) : fr != 32'd0),
                  special && !topFinite && fr == 32'd0};
    endfunction

    function automatic word_t rescale(input word_t x, input word_t fromFrac, input word_t toFrac);
        rescale = fromFrac <= toFrac ? (x << (toFrac - fromFrac)) : (x >> (fromFrac - toFrac));
    endfunction

    function automatic term_t carryTerm(input term_t c, input word_t fb, input word_t F, input word_t zeroExp);
        carryTerm = {rescale(c.mag, fb, F), c.mag == 32'd0 ? zeroExp : c.expo, c.neg, c.isNan, c.isInf};
    endfunction

    function automatic term_t productTerm(input term_t a, input term_t b, input word_t fracSum, input word_t F, input word_t zeroExp);
        word_t mag;
        word_t expo;
        logic invalid;
        mag = a.mag * b.mag;
        expo = mag == 32'd0 ? zeroExp : (a.expo + b.expo - 32'd256);
        invalid = a.isNan || b.isNan || (a.isInf && b.mag == 32'd0) || (b.isInf && a.mag == 32'd0);
        productTerm = {rescale(mag, fracSum, F), expo, a.neg != b.neg, invalid, a.isInf || b.isInf};
    endfunction

    function automatic word_t specialFlags(input term_t t);
        specialFlags = t.isNan ? 32'd1 : (t.isInf ? (t.neg ? 32'd4 : 32'd2) : 32'd0);
    endfunction

    function automatic word_t aligned(input term_t t, input word_t emax);
        word_t mag;
        mag = t.mag >> (emax - t.expo);
        aligned = t.neg ? (32'd0 - mag) : mag;
    endfunction

    function automatic word_t topBit(input word_t x);
        logic high16;
        logic high8;
        logic high4;
        logic high2;
        word_t a;
        word_t b;
        word_t c;
        word_t d;
        high16 = x >= 32'd65536;
        a = high16 ? (x >> 32'd16) : x;
        high8 = a >= 32'd256;
        b = high8 ? (a >> 32'd8) : a;
        high4 = b >= 32'd16;
        c = high4 ? (b >> 32'd4) : b;
        high2 = c >= 32'd4;
        d = high2 ? (c >> 32'd2) : c;
        topBit = (high16 ? 32'd16 : 32'd0) | (high8 ? 32'd8 : 32'd0) |
                 (high4 ? 32'd4 : 32'd0) | (high2 ? 32'd2 : 32'd0) |
                 (d >= 32'd2 ? 32'd1 : 32'd0);
    endfunction

    function automatic word_t quantize(input word_t mag, input word_t source, input word_t target, input logic rne);
        word_t sh;
        word_t kept;
        word_t guardPos;
        logic guardBit;
        logic sticky;
        logic increment;
        sh = target - source;
        kept = mag >> sh;
        guardPos = sh - 32'd1;
        guardBit = ((mag >> guardPos) & 32'd1) != 32'd0;
        sticky = (mag & lowMask(guardPos)) != 32'd0;
        increment = rne && guardBit && (sticky || (kept & 32'd1) != 32'd0);
        quantize = target <= source ? (mag << (source - target)) :
                   (kept + (increment ? 32'd1 : 32'd0));
    endfunction

    function automatic word_t encodeFinite(input word_t sumBits, input word_t emax, input word_t eb, input word_t fb, input word_t precision, input word_t F, input logic rne);
        logic neg;
        word_t mag;
        word_t bias;
        word_t sigBit;
        word_t peak;
        word_t scale;
        word_t rounded;
        logic carry;
        word_t sig;
        word_t ee;
        word_t signBits;
        word_t ex;
        neg = sumBits >= 32'd2147483648;
        mag = neg ? (32'd0 - sumBits) : sumBits;
        bias = lowMask(eb - 32'd1);
        sigBit = 32'd1 << precision;
        peak = topBit(mag) + emax - F;
        scale = maximum(peak, 32'd257 - bias);
        rounded = quantize(mag, emax + precision, scale + F, rne);
        carry = rounded >= (sigBit << 32'd1);
        sig = carry ? (rounded >> 32'd1) : rounded;
        ee = (scale - 32'd256 + bias) + (carry ? 32'd1 : 32'd0);
        signBits = neg ? (32'd1 << (eb + fb)) : 32'd0;
        ex = sig < sigBit ? 32'd0 : ee;
        encodeFinite = sig == 32'd0 ? 32'd0 :
                       (ee >= lowMask(eb) ? (signBits | (lowMask(eb) << fb)) :
                       (signBits | (ex << fb) | ((sig & lowMask(precision)) << (fb - precision))));
    endfunction

    function automatic word_t finish(input word_t sumBits, input word_t emax, input word_t flags, input word_t eb, input word_t fb, input word_t precision, input word_t F, input logic rne);
        word_t infBits;
        infBits = lowMask(eb) << fb;
        finish = (flags & 32'd1) != 32'd0 || (flags & 32'd6) == 32'd6 ? lowMask(eb + fb) :
                 (flags == 32'd2 ? infBits :
                 (flags == 32'd4 ? (infBits | (32'd1 << (eb + fb))) :
                 encodeFinite(sumBits, emax, eb, fb, precision, F, rne)));
    endfunction
    term_t carry, carry_q;
    wire [31:0] max_chain [0:16];
    wire [31:0] flag_chain [0:16];
    wire [31:0] sum_chain [0:16];
    word_t prepare_exp_q, prepare_flags_q;
    word_t sum_q, sum_exp_q, sum_flags_q;
    wire [31:0] result;

    assign carry = carryTerm(decode({16'b0, c}, 32'd5, 32'd10, 32'd0, 1'b0), 32'd10, F, ZERO_EXP);
    assign max_chain[0] = carry.expo;
    assign flag_chain[0] = specialFlags(carry);

    assign sum_chain[0] = aligned(carry_q, prepare_exp_q);
    for (genvar i = 0; i < 16; i = i + 1) begin : lane_stage
        wire [31:0] xa = {24'b0, a[i*8 +: 8]};
        wire [31:0] xb = {24'b0, b[i*8 +: 8]};
        term_t product, product_q;
        assign product = productTerm(decode(xa, AE, AF, 32'd0, 1'b0),
                                     decode(xb, BE, BF, 32'd0, 1'b1), AF + BF, F, ZERO_EXP);
        assign max_chain[i+1] = maximum(max_chain[i], product.expo);
        assign flag_chain[i+1] = flag_chain[i] | specialFlags(product);
        always_ff @(posedge clk) product_q <= product;
        assign sum_chain[i+1] = sum_chain[i] + aligned(product_q, prepare_exp_q);
    end

    assign result = finish(sum_q, sum_exp_q, sum_flags_q, 32'd5, 32'd10, 32'd10, F, 1'b1);
    always_ff @(posedge clk) begin
        carry_q         <= carry;
        prepare_exp_q   <= max_chain[16];
        prepare_flags_q <= flag_chain[16];
        sum_q           <= sum_chain[16];
        sum_exp_q       <= prepare_exp_q;
        sum_flags_q     <= prepare_flags_q;
        d               <= result[15:0];
    end
endmodule

module dpa_adalovelace_qmma_16832_f16_e5m2_e4m3_seq (
    input wire clk,
    input wire [255:0] a,
    input wire [255:0] b,
    input wire [15:0] c,
    output wire [15:0] d
);
    logic [127:0] a1_q0, a1_q1, a1_q2;
    logic [127:0] b1_q0, b1_q1, b1_q2;
    wire [15:0] carry1;

    always_ff @(posedge clk) begin
        a1_q0 <= a[128 +: 128];
        a1_q1 <= a1_q0;
        a1_q2 <= a1_q1;
        b1_q0 <= b[128 +: 128];
        b1_q1 <= b1_q0;
        b1_q2 <= b1_q1;
    end

    fdpa_adalovelace_qmma_16832_f16_e5m2_e4m3_seq group0(clk, a[0 +: 128], b[0 +: 128], c, carry1);
    fdpa_adalovelace_qmma_16832_f16_e5m2_e4m3_seq group1(clk, a1_q2, b1_q2, carry1, d);
endmodule

module mma_adalovelace_qmma_16832_f16_e5m2_e4m3_seq (
    input  wire          clk,
    input  wire          rst,
    input  wire          in_valid,
    input  wire [4095:0] a,
    input  wire [2047:0] b,
    input  wire [2047:0] c,
    output logic         out_valid,
    output wire [2047:0] d
);
    logic [4095:0] a_q;
    logic [2047:0] b_q;
    logic [2047:0] c_q;
    logic valid_q0, valid_q1, valid_q2, valid_q3, valid_q4, valid_q5;
    wire [2047:0] result_q;

    always_ff @(posedge clk) begin
        a_q       <= a;
        b_q       <= b;
        c_q       <= c;
        valid_q0  <= !rst && in_valid;
        valid_q1  <= !rst && valid_q0;
        valid_q2  <= !rst && valid_q1;
        valid_q3  <= !rst && valid_q2;
        valid_q4  <= !rst && valid_q3;
        valid_q5  <= !rst && valid_q4;
        out_valid <= !rst && valid_q5;
    end

    for (genvar r = 0; r < 16; r = r + 1) begin : row_cell
        for (genvar s = 0; s < 8; s = s + 1) begin : column_cell
            wire [255:0] column;
            for (genvar i = 0; i < 32; i = i + 1) begin : column_lane
                assign column[i*8 +: 8] = b_q[(i*8+s)*8 +: 8];
            end
            dpa_adalovelace_qmma_16832_f16_e5m2_e4m3_seq dot_cell(clk, a_q[r*256 +: 256], column,
                                  c_q[(r*8+s)*16 +: 16], result_q[(r*8+s)*16 +: 16]);
        end
    end

    assign d = out_valid ? result_q : 2048'b0;
endmodule
