module rtxblackwell_dmma_8x8x4_seq_core (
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

module dpa_rtxblackwell_dmma_8x8x4_seq(input wire clk, input wire [255:0] a, input wire [255:0] b, input wire [63:0] c, output wire [63:0] d);
    reg [255:0] a_q0;
    reg [255:0] b_q0;
    reg [255:0] a_q1;
    reg [255:0] b_q1;
    reg [255:0] a_q2;
    reg [255:0] b_q2;
    reg [255:0] a_q3;
    reg [255:0] b_q3;
    reg [63:0] carry_q0;
    reg [63:0] carry_q1;
    reg [63:0] carry_q2;
    reg [63:0] carry_q3;
    reg [63:0] carry_q4;
    always @(posedge clk) a_q0 <= a;
    always @(posedge clk) b_q0 <= b;
    always @(posedge clk) a_q1 <= a_q0;
    always @(posedge clk) b_q1 <= b_q0;
    always @(posedge clk) a_q2 <= a_q1;
    always @(posedge clk) b_q2 <= b_q1;
    always @(posedge clk) a_q3 <= a_q2;
    always @(posedge clk) b_q3 <= b_q2;
    always @(posedge clk) carry_q0 <= c;

    wire [63:0] carry_d1;
    rtxblackwell_dmma_8x8x4_seq_core group_0(a_q0[0 +: 64], b_q0[0 +: 64],
                     carry_q0, carry_d1);
    always @(posedge clk) carry_q1 <= carry_d1;
    wire [63:0] carry_d2;
    rtxblackwell_dmma_8x8x4_seq_core group_1(a_q1[64 +: 64], b_q1[64 +: 64],
                     carry_q1, carry_d2);
    always @(posedge clk) carry_q2 <= carry_d2;
    wire [63:0] carry_d3;
    rtxblackwell_dmma_8x8x4_seq_core group_2(a_q2[128 +: 64], b_q2[128 +: 64],
                     carry_q2, carry_d3);
    always @(posedge clk) carry_q3 <= carry_d3;
    wire [63:0] carry_d4;
    rtxblackwell_dmma_8x8x4_seq_core group_3(a_q3[192 +: 64], b_q3[192 +: 64],
                     carry_q3, carry_d4);
    always @(posedge clk) carry_q4 <= carry_d4;
    assign d = carry_q4[63:0];
endmodule

module mma_rtxblackwell_dmma_8x8x4_seq(
    input wire clk, rst, in_valid,
    input wire [2047:0] a,
    input wire [2047:0] b,
    input wire [4095:0] c,
    output wire out_valid,
    output wire [4095:0] d
);
    wire [4095:0] result_q;
    reg valid_q0;
    reg valid_q1;
    reg valid_q2;
    reg valid_q3;
    reg valid_q4;
    always @(posedge clk) valid_q0 <= !rst && in_valid;
    always @(posedge clk) valid_q1 <= !rst && valid_q0;
    always @(posedge clk) valid_q2 <= !rst && valid_q1;
    always @(posedge clk) valid_q3 <= !rst && valid_q2;
    always @(posedge clk) valid_q4 <= !rst && valid_q3;
    dpa_rtxblackwell_dmma_8x8x4_seq dot_0(clk, a[0 +: 256], {b[1536 +: 64], b[1024 +: 64], b[512 +: 64], b[0 +: 64]},
                       c[0 +: 64], result_q[0 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_1(clk, a[0 +: 256], {b[1600 +: 64], b[1088 +: 64], b[576 +: 64], b[64 +: 64]},
                       c[64 +: 64], result_q[64 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_2(clk, a[0 +: 256], {b[1664 +: 64], b[1152 +: 64], b[640 +: 64], b[128 +: 64]},
                       c[128 +: 64], result_q[128 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_3(clk, a[0 +: 256], {b[1728 +: 64], b[1216 +: 64], b[704 +: 64], b[192 +: 64]},
                       c[192 +: 64], result_q[192 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_4(clk, a[0 +: 256], {b[1792 +: 64], b[1280 +: 64], b[768 +: 64], b[256 +: 64]},
                       c[256 +: 64], result_q[256 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_5(clk, a[0 +: 256], {b[1856 +: 64], b[1344 +: 64], b[832 +: 64], b[320 +: 64]},
                       c[320 +: 64], result_q[320 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_6(clk, a[0 +: 256], {b[1920 +: 64], b[1408 +: 64], b[896 +: 64], b[384 +: 64]},
                       c[384 +: 64], result_q[384 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_7(clk, a[0 +: 256], {b[1984 +: 64], b[1472 +: 64], b[960 +: 64], b[448 +: 64]},
                       c[448 +: 64], result_q[448 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_8(clk, a[256 +: 256], {b[1536 +: 64], b[1024 +: 64], b[512 +: 64], b[0 +: 64]},
                       c[512 +: 64], result_q[512 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_9(clk, a[256 +: 256], {b[1600 +: 64], b[1088 +: 64], b[576 +: 64], b[64 +: 64]},
                       c[576 +: 64], result_q[576 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_10(clk, a[256 +: 256], {b[1664 +: 64], b[1152 +: 64], b[640 +: 64], b[128 +: 64]},
                       c[640 +: 64], result_q[640 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_11(clk, a[256 +: 256], {b[1728 +: 64], b[1216 +: 64], b[704 +: 64], b[192 +: 64]},
                       c[704 +: 64], result_q[704 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_12(clk, a[256 +: 256], {b[1792 +: 64], b[1280 +: 64], b[768 +: 64], b[256 +: 64]},
                       c[768 +: 64], result_q[768 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_13(clk, a[256 +: 256], {b[1856 +: 64], b[1344 +: 64], b[832 +: 64], b[320 +: 64]},
                       c[832 +: 64], result_q[832 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_14(clk, a[256 +: 256], {b[1920 +: 64], b[1408 +: 64], b[896 +: 64], b[384 +: 64]},
                       c[896 +: 64], result_q[896 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_15(clk, a[256 +: 256], {b[1984 +: 64], b[1472 +: 64], b[960 +: 64], b[448 +: 64]},
                       c[960 +: 64], result_q[960 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_16(clk, a[512 +: 256], {b[1536 +: 64], b[1024 +: 64], b[512 +: 64], b[0 +: 64]},
                       c[1024 +: 64], result_q[1024 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_17(clk, a[512 +: 256], {b[1600 +: 64], b[1088 +: 64], b[576 +: 64], b[64 +: 64]},
                       c[1088 +: 64], result_q[1088 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_18(clk, a[512 +: 256], {b[1664 +: 64], b[1152 +: 64], b[640 +: 64], b[128 +: 64]},
                       c[1152 +: 64], result_q[1152 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_19(clk, a[512 +: 256], {b[1728 +: 64], b[1216 +: 64], b[704 +: 64], b[192 +: 64]},
                       c[1216 +: 64], result_q[1216 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_20(clk, a[512 +: 256], {b[1792 +: 64], b[1280 +: 64], b[768 +: 64], b[256 +: 64]},
                       c[1280 +: 64], result_q[1280 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_21(clk, a[512 +: 256], {b[1856 +: 64], b[1344 +: 64], b[832 +: 64], b[320 +: 64]},
                       c[1344 +: 64], result_q[1344 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_22(clk, a[512 +: 256], {b[1920 +: 64], b[1408 +: 64], b[896 +: 64], b[384 +: 64]},
                       c[1408 +: 64], result_q[1408 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_23(clk, a[512 +: 256], {b[1984 +: 64], b[1472 +: 64], b[960 +: 64], b[448 +: 64]},
                       c[1472 +: 64], result_q[1472 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_24(clk, a[768 +: 256], {b[1536 +: 64], b[1024 +: 64], b[512 +: 64], b[0 +: 64]},
                       c[1536 +: 64], result_q[1536 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_25(clk, a[768 +: 256], {b[1600 +: 64], b[1088 +: 64], b[576 +: 64], b[64 +: 64]},
                       c[1600 +: 64], result_q[1600 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_26(clk, a[768 +: 256], {b[1664 +: 64], b[1152 +: 64], b[640 +: 64], b[128 +: 64]},
                       c[1664 +: 64], result_q[1664 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_27(clk, a[768 +: 256], {b[1728 +: 64], b[1216 +: 64], b[704 +: 64], b[192 +: 64]},
                       c[1728 +: 64], result_q[1728 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_28(clk, a[768 +: 256], {b[1792 +: 64], b[1280 +: 64], b[768 +: 64], b[256 +: 64]},
                       c[1792 +: 64], result_q[1792 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_29(clk, a[768 +: 256], {b[1856 +: 64], b[1344 +: 64], b[832 +: 64], b[320 +: 64]},
                       c[1856 +: 64], result_q[1856 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_30(clk, a[768 +: 256], {b[1920 +: 64], b[1408 +: 64], b[896 +: 64], b[384 +: 64]},
                       c[1920 +: 64], result_q[1920 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_31(clk, a[768 +: 256], {b[1984 +: 64], b[1472 +: 64], b[960 +: 64], b[448 +: 64]},
                       c[1984 +: 64], result_q[1984 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_32(clk, a[1024 +: 256], {b[1536 +: 64], b[1024 +: 64], b[512 +: 64], b[0 +: 64]},
                       c[2048 +: 64], result_q[2048 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_33(clk, a[1024 +: 256], {b[1600 +: 64], b[1088 +: 64], b[576 +: 64], b[64 +: 64]},
                       c[2112 +: 64], result_q[2112 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_34(clk, a[1024 +: 256], {b[1664 +: 64], b[1152 +: 64], b[640 +: 64], b[128 +: 64]},
                       c[2176 +: 64], result_q[2176 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_35(clk, a[1024 +: 256], {b[1728 +: 64], b[1216 +: 64], b[704 +: 64], b[192 +: 64]},
                       c[2240 +: 64], result_q[2240 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_36(clk, a[1024 +: 256], {b[1792 +: 64], b[1280 +: 64], b[768 +: 64], b[256 +: 64]},
                       c[2304 +: 64], result_q[2304 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_37(clk, a[1024 +: 256], {b[1856 +: 64], b[1344 +: 64], b[832 +: 64], b[320 +: 64]},
                       c[2368 +: 64], result_q[2368 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_38(clk, a[1024 +: 256], {b[1920 +: 64], b[1408 +: 64], b[896 +: 64], b[384 +: 64]},
                       c[2432 +: 64], result_q[2432 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_39(clk, a[1024 +: 256], {b[1984 +: 64], b[1472 +: 64], b[960 +: 64], b[448 +: 64]},
                       c[2496 +: 64], result_q[2496 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_40(clk, a[1280 +: 256], {b[1536 +: 64], b[1024 +: 64], b[512 +: 64], b[0 +: 64]},
                       c[2560 +: 64], result_q[2560 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_41(clk, a[1280 +: 256], {b[1600 +: 64], b[1088 +: 64], b[576 +: 64], b[64 +: 64]},
                       c[2624 +: 64], result_q[2624 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_42(clk, a[1280 +: 256], {b[1664 +: 64], b[1152 +: 64], b[640 +: 64], b[128 +: 64]},
                       c[2688 +: 64], result_q[2688 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_43(clk, a[1280 +: 256], {b[1728 +: 64], b[1216 +: 64], b[704 +: 64], b[192 +: 64]},
                       c[2752 +: 64], result_q[2752 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_44(clk, a[1280 +: 256], {b[1792 +: 64], b[1280 +: 64], b[768 +: 64], b[256 +: 64]},
                       c[2816 +: 64], result_q[2816 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_45(clk, a[1280 +: 256], {b[1856 +: 64], b[1344 +: 64], b[832 +: 64], b[320 +: 64]},
                       c[2880 +: 64], result_q[2880 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_46(clk, a[1280 +: 256], {b[1920 +: 64], b[1408 +: 64], b[896 +: 64], b[384 +: 64]},
                       c[2944 +: 64], result_q[2944 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_47(clk, a[1280 +: 256], {b[1984 +: 64], b[1472 +: 64], b[960 +: 64], b[448 +: 64]},
                       c[3008 +: 64], result_q[3008 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_48(clk, a[1536 +: 256], {b[1536 +: 64], b[1024 +: 64], b[512 +: 64], b[0 +: 64]},
                       c[3072 +: 64], result_q[3072 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_49(clk, a[1536 +: 256], {b[1600 +: 64], b[1088 +: 64], b[576 +: 64], b[64 +: 64]},
                       c[3136 +: 64], result_q[3136 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_50(clk, a[1536 +: 256], {b[1664 +: 64], b[1152 +: 64], b[640 +: 64], b[128 +: 64]},
                       c[3200 +: 64], result_q[3200 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_51(clk, a[1536 +: 256], {b[1728 +: 64], b[1216 +: 64], b[704 +: 64], b[192 +: 64]},
                       c[3264 +: 64], result_q[3264 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_52(clk, a[1536 +: 256], {b[1792 +: 64], b[1280 +: 64], b[768 +: 64], b[256 +: 64]},
                       c[3328 +: 64], result_q[3328 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_53(clk, a[1536 +: 256], {b[1856 +: 64], b[1344 +: 64], b[832 +: 64], b[320 +: 64]},
                       c[3392 +: 64], result_q[3392 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_54(clk, a[1536 +: 256], {b[1920 +: 64], b[1408 +: 64], b[896 +: 64], b[384 +: 64]},
                       c[3456 +: 64], result_q[3456 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_55(clk, a[1536 +: 256], {b[1984 +: 64], b[1472 +: 64], b[960 +: 64], b[448 +: 64]},
                       c[3520 +: 64], result_q[3520 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_56(clk, a[1792 +: 256], {b[1536 +: 64], b[1024 +: 64], b[512 +: 64], b[0 +: 64]},
                       c[3584 +: 64], result_q[3584 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_57(clk, a[1792 +: 256], {b[1600 +: 64], b[1088 +: 64], b[576 +: 64], b[64 +: 64]},
                       c[3648 +: 64], result_q[3648 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_58(clk, a[1792 +: 256], {b[1664 +: 64], b[1152 +: 64], b[640 +: 64], b[128 +: 64]},
                       c[3712 +: 64], result_q[3712 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_59(clk, a[1792 +: 256], {b[1728 +: 64], b[1216 +: 64], b[704 +: 64], b[192 +: 64]},
                       c[3776 +: 64], result_q[3776 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_60(clk, a[1792 +: 256], {b[1792 +: 64], b[1280 +: 64], b[768 +: 64], b[256 +: 64]},
                       c[3840 +: 64], result_q[3840 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_61(clk, a[1792 +: 256], {b[1856 +: 64], b[1344 +: 64], b[832 +: 64], b[320 +: 64]},
                       c[3904 +: 64], result_q[3904 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_62(clk, a[1792 +: 256], {b[1920 +: 64], b[1408 +: 64], b[896 +: 64], b[384 +: 64]},
                       c[3968 +: 64], result_q[3968 +: 64]);
    dpa_rtxblackwell_dmma_8x8x4_seq dot_63(clk, a[1792 +: 256], {b[1984 +: 64], b[1472 +: 64], b[960 +: 64], b[448 +: 64]},
                       c[4032 +: 64], result_q[4032 +: 64]);
    assign out_valid = valid_q4;
    assign d = out_valid ? result_q : 4096'b0;
endmodule
