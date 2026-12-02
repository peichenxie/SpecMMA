module adalovelace_qmma_16832_f16_e4m3_e5m2_comb_core #(
    parameter integer L = 8, AW = 16, BW = 16,
    parameter logic [31:0] AE = 5, AF = 10, ADROP = 0,
    parameter logic [31:0] BE = 5, BF = 10, BDROP = 0,
    parameter bit ATOP = 0, BTOP = 0,
    parameter logic [31:0] CE = 8, CF = 23, DE = 8, DF = 23,
    parameter logic [31:0] F = 24, PRECISION = 23, ZERO_EXP = 124,
    parameter bit RNE = 0
) (
    input  wire [L*AW-1:0] a,
    input  wire [L*BW-1:0] b,
    input  wire [31:0] c,
    output wire [31:0] d
);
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
    term_t c_term;
    wire [31:0] max_chain [0:L];
    wire [31:0] flag_chain [0:L];
    wire [31:0] sum_chain [0:L];

    assign c_term = carryTerm(decode(c, CE, CF, 32'd0, 1'b0), CF, F, ZERO_EXP);
    assign max_chain[0] = c_term.expo;
    assign flag_chain[0] = specialFlags(c_term);
    assign sum_chain[0] = aligned(c_term, max_chain[L]);
    for (genvar i = 0; i < L; i = i + 1) begin : lane_stage
        wire [31:0] xa = {{(32-AW){1'b0}}, a[i*AW +: AW]};
        wire [31:0] xb = {{(32-BW){1'b0}}, b[i*BW +: BW]};
        term_t product;
        assign product = productTerm(decode(xa, AE, AF, ADROP, ATOP),
                                     decode(xb, BE, BF, BDROP, BTOP), AF + BF, F, ZERO_EXP);
        assign max_chain[i+1] = maximum(max_chain[i], product.expo);
        assign flag_chain[i+1] = flag_chain[i] | specialFlags(product);
        assign sum_chain[i+1] = sum_chain[i] + aligned(product, max_chain[L]);
    end
    assign d = finish(sum_chain[L], max_chain[L], flag_chain[L], DE, DF, PRECISION, F, RNE);
endmodule

module fdpa_adalovelace_qmma_16832_f16_e4m3_e5m2_comb (
    input wire [127:0] a,
    input wire [127:0] b,
    input wire [15:0] c,
    output wire [15:0] d
);
    wire [31:0] result;
    adalovelace_qmma_16832_f16_e4m3_e5m2_comb_core #(.L(16), .AW(8), .BW(8), .AE(32'd4), .AF(32'd3),
        .ADROP(32'd0), .BE(32'd5), .BF(32'd2), .BDROP(32'd0), .CE(32'd5),
        .CF(32'd10), .DE(32'd5), .DF(32'd10), .F(32'd13), .PRECISION(32'd10),
        .ZERO_EXP(32'd236), .ATOP(1'b1), .BTOP(1'b0), .RNE(1'b1)) stage(a, b, {16'b0, c}, result);
    assign d = result[15:0];
endmodule

module dpa_adalovelace_qmma_16832_f16_e4m3_e5m2_comb (
    input wire [255:0] a,
    input wire [255:0] b,
    input wire [15:0] c,
    output wire [15:0] d
);
    wire [31:0] carry [0:2];
    assign carry[0] = {16'b0, c};
    for (genvar j = 0; j < 2; j = j + 1) begin : block_stage
        adalovelace_qmma_16832_f16_e4m3_e5m2_comb_core #(.L(16), .AW(8), .BW(8), .AE(32'd4), .AF(32'd3),
        .ADROP(32'd0), .BE(32'd5), .BF(32'd2), .BDROP(32'd0), .CE(32'd5),
        .CF(32'd10), .DE(32'd5), .DF(32'd10), .F(32'd13), .PRECISION(32'd10),
        .ZERO_EXP(32'd236), .ATOP(1'b1), .BTOP(1'b0), .RNE(1'b1))
            stage(a[j*128 +: 128], b[j*128 +: 128], carry[j], carry[j+1]);
    end
    assign d = carry[2][15:0];
endmodule

module mma_adalovelace_qmma_16832_f16_e4m3_e5m2_comb (
    input wire [4095:0] a,
    input wire [2047:0] b,
    input wire [2047:0] c,
    output wire [2047:0] d
);
    for (genvar r = 0; r < 16; r = r + 1) begin : row_cell
        for (genvar s = 0; s < 8; s = s + 1) begin : column_cell
            wire [255:0] column;
            for (genvar i = 0; i < 32; i = i + 1) begin : column_lane
                assign column[i*8 +: 8] = b[(i*8+s)*8 +: 8];
            end
            dpa_adalovelace_qmma_16832_f16_e4m3_e5m2_comb
                dot_cell(a[r*256 +: 256], column,
                         c[(r*8+s)*16 +: 16], d[(r*8+s)*16 +: 16]);
        end
    end
endmodule
