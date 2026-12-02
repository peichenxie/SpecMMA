module prepare_rtxblackwell_omma_sf_16864_f32_e2m1_e2m1_ue4m3_4x_b16_mxf4nvf4_seq(input wire [255:0] a, input wire [255:0] b, input wire [31:0] c, input wire [31:0] alpha, input wire [31:0] beta, output wire [98:0] carry, output wire [395:0] products);
    typedef logic [31:0] word_t;
    typedef logic [63:0] bits64_t;
    typedef struct packed {
        bits64_t mag;
        word_t expo;
        logic neg;
        logic isNan;
        logic isInf;
    } term64_t;

    function automatic word_t maximum(input word_t x, input word_t y);
        maximum = x < y ? y : x;
    endfunction

    function automatic word_t mask(input word_t n);
        mask = (32'd1 << n) - 32'd1;
    endfunction

    function automatic term64_t decode(input word_t bits, input word_t eb, input word_t fb, input word_t drop, input logic topFinite, input logic allFinite);
        word_t e;
        word_t f;
        word_t m;
        word_t h;
        logic neg;
        logic special;
        e = (bits >> (fb + drop)) & mask(eb);
        f = (bits >> drop) & mask(fb);
        m = e == 32'd0 ? f : ((32'd1 << fb) | f);
        h = maximum(32'd1, e) + 32'd1024 - mask(eb - 32'd1);
        neg = ((bits >> (eb + fb + drop)) & 32'd1) != 32'd0;
        special = !allFinite && e == mask(eb);
        decode = {bits64_t'(m), h, neg, special && (topFinite ? f == mask(fb) : f != 32'd0),
                  special && !topFinite && f == 32'd0};
    endfunction

    function automatic term64_t scaleDecode(input word_t raw, input logic ue4m3);
        term64_t s;
        s = decode(raw & 32'd127, 32'd4, 32'd3, 32'd0, 1'b1, 1'b0);
        scaleDecode = {ue4m3 ? s.mag : 64'd1, ue4m3 ? s.expo : (raw + 32'd897), 1'b0,
                       ue4m3 ? s.isNan : (raw == 32'd255), 1'b0};
    endfunction

    function automatic bits64_t rescale(input bits64_t m, input word_t fromFrac, input word_t toFrac);
        rescale = fromFrac <= toFrac ? (m << (toFrac - fromFrac)) : (m >> (fromFrac - toFrac));
    endfunction

    function automatic term64_t carryTerm(input term64_t c, input word_t fb, input word_t F, input word_t zeroExp);
        carryTerm = {rescale(c.mag, fb, F), c.mag == 64'd0 ? zeroExp : c.expo, c.neg, c.isNan, c.isInf};
    endfunction

    function automatic term64_t laneTerm(input term64_t a, input term64_t b, input term64_t alpha, input term64_t beta, input word_t fracSum, input word_t F, input word_t zeroExp);
        bits64_t m;
        word_t e;
        logic invalid;
        m = a.mag * b.mag;
        e = m == 64'd0 ? zeroExp : (a.expo + b.expo + alpha.expo + beta.expo - 32'd3072);
        invalid = a.isNan || b.isNan || (a.isInf && b.mag == 64'd0) || (b.isInf && a.mag == 64'd0) || alpha.isNan || beta.isNan;
        laneTerm = {rescale(m, fracSum, F), e, a.neg != b.neg, invalid, a.isInf || b.isInf};
    endfunction

    function automatic bits64_t signedMag(input bits64_t mag, input logic neg);
        signedMag = neg ? (64'd0 - mag) : mag;
    endfunction

    function automatic bits64_t fp4Product(input term64_t a, input term64_t b);
        fp4Product = signedMag((a.mag * b.mag) << (a.expo + b.expo - 32'd2048), a.neg != b.neg);
    endfunction

    function automatic term64_t groupTerm(input bits64_t sum, input logic nonzero, input term64_t a, input term64_t b, input word_t scaleFrac, input word_t F, input word_t zeroExp);
        logic neg;
        bits64_t mag;
        word_t expo;
        neg = sum >= 64'd9223372036854775808;
        mag = signedMag(sum, neg) * a.mag * b.mag;
        expo = (!nonzero || a.mag == 64'd0 || b.mag == 64'd0) ? zeroExp : (a.expo + b.expo - 32'd1024);
        groupTerm = {rescale(mag, 32'd2 + scaleFrac, F), expo, neg, a.isNan || b.isNan, 1'b0};
    endfunction

    function automatic word_t specialFlags(input term64_t t);
        specialFlags = t.isNan ? 32'd1 : (t.isInf ? (t.neg ? 32'd4 : 32'd2) : 32'd0);
    endfunction

    function automatic bits64_t aligned(input term64_t t, input word_t emax);
        aligned = signedMag(t.mag >> (emax - t.expo), t.neg);
    endfunction

    function automatic word_t topBit(input bits64_t x);
        bits64_t hi32;
        bits64_t hi16;
        bits64_t hi8;
        bits64_t hi4;
        bits64_t hi2;
        bits64_t hi1;
        bits64_t a;
        bits64_t b;
        bits64_t c;
        bits64_t d;
        bits64_t e;
        hi32 = x >> 32'd32;
        a = hi32 == 64'd0 ? x : hi32;
        hi16 = a >> 32'd16;
        b = hi16 == 64'd0 ? a : hi16;
        hi8 = b >> 32'd8;
        c = hi8 == 64'd0 ? b : hi8;
        hi4 = c >> 32'd4;
        d = hi4 == 64'd0 ? c : hi4;
        hi2 = d >> 32'd2;
        e = hi2 == 64'd0 ? d : hi2;
        hi1 = e >> 32'd1;
        topBit = (hi32 == 64'd0 ? 32'd0 : 32'd32) + (hi16 == 64'd0 ? 32'd0 : 32'd16) +
                 (hi8 == 64'd0 ? 32'd0 : 32'd8) + (hi4 == 64'd0 ? 32'd0 : 32'd4) +
                 (hi2 == 64'd0 ? 32'd0 : 32'd2) + (hi1 == 64'd0 ? 32'd0 : 32'd1);
    endfunction

    function automatic bits64_t quantize(input bits64_t mag, input word_t source, input word_t target, input logic rne);
        word_t shift;
        word_t guardPos;
        bits64_t kept;
        logic guardBit;
        logic sticky;
        shift = target - source;
        guardPos = shift - 32'd1;
        kept = mag >> shift;
        guardBit = ((mag >> guardPos) & 64'd1) != 64'd0;
        sticky = (mag & ((64'd1 << guardPos) - 64'd1)) != 64'd0;
        quantize = target <= source ? (mag << (source - target)) :
                   (kept + (rne && guardBit && (sticky || (kept & 64'd1) != 64'd0) ? 64'd1 : 64'd0));
    endfunction

    function automatic word_t encodeFinite(input bits64_t sum, input word_t emax, input word_t eb, input word_t fb, input word_t F, input logic rne);
        logic neg;
        bits64_t mag;
        word_t bias;
        bits64_t hidden;
        word_t scale;
        bits64_t rounded;
        logic carry;
        bits64_t sig;
        word_t code;
        word_t signBits;
        word_t ex;
        neg = sum >= 64'd9223372036854775808;
        mag = signedMag(sum, neg);
        bias = mask(eb - 32'd1);
        hidden = 64'd1 << fb;
        scale = maximum(topBit(mag) + emax - F, 32'd1025 - bias);
        rounded = quantize(mag, emax + fb, scale + F, rne);
        carry = rounded >= (hidden << 32'd1);
        sig = carry ? (rounded >> 32'd1) : rounded;
        code = scale - 32'd1024 + bias + (carry ? 32'd1 : 32'd0);
        signBits = neg ? (32'd1 << (eb + fb)) : 32'd0;
        ex = sig < hidden ? 32'd0 : code;
        encodeFinite = sig == 64'd0 ? 32'd0 :
                       (code >= mask(eb) ? (signBits | (mask(eb) << fb)) :
                       (signBits | (ex << fb) | (word_t'(sig) & mask(fb))));
    endfunction

    function automatic word_t finish(input bits64_t sum, input word_t emax, input word_t flags, input word_t eb, input word_t fb, input word_t F, input logic rne);
        word_t infBits;
        infBits = mask(eb) << fb;
        finish = (flags & 32'd1) != 32'd0 || (flags & 32'd6) == 32'd6 ? mask(eb + fb) :
                 (flags == 32'd2 ? infBits :
                 (flags == 32'd4 ? (infBits | (32'd1 << (eb + fb))) :
                 encodeFinite(sum, emax, eb, fb, F, rne)));
    endfunction
    assign carry = carryTerm(decode(word_t'(c), 32'd8, 32'd23, 32'd0, 1'b0, 1'b0), 32'd23, 32'd35, 32'd885);
    for (genvar g = 0; g < 4; g = g + 1) begin : groups
        wire [63:0] subtotal [0:16];
        wire nonzero [0:16];
        assign subtotal[0] = 64'd0;
        assign nonzero[0] = 1'b0;
        for (genvar j = 0; j < 16; j = j + 1) begin : lanes
            localparam integer i = g*16+j;
            wire [63:0] z = fp4Product(decode(word_t'(a[i*4 +: 4]), 32'd2, 32'd1, 32'd0, 1'b0, 1'b1), decode(word_t'(b[i*4 +: 4]), 32'd2, 32'd1, 32'd0, 1'b0, 1'b1));
            assign subtotal[j+1] = subtotal[j] + z;
            assign nonzero[j+1] = nonzero[j] || z != 64'd0;
        end
        term64_t sa, sb;
        assign sa = scaleDecode(word_t'(alpha[(g/1)*8 +: 8]), 1'b1);
        assign sb = scaleDecode(word_t'(beta[(g/1)*8 +: 8]), 1'b1);
        assign products[g*99 +: 99] = groupTerm(subtotal[16], nonzero[16], sa, sb,
            32'd6, 32'd35, 32'd885);
    end
endmodule

module accumulate_rtxblackwell_omma_sf_16864_f32_e2m1_e2m1_ue4m3_4x_b16_mxf4nvf4_seq(input wire [98:0] carry, input wire [395:0] products, output wire [63:0] sum, output wire [31:0] emax, output wire [31:0] flags);
    typedef logic [31:0] word_t;
    typedef logic [63:0] bits64_t;
    typedef struct packed {
        bits64_t mag;
        word_t expo;
        logic neg;
        logic isNan;
        logic isInf;
    } term64_t;

    function automatic word_t maximum(input word_t x, input word_t y);
        maximum = x < y ? y : x;
    endfunction

    function automatic word_t mask(input word_t n);
        mask = (32'd1 << n) - 32'd1;
    endfunction

    function automatic term64_t decode(input word_t bits, input word_t eb, input word_t fb, input word_t drop, input logic topFinite, input logic allFinite);
        word_t e;
        word_t f;
        word_t m;
        word_t h;
        logic neg;
        logic special;
        e = (bits >> (fb + drop)) & mask(eb);
        f = (bits >> drop) & mask(fb);
        m = e == 32'd0 ? f : ((32'd1 << fb) | f);
        h = maximum(32'd1, e) + 32'd1024 - mask(eb - 32'd1);
        neg = ((bits >> (eb + fb + drop)) & 32'd1) != 32'd0;
        special = !allFinite && e == mask(eb);
        decode = {bits64_t'(m), h, neg, special && (topFinite ? f == mask(fb) : f != 32'd0),
                  special && !topFinite && f == 32'd0};
    endfunction

    function automatic term64_t scaleDecode(input word_t raw, input logic ue4m3);
        term64_t s;
        s = decode(raw & 32'd127, 32'd4, 32'd3, 32'd0, 1'b1, 1'b0);
        scaleDecode = {ue4m3 ? s.mag : 64'd1, ue4m3 ? s.expo : (raw + 32'd897), 1'b0,
                       ue4m3 ? s.isNan : (raw == 32'd255), 1'b0};
    endfunction

    function automatic bits64_t rescale(input bits64_t m, input word_t fromFrac, input word_t toFrac);
        rescale = fromFrac <= toFrac ? (m << (toFrac - fromFrac)) : (m >> (fromFrac - toFrac));
    endfunction

    function automatic term64_t carryTerm(input term64_t c, input word_t fb, input word_t F, input word_t zeroExp);
        carryTerm = {rescale(c.mag, fb, F), c.mag == 64'd0 ? zeroExp : c.expo, c.neg, c.isNan, c.isInf};
    endfunction

    function automatic term64_t laneTerm(input term64_t a, input term64_t b, input term64_t alpha, input term64_t beta, input word_t fracSum, input word_t F, input word_t zeroExp);
        bits64_t m;
        word_t e;
        logic invalid;
        m = a.mag * b.mag;
        e = m == 64'd0 ? zeroExp : (a.expo + b.expo + alpha.expo + beta.expo - 32'd3072);
        invalid = a.isNan || b.isNan || (a.isInf && b.mag == 64'd0) || (b.isInf && a.mag == 64'd0) || alpha.isNan || beta.isNan;
        laneTerm = {rescale(m, fracSum, F), e, a.neg != b.neg, invalid, a.isInf || b.isInf};
    endfunction

    function automatic bits64_t signedMag(input bits64_t mag, input logic neg);
        signedMag = neg ? (64'd0 - mag) : mag;
    endfunction

    function automatic bits64_t fp4Product(input term64_t a, input term64_t b);
        fp4Product = signedMag((a.mag * b.mag) << (a.expo + b.expo - 32'd2048), a.neg != b.neg);
    endfunction

    function automatic term64_t groupTerm(input bits64_t sum, input logic nonzero, input term64_t a, input term64_t b, input word_t scaleFrac, input word_t F, input word_t zeroExp);
        logic neg;
        bits64_t mag;
        word_t expo;
        neg = sum >= 64'd9223372036854775808;
        mag = signedMag(sum, neg) * a.mag * b.mag;
        expo = (!nonzero || a.mag == 64'd0 || b.mag == 64'd0) ? zeroExp : (a.expo + b.expo - 32'd1024);
        groupTerm = {rescale(mag, 32'd2 + scaleFrac, F), expo, neg, a.isNan || b.isNan, 1'b0};
    endfunction

    function automatic word_t specialFlags(input term64_t t);
        specialFlags = t.isNan ? 32'd1 : (t.isInf ? (t.neg ? 32'd4 : 32'd2) : 32'd0);
    endfunction

    function automatic bits64_t aligned(input term64_t t, input word_t emax);
        aligned = signedMag(t.mag >> (emax - t.expo), t.neg);
    endfunction

    function automatic word_t topBit(input bits64_t x);
        bits64_t hi32;
        bits64_t hi16;
        bits64_t hi8;
        bits64_t hi4;
        bits64_t hi2;
        bits64_t hi1;
        bits64_t a;
        bits64_t b;
        bits64_t c;
        bits64_t d;
        bits64_t e;
        hi32 = x >> 32'd32;
        a = hi32 == 64'd0 ? x : hi32;
        hi16 = a >> 32'd16;
        b = hi16 == 64'd0 ? a : hi16;
        hi8 = b >> 32'd8;
        c = hi8 == 64'd0 ? b : hi8;
        hi4 = c >> 32'd4;
        d = hi4 == 64'd0 ? c : hi4;
        hi2 = d >> 32'd2;
        e = hi2 == 64'd0 ? d : hi2;
        hi1 = e >> 32'd1;
        topBit = (hi32 == 64'd0 ? 32'd0 : 32'd32) + (hi16 == 64'd0 ? 32'd0 : 32'd16) +
                 (hi8 == 64'd0 ? 32'd0 : 32'd8) + (hi4 == 64'd0 ? 32'd0 : 32'd4) +
                 (hi2 == 64'd0 ? 32'd0 : 32'd2) + (hi1 == 64'd0 ? 32'd0 : 32'd1);
    endfunction

    function automatic bits64_t quantize(input bits64_t mag, input word_t source, input word_t target, input logic rne);
        word_t shift;
        word_t guardPos;
        bits64_t kept;
        logic guardBit;
        logic sticky;
        shift = target - source;
        guardPos = shift - 32'd1;
        kept = mag >> shift;
        guardBit = ((mag >> guardPos) & 64'd1) != 64'd0;
        sticky = (mag & ((64'd1 << guardPos) - 64'd1)) != 64'd0;
        quantize = target <= source ? (mag << (source - target)) :
                   (kept + (rne && guardBit && (sticky || (kept & 64'd1) != 64'd0) ? 64'd1 : 64'd0));
    endfunction

    function automatic word_t encodeFinite(input bits64_t sum, input word_t emax, input word_t eb, input word_t fb, input word_t F, input logic rne);
        logic neg;
        bits64_t mag;
        word_t bias;
        bits64_t hidden;
        word_t scale;
        bits64_t rounded;
        logic carry;
        bits64_t sig;
        word_t code;
        word_t signBits;
        word_t ex;
        neg = sum >= 64'd9223372036854775808;
        mag = signedMag(sum, neg);
        bias = mask(eb - 32'd1);
        hidden = 64'd1 << fb;
        scale = maximum(topBit(mag) + emax - F, 32'd1025 - bias);
        rounded = quantize(mag, emax + fb, scale + F, rne);
        carry = rounded >= (hidden << 32'd1);
        sig = carry ? (rounded >> 32'd1) : rounded;
        code = scale - 32'd1024 + bias + (carry ? 32'd1 : 32'd0);
        signBits = neg ? (32'd1 << (eb + fb)) : 32'd0;
        ex = sig < hidden ? 32'd0 : code;
        encodeFinite = sig == 64'd0 ? 32'd0 :
                       (code >= mask(eb) ? (signBits | (mask(eb) << fb)) :
                       (signBits | (ex << fb) | (word_t'(sig) & mask(fb))));
    endfunction

    function automatic word_t finish(input bits64_t sum, input word_t emax, input word_t flags, input word_t eb, input word_t fb, input word_t F, input logic rne);
        word_t infBits;
        infBits = mask(eb) << fb;
        finish = (flags & 32'd1) != 32'd0 || (flags & 32'd6) == 32'd6 ? mask(eb + fb) :
                 (flags == 32'd2 ? infBits :
                 (flags == 32'd4 ? (infBits | (32'd1 << (eb + fb))) :
                 encodeFinite(sum, emax, eb, fb, F, rne)));
    endfunction
    wire [31:0] exponent [0:4];
    wire [31:0] status [0:4];
    wire [63:0] partial [0:4];
    term64_t c;
    assign c = carry;
    assign exponent[0] = c.expo;
    assign status[0] = specialFlags(c);
    assign partial[0] = aligned(c, emax);
    for (genvar i = 0; i < 4; i = i + 1) begin : terms
        term64_t t;
        assign t = products[i*99 +: 99];
        assign exponent[i+1] = maximum(exponent[i], t.expo);
        assign status[i+1] = status[i] | specialFlags(t);
        assign partial[i+1] = partial[i] + aligned(t, emax);
    end
    assign emax = exponent[4];
    assign flags = status[4];
    assign sum = partial[4];
endmodule

module encode_rtxblackwell_omma_sf_16864_f32_e2m1_e2m1_ue4m3_4x_b16_mxf4nvf4_seq(input wire [63:0] sum, input wire [31:0] emax, input wire [31:0] flags, output wire [31:0] d);
    typedef logic [31:0] word_t;
    typedef logic [63:0] bits64_t;
    typedef struct packed {
        bits64_t mag;
        word_t expo;
        logic neg;
        logic isNan;
        logic isInf;
    } term64_t;

    function automatic word_t maximum(input word_t x, input word_t y);
        maximum = x < y ? y : x;
    endfunction

    function automatic word_t mask(input word_t n);
        mask = (32'd1 << n) - 32'd1;
    endfunction

    function automatic term64_t decode(input word_t bits, input word_t eb, input word_t fb, input word_t drop, input logic topFinite, input logic allFinite);
        word_t e;
        word_t f;
        word_t m;
        word_t h;
        logic neg;
        logic special;
        e = (bits >> (fb + drop)) & mask(eb);
        f = (bits >> drop) & mask(fb);
        m = e == 32'd0 ? f : ((32'd1 << fb) | f);
        h = maximum(32'd1, e) + 32'd1024 - mask(eb - 32'd1);
        neg = ((bits >> (eb + fb + drop)) & 32'd1) != 32'd0;
        special = !allFinite && e == mask(eb);
        decode = {bits64_t'(m), h, neg, special && (topFinite ? f == mask(fb) : f != 32'd0),
                  special && !topFinite && f == 32'd0};
    endfunction

    function automatic term64_t scaleDecode(input word_t raw, input logic ue4m3);
        term64_t s;
        s = decode(raw & 32'd127, 32'd4, 32'd3, 32'd0, 1'b1, 1'b0);
        scaleDecode = {ue4m3 ? s.mag : 64'd1, ue4m3 ? s.expo : (raw + 32'd897), 1'b0,
                       ue4m3 ? s.isNan : (raw == 32'd255), 1'b0};
    endfunction

    function automatic bits64_t rescale(input bits64_t m, input word_t fromFrac, input word_t toFrac);
        rescale = fromFrac <= toFrac ? (m << (toFrac - fromFrac)) : (m >> (fromFrac - toFrac));
    endfunction

    function automatic term64_t carryTerm(input term64_t c, input word_t fb, input word_t F, input word_t zeroExp);
        carryTerm = {rescale(c.mag, fb, F), c.mag == 64'd0 ? zeroExp : c.expo, c.neg, c.isNan, c.isInf};
    endfunction

    function automatic term64_t laneTerm(input term64_t a, input term64_t b, input term64_t alpha, input term64_t beta, input word_t fracSum, input word_t F, input word_t zeroExp);
        bits64_t m;
        word_t e;
        logic invalid;
        m = a.mag * b.mag;
        e = m == 64'd0 ? zeroExp : (a.expo + b.expo + alpha.expo + beta.expo - 32'd3072);
        invalid = a.isNan || b.isNan || (a.isInf && b.mag == 64'd0) || (b.isInf && a.mag == 64'd0) || alpha.isNan || beta.isNan;
        laneTerm = {rescale(m, fracSum, F), e, a.neg != b.neg, invalid, a.isInf || b.isInf};
    endfunction

    function automatic bits64_t signedMag(input bits64_t mag, input logic neg);
        signedMag = neg ? (64'd0 - mag) : mag;
    endfunction

    function automatic bits64_t fp4Product(input term64_t a, input term64_t b);
        fp4Product = signedMag((a.mag * b.mag) << (a.expo + b.expo - 32'd2048), a.neg != b.neg);
    endfunction

    function automatic term64_t groupTerm(input bits64_t sum, input logic nonzero, input term64_t a, input term64_t b, input word_t scaleFrac, input word_t F, input word_t zeroExp);
        logic neg;
        bits64_t mag;
        word_t expo;
        neg = sum >= 64'd9223372036854775808;
        mag = signedMag(sum, neg) * a.mag * b.mag;
        expo = (!nonzero || a.mag == 64'd0 || b.mag == 64'd0) ? zeroExp : (a.expo + b.expo - 32'd1024);
        groupTerm = {rescale(mag, 32'd2 + scaleFrac, F), expo, neg, a.isNan || b.isNan, 1'b0};
    endfunction

    function automatic word_t specialFlags(input term64_t t);
        specialFlags = t.isNan ? 32'd1 : (t.isInf ? (t.neg ? 32'd4 : 32'd2) : 32'd0);
    endfunction

    function automatic bits64_t aligned(input term64_t t, input word_t emax);
        aligned = signedMag(t.mag >> (emax - t.expo), t.neg);
    endfunction

    function automatic word_t topBit(input bits64_t x);
        bits64_t hi32;
        bits64_t hi16;
        bits64_t hi8;
        bits64_t hi4;
        bits64_t hi2;
        bits64_t hi1;
        bits64_t a;
        bits64_t b;
        bits64_t c;
        bits64_t d;
        bits64_t e;
        hi32 = x >> 32'd32;
        a = hi32 == 64'd0 ? x : hi32;
        hi16 = a >> 32'd16;
        b = hi16 == 64'd0 ? a : hi16;
        hi8 = b >> 32'd8;
        c = hi8 == 64'd0 ? b : hi8;
        hi4 = c >> 32'd4;
        d = hi4 == 64'd0 ? c : hi4;
        hi2 = d >> 32'd2;
        e = hi2 == 64'd0 ? d : hi2;
        hi1 = e >> 32'd1;
        topBit = (hi32 == 64'd0 ? 32'd0 : 32'd32) + (hi16 == 64'd0 ? 32'd0 : 32'd16) +
                 (hi8 == 64'd0 ? 32'd0 : 32'd8) + (hi4 == 64'd0 ? 32'd0 : 32'd4) +
                 (hi2 == 64'd0 ? 32'd0 : 32'd2) + (hi1 == 64'd0 ? 32'd0 : 32'd1);
    endfunction

    function automatic bits64_t quantize(input bits64_t mag, input word_t source, input word_t target, input logic rne);
        word_t shift;
        word_t guardPos;
        bits64_t kept;
        logic guardBit;
        logic sticky;
        shift = target - source;
        guardPos = shift - 32'd1;
        kept = mag >> shift;
        guardBit = ((mag >> guardPos) & 64'd1) != 64'd0;
        sticky = (mag & ((64'd1 << guardPos) - 64'd1)) != 64'd0;
        quantize = target <= source ? (mag << (source - target)) :
                   (kept + (rne && guardBit && (sticky || (kept & 64'd1) != 64'd0) ? 64'd1 : 64'd0));
    endfunction

    function automatic word_t encodeFinite(input bits64_t sum, input word_t emax, input word_t eb, input word_t fb, input word_t F, input logic rne);
        logic neg;
        bits64_t mag;
        word_t bias;
        bits64_t hidden;
        word_t scale;
        bits64_t rounded;
        logic carry;
        bits64_t sig;
        word_t code;
        word_t signBits;
        word_t ex;
        neg = sum >= 64'd9223372036854775808;
        mag = signedMag(sum, neg);
        bias = mask(eb - 32'd1);
        hidden = 64'd1 << fb;
        scale = maximum(topBit(mag) + emax - F, 32'd1025 - bias);
        rounded = quantize(mag, emax + fb, scale + F, rne);
        carry = rounded >= (hidden << 32'd1);
        sig = carry ? (rounded >> 32'd1) : rounded;
        code = scale - 32'd1024 + bias + (carry ? 32'd1 : 32'd0);
        signBits = neg ? (32'd1 << (eb + fb)) : 32'd0;
        ex = sig < hidden ? 32'd0 : code;
        encodeFinite = sig == 64'd0 ? 32'd0 :
                       (code >= mask(eb) ? (signBits | (mask(eb) << fb)) :
                       (signBits | (ex << fb) | (word_t'(sig) & mask(fb))));
    endfunction

    function automatic word_t finish(input bits64_t sum, input word_t emax, input word_t flags, input word_t eb, input word_t fb, input word_t F, input logic rne);
        word_t infBits;
        infBits = mask(eb) << fb;
        finish = (flags & 32'd1) != 32'd0 || (flags & 32'd6) == 32'd6 ? mask(eb + fb) :
                 (flags == 32'd2 ? infBits :
                 (flags == 32'd4 ? (infBits | (32'd1 << (eb + fb))) :
                 encodeFinite(sum, emax, eb, fb, F, rne)));
    endfunction
    word_t result;
    assign result = finish(sum, emax, flags, 32'd8, 32'd23, 32'd35, 1'b0);
    assign d = result[31:0];
endmodule

module dpa_rtxblackwell_omma_sf_16864_f32_e2m1_e2m1_ue4m3_4x_b16_mxf4nvf4_seq(input wire clk, input wire [255:0] a, input wire [255:0] b, input wire [31:0] c, input wire [31:0] alpha, input wire [31:0] beta, output wire [31:0] d);
    reg [255:0] a_q;
    reg [255:0] b_q;
    reg [31:0] c_q;
    reg [31:0] alpha_q;
    reg [31:0] beta_q;
    reg [98:0] carry_q;
    reg [395:0] products_q;
    reg [63:0] sum_q;
    reg [31:0] emax_q;
    reg [31:0] flags_q;
    reg [31:0] d_q;
    wire [98:0] carry;
    wire [395:0] products;
    wire [63:0] sum;
    wire [31:0] emax;
    wire [31:0] flags;
    wire [31:0] result;
    prepare_rtxblackwell_omma_sf_16864_f32_e2m1_e2m1_ue4m3_4x_b16_mxf4nvf4_seq prepare(a_q, b_q, c_q, alpha_q, beta_q, carry, products);
    accumulate_rtxblackwell_omma_sf_16864_f32_e2m1_e2m1_ue4m3_4x_b16_mxf4nvf4_seq accumulate(carry_q, products_q, sum, emax, flags);
    encode_rtxblackwell_omma_sf_16864_f32_e2m1_e2m1_ue4m3_4x_b16_mxf4nvf4_seq encode(sum_q, emax_q, flags_q, result);
    always @(posedge clk) begin
        a_q <= a;
        b_q <= b;
        c_q <= c;
        alpha_q <= alpha;
        beta_q <= beta;
        carry_q <= carry;
        products_q <= products;
        sum_q <= sum;
        emax_q <= emax;
        flags_q <= flags;
        d_q <= result;
    end
    assign d = d_q;
endmodule

module mma_rtxblackwell_omma_sf_16864_f32_e2m1_e2m1_ue4m3_4x_b16_mxf4nvf4_seq(input wire clk, rst, in_valid, output wire out_valid, input wire [4095:0] a, input wire [2047:0] b, input wire [4095:0] c, input wire [511:0] alpha, input wire [255:0] beta, output wire [4095:0] d);
    wire [4095:0] result;
    reg v0, v1, v2, v3;
    always @(posedge clk) begin
        v0 <= !rst && in_valid;
        v1 <= !rst && v0;
        v2 <= !rst && v1;
        v3 <= !rst && v2;
    end
    assign out_valid = v3;
    assign d = v3 ? result : 4096'd0;
    for (genvar r = 0; r < 16; r = r + 1) begin : rows
        for (genvar s = 0; s < 8; s = s + 1) begin : columns
            wire [255:0] column;
            for (genvar j = 0; j < 64; j = j + 1) begin : lanes
                assign column[j*4 +: 4] = b[(j*8+s)*4 +: 4];
            end
            wire [31:0] betaColumn;
            for (genvar j = 0; j < 4; j = j + 1) begin : blocks
                assign betaColumn[j*8 +: 8] = beta[(j*8+s)*8 +: 8];
            end
            dpa_rtxblackwell_omma_sf_16864_f32_e2m1_e2m1_ue4m3_4x_b16_mxf4nvf4_seq dot(clk, a[r*256 +: 256], column, c[(r*8+s)*32 +: 32],
                alpha[r*32 +: 32], betaColumn, result[(r*8+s)*32 +: 32]);
        end
    end
endmodule
