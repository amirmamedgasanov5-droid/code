package com.liquidglass.core

/**
 * AGSL source of the Liquid Glass material.
 *
 * The shader runs on the (already blurred) backdrop of a glass shape and does what Apple's
 * material does on top of the blur:
 *
 *  1. Signed-distance-field of the rounded rectangle -> exact edge position + outward normal.
 *  2. Lens refraction: inside the "bevel" band the backdrop is sampled from *outside* the shape
 *     (content is bent / compressed towards the rim like a convex glass dome).
 *  3. Chromatic dispersion: R/G/B are sampled with slightly different refraction strength.
 *  4. Optional interior magnification (the selected-tab "lens" while it is pressed / moving).
 *  5. Saturation boost + tint (the "regular" glass look).
 *  6. Specular rim lit from the top-left (and a weaker bounce from the bottom-right) + soft inner glow.
 *  7. Interactive touch light (the shimmer that follows the finger on `.interactive()` glass).
 *
 * Output is premultiplied, anti-aliased by the SDF, so no clipping is required.
 */
object LiquidGlassShader {
    const val SOURCE: String = """
uniform shader content;
uniform float2 uBounds;
uniform float2 uCenter;
uniform float2 uHalf;
uniform float  uRadius;
uniform float  uBevel;
uniform float  uRefract;
uniform float  uDisp;
uniform float  uMag;
uniform float  uSat;
uniform float4 uTint;
uniform float  uRim;
uniform float  uRimW;
uniform float  uPress;
uniform float  uDark;
uniform float2 uTouch;
uniform float  uTouchAmt;

float sdRR(float2 p, float2 b, float r) {
    float2 q = abs(p) - b + float2(r);
    return length(max(q, float2(0.0))) + min(max(q.x, q.y), 0.0) - r;
}

half4 main(float2 frag) {
    float2 p = frag - uCenter;
    float d = sdRR(p, uHalf, uRadius);
    float cover = clamp(0.5 - d, 0.0, 1.0);
    if (cover <= 0.0) {
        return half4(0.0);
    }

    // Outward normal from the SDF gradient.
    float e = 0.75;
    float2 g = float2(
        sdRR(p + float2(e, 0.0), uHalf, uRadius) - sdRR(p - float2(e, 0.0), uHalf, uRadius),
        sdRR(p + float2(0.0, e), uHalf, uRadius) - sdRR(p - float2(0.0, e), uHalf, uRadius));
    float gl = length(g);
    float2 n = gl > 0.0001 ? g / gl : float2(0.0, -1.0);

    // Refraction profile: 0 in the interior, 1 at the very edge (steep near the rim).
    float depth = clamp(-d / uBevel, 0.0, 1.0);
    float k = 1.0 - depth;
    float f = k * k * (0.30 + 0.70 * k);
    float refr = uRefract * (1.0 + 0.6 * uPress);
    float2 off = n * f * refr;

    // Interior magnification around the shape centre.
    float2 base = uCenter + p * (1.0 - uMag);

    float2 lo = float2(1.0);
    float2 hi = uBounds - float2(1.0);
    half4 c0 = content.eval(clamp(base + off * (1.0 - uDisp), lo, hi));
    half4 c1 = content.eval(clamp(base + off,                 lo, hi));
    half4 c2 = content.eval(clamp(base + off * (1.0 + uDisp), lo, hi));
    float3 col = float3(c0.r, c1.g, c2.b);

    // Saturation + tint.
    float l = dot(col, float3(0.299, 0.587, 0.114));
    col = mix(float3(l), col, uSat);
    col = mix(col, uTint.rgb, uTint.a);

    // Lighting on the rim.
    float2 L = normalize(float2(-0.55, -0.83));
    float s1 = max(dot(n, L), 0.0);
    float s2 = max(dot(n, -L), 0.0);
    float spec = pow(s1, 1.6) + 0.55 * pow(s2, 1.6);
    float rimK = mix(1.0, 0.72, uDark);

    float rimMask = 1.0 - smoothstep(0.0, uRimW, -d);
    float rim = rimMask * (0.20 + 0.95 * spec) * uRim * rimK;

    float glowMask = 1.0 - smoothstep(0.0, uBevel * 0.9, -d);
    float glow = glowMask * glowMask * (0.035 + 0.17 * spec) * uRim * rimK;

    // Subtle inner shade on the side facing away from the light -> thickness.
    float shade = glowMask * glowMask * (1.0 - min(spec, 1.0)) * 0.05;

    col = col + float3(rim + glow) - float3(shade);
    col = col + float3(0.09 * uPress);

    // Interactive touch light.
    float td = length(frag - uTouch);
    float tl = uTouchAmt * (1.0 - smoothstep(0.0, uBevel * 3.2, td));
    col = col + float3(0.20 * tl * tl + 0.05 * tl);

    col = clamp(col, 0.0, 1.0);
    return half4(half3(col * cover), half(cover));
}
"""
}
