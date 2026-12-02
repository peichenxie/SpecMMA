module prepare_ampere_hmma_1688_f32_bf16_comb (
    input wire [127:0] a, b,
    input wire [31:0] c,
    output wire [66:0] carry,
    output wire [535:0] products,
    output wire [31:0] emax, flags
);
    localparam logic [31:0] E = 8, FRAC = 7, F = 24, ZERO_EXP = 124;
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
    term_t c_term;
    wire [31:0] max_chain [0:8];
    wire [31:0] flag_chain [0:8];

    assign c_term = carryTerm(decode(c, 32'd8, 32'd23, 32'd0, 1'b0), 32'd23, F, ZERO_EXP);
    assign carry = c_term;
    assign max_chain[0] = c_term.expo;
    assign flag_chain[0] = specialFlags(c_term);
    for (genvar i = 0; i < 8; i = i + 1) begin : lane
        wire [31:0] xa = {16'b0, a[i*16 +: 16]};
        wire [31:0] xb = {16'b0, b[i*16 +: 16]};
        term_t product;
        assign product = productTerm(decode(xa, E, FRAC, 32'd0, 1'b0),
                                     decode(xb, E, FRAC, 32'd0, 1'b0), FRAC + FRAC, F, ZERO_EXP);
        assign products[i*67 +: 67] = product;
        assign max_chain[i+1] = maximum(max_chain[i], product.expo);
        assign flag_chain[i+1] = flag_chain[i] | specialFlags(product);
    end
    assign emax = max_chain[8];
    assign flags = flag_chain[8];
endmodule

module accumulate_ampere_hmma_1688_f32_bf16_comb (
    input wire [66:0] carry,
    input wire [535:0] products,
    input wire [31:0] emax,
    output wire [31:0] sum
);
    typedef logic [31:0] word_t;
    typedef struct packed {
        word_t mag;
        word_t expo;
        logic neg;
        logic isNan;
        logic isInf;
    } term_t;

    function automatic word_t aligned(input term_t t, input word_t emax);
        word_t mag;
        mag = t.mag >> (emax - t.expo);
        aligned = t.neg ? (32'd0 - mag) : mag;
    endfunction
    wire [31:0] sum_chain [0:8];
    assign sum_chain[0] = aligned(carry, emax);
    for (genvar i = 0; i < 8; i = i + 1) begin : lane
        assign sum_chain[i+1] = sum_chain[i] + aligned(products[i*67 +: 67], emax);
    end
    assign sum = sum_chain[8];
endmodule

module encode_ampere_hmma_1688_f32_bf16_comb (
    input wire [31:0] sum, emax, flags,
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
    wire [31:0] result;
    assign result = finish(sum, emax, flags, 32'd8, 32'd23, 32'd23, 32'd24, 1'b0);
    assign d = result[31:0];
endmodule

module fdpa_ampere_hmma_1688_f32_bf16_comb (
    input wire [127:0] a, b,
    input wire [31:0] c,
    output wire [31:0] d
);
    wire [66:0] carry;
    wire [535:0] products;
    wire [31:0] emax, flags, sum;
    prepare_ampere_hmma_1688_f32_bf16_comb prepare (a, b, c, carry, products, emax, flags);
    accumulate_ampere_hmma_1688_f32_bf16_comb accumulate (carry, products, emax, sum);
    encode_ampere_hmma_1688_f32_bf16_comb encode (sum, emax, flags, d);
endmodule

module dpa_ampere_hmma_1688_f32_bf16_comb (
    input wire [127:0] a, b,
    input wire [31:0] c,
    output wire [31:0] d
);
    fdpa_ampere_hmma_1688_f32_bf16_comb stage (a, b, c, d);
endmodule

module mma_ampere_hmma_1688_f32_bf16_comb (
    input wire [2047:0] a,
    input wire [1023:0] b,
    input wire [4095:0] c,
    output wire [4095:0] d
);
    for (genvar r = 0; r < 16; r = r + 1) begin : row_cell
        for (genvar s = 0; s < 8; s = s + 1) begin : column_cell
            wire [127:0] column;
            for (genvar i = 0; i < 8; i = i + 1) begin : column_lane
                assign column[i*16 +: 16] = b[(i*8+s)*16 +: 16];
            end
            dpa_ampere_hmma_1688_f32_bf16_comb dot_cell(a[r*128 +: 128], column,
                              c[(r*8+s)*32 +: 32], d[(r*8+s)*32 +: 32]);
        end
    end
endmodule
