module rtxblackwell_dmma_8x8x4_comb_core (
    input wire [63:0] a, b, c,
    output wire [63:0] d
);
    typedef logic [31:0] word_t;
    typedef logic [63:0] bits64_t;
    typedef logic [4197:0] wide_t;

    function automatic bits64_t exponent(input bits64_t x);
        exponent = (x >> 64'd52) & 64'd2047;
    endfunction

    function automatic bits64_t fraction(input bits64_t x);
        fraction = x & 64'd4503599627370495;
    endfunction

    function automatic logic negative(input bits64_t x);
        negative = x >= 64'd9223372036854775808;
    endfunction

    function automatic logic isNan(input bits64_t x);
        isNan = exponent(x) == 64'd2047 && fraction(x) != 64'd0;
    endfunction

    function automatic logic isInf(input bits64_t x);
        isInf = exponent(x) == 64'd2047 && fraction(x) == 64'd0;
    endfunction

    function automatic bits64_t mantissa(input bits64_t x);
        mantissa = fraction(x) | (exponent(x) == 64'd0 ? 64'd0 : 64'd4503599627370496);
    endfunction

    function automatic word_t fieldShift(input bits64_t x);
        word_t e;
        e = word_t'(exponent(x));
        fieldShift = e == 32'd0 ? 32'd0 : e - 32'd1;
    endfunction

    function automatic bits64_t signedInfinity(input logic neg);
        signedInfinity = neg ? 64'd18442240474082181120 : 64'd9218868437227405312;
    endfunction

    function automatic word_t leadingIndex(input wide_t x);
        wide_t shifted0;
        wide_t value0;
        word_t index0;
        wide_t shifted1;
        wide_t value1;
        word_t index1;
        wide_t shifted2;
        wide_t value2;
        word_t index2;
        wide_t shifted3;
        wide_t value3;
        word_t index3;
        wide_t shifted4;
        wide_t value4;
        word_t index4;
        wide_t shifted5;
        wide_t value5;
        word_t index5;
        wide_t shifted6;
        wide_t value6;
        word_t index6;
        wide_t shifted7;
        wide_t value7;
        word_t index7;
        wide_t shifted8;
        wide_t value8;
        word_t index8;
        wide_t shifted9;
        wide_t value9;
        word_t index9;
        wide_t shifted10;
        wide_t value10;
        word_t index10;
        wide_t shifted11;
        wide_t value11;
        word_t index11;
        wide_t shifted12;
        word_t index12;
        shifted0 = x >> 32'd4096;
        value0 = shifted0 == 4198'd0 ? x : shifted0;
        index0 = shifted0 == 4198'd0 ? 32'd0 : (32'd0 + 32'd4096);
        shifted1 = value0 >> 32'd2048;
        value1 = shifted1 == 4198'd0 ? value0 : shifted1;
        index1 = shifted1 == 4198'd0 ? index0 : (index0 + 32'd2048);
        shifted2 = value1 >> 32'd1024;
        value2 = shifted2 == 4198'd0 ? value1 : shifted2;
        index2 = shifted2 == 4198'd0 ? index1 : (index1 + 32'd1024);
        shifted3 = value2 >> 32'd512;
        value3 = shifted3 == 4198'd0 ? value2 : shifted3;
        index3 = shifted3 == 4198'd0 ? index2 : (index2 + 32'd512);
        shifted4 = value3 >> 32'd256;
        value4 = shifted4 == 4198'd0 ? value3 : shifted4;
        index4 = shifted4 == 4198'd0 ? index3 : (index3 + 32'd256);
        shifted5 = value4 >> 32'd128;
        value5 = shifted5 == 4198'd0 ? value4 : shifted5;
        index5 = shifted5 == 4198'd0 ? index4 : (index4 + 32'd128);
        shifted6 = value5 >> 32'd64;
        value6 = shifted6 == 4198'd0 ? value5 : shifted6;
        index6 = shifted6 == 4198'd0 ? index5 : (index5 + 32'd64);
        shifted7 = value6 >> 32'd32;
        value7 = shifted7 == 4198'd0 ? value6 : shifted7;
        index7 = shifted7 == 4198'd0 ? index6 : (index6 + 32'd32);
        shifted8 = value7 >> 32'd16;
        value8 = shifted8 == 4198'd0 ? value7 : shifted8;
        index8 = shifted8 == 4198'd0 ? index7 : (index7 + 32'd16);
        shifted9 = value8 >> 32'd8;
        value9 = shifted9 == 4198'd0 ? value8 : shifted9;
        index9 = shifted9 == 4198'd0 ? index8 : (index8 + 32'd8);
        shifted10 = value9 >> 32'd4;
        value10 = shifted10 == 4198'd0 ? value9 : shifted10;
        index10 = shifted10 == 4198'd0 ? index9 : (index9 + 32'd4);
        shifted11 = value10 >> 32'd2;
        value11 = shifted11 == 4198'd0 ? value10 : shifted11;
        index11 = shifted11 == 4198'd0 ? index10 : (index10 + 32'd2);
        shifted12 = value11 >> 32'd1;
        index12 = shifted12 == 4198'd0 ? index11 : (index11 + 32'd1);
        leadingIndex = index12;
    endfunction

    function automatic bits64_t packMagnitude(input wide_t mag, input logic neg);
        word_t high;
        word_t scale;
        word_t shift;
        word_t guardPos;
        bits64_t q;
        logic guardBit;
        logic sticky;
        bits64_t rounded;
        logic carry;
        bits64_t sig;
        bits64_t expCode;
        bits64_t signBits;
        high = leadingIndex(mag);
        scale = high < 32'd1126 ? 32'd1126 : high;
        shift = scale - 32'd52;
        guardPos = shift - 32'd1;
        q = bits64_t'(mag >> shift);
        guardBit = ((mag >> guardPos) & 4198'd1) != 4198'd0;
        sticky = (mag & ((4198'd1 << guardPos) - 4198'd1)) != 4198'd0;
        rounded = q + (guardBit && (sticky || (q & 64'd1) != 64'd0) ? 64'd1 : 64'd0);
        carry = rounded >= 64'd9007199254740992;
        sig = carry ? (rounded >> 64'd1) : rounded;
        expCode = bits64_t'(scale - 32'd1125) + (carry ? 64'd1 : 64'd0);
        signBits = neg ? 64'd9223372036854775808 : 64'd0;
        packMagnitude = expCode >= 64'd2047 ? signedInfinity(neg) :
            (signBits | (sig < 64'd4503599627370496 ? 64'd0 : (expCode << 64'd52)) | fraction(sig));
    endfunction

    function automatic bits64_t fma64(input bits64_t a, input bits64_t b, input bits64_t c);
        logic pn;
        logic cn;
        logic pi;
        logic ci;
        logic invalid;
        wide_t prod;
        wide_t accum;
        wide_t mag;
        logic neg;
        pn = negative(a) != negative(b);
        cn = negative(c);
        pi = isInf(a) || isInf(b);
        ci = isInf(c);
        invalid = isNan(a) || isNan(b) || isNan(c) ||
                  (pi && (mantissa(a) == 64'd0 || mantissa(b) == 64'd0)) ||
                  (pi && ci && pn != cn);
        prod = (wide_t'(mantissa(a)) * wide_t'(mantissa(b))) << (fieldShift(a) + fieldShift(b));
        accum = wide_t'(mantissa(c)) << (fieldShift(c) + 32'd1074);
        mag = pn == cn ? (prod + accum) : (prod < accum ? (accum - prod) : (prod - accum));
        neg = pn == cn ? pn : (prod == accum ? 1'b0 : (prod < accum ? cn : pn));
        fma64 = invalid ? 64'd9221120237041090560 : (pi ? signedInfinity(pn) :
            (ci ? signedInfinity(cn) : packMagnitude(mag, neg)));
    endfunction
    assign d = fma64(a, b, c);
endmodule

module fma_rtxblackwell_dmma_8x8x4_comb (
    input wire [63:0] a,
    input wire [63:0] b,
    input wire [63:0] c,
    output wire [63:0] d
);
    wire [63:0] result;
    rtxblackwell_dmma_8x8x4_comb_core stage(a, b, c, result);
    assign d = result[63:0];
endmodule

module dpa_rtxblackwell_dmma_8x8x4_comb (
    input wire [255:0] a,
    input wire [255:0] b,
    input wire [63:0] c,
    output wire [63:0] d
);
    wire [63:0] carry [0:4];
    assign carry[0] = c;
    for (genvar j = 0; j < 4; j = j + 1) begin : block_stage
        rtxblackwell_dmma_8x8x4_comb_core
            stage(a[j*64 +: 64], b[j*64 +: 64], carry[j], carry[j+1]);
    end
    assign d = carry[4][63:0];
endmodule

module mma_rtxblackwell_dmma_8x8x4_comb (
    input wire [2047:0] a,
    input wire [2047:0] b,
    input wire [4095:0] c,
    output wire [4095:0] d
);
    for (genvar r = 0; r < 8; r = r + 1) begin : row_cell
        for (genvar s = 0; s < 8; s = s + 1) begin : column_cell
            wire [255:0] column;
            for (genvar i = 0; i < 4; i = i + 1) begin : column_lane
                assign column[i*64 +: 64] = b[(i*8+s)*64 +: 64];
            end
            dpa_rtxblackwell_dmma_8x8x4_comb
                dot_cell(a[r*256 +: 256], column,
                         c[(r*8+s)*64 +: 64], d[(r*8+s)*64 +: 64]);
        end
    end
endmodule
