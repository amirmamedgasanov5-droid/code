package com.liquidglass.core

/**
 * AGSL Liquid Glass material, physically based.
 *
 *  - Rounded-rect SDF gives distance-to-edge and the in-plane outward direction `g`.
 *  - The glass has a convex-squircle bevel: height h(x) = (1 - (1-x)^4)^(1/4), x = 0 at the rim, 1 at the
 *    end of the bevel (flat plateau = perfectly clear glass, no distortion).
 *  - Real Snell refraction (n = 1.5) of a ray looking straight down on that surface: the slope h'(x)
 *    gives the incidence angle, the deflection is tan(theta1 - theta2). The backdrop is sampled from the
 *    INSIDE of the shape (convex lens: rim pixels show content pulled from the interior), concentrated in a
 *    thin ring right at the rim exactly like the real material.
 *  - Optional chromatic aberration (per-channel deflection).
 *  - Lighting from the same surface: a 3D normal N = (g * slope, 1), Blinn-Phong highlight from a key
 *    light top-left plus a weaker one from the opposite side, Fresnel term, and an inner shadow on the
 *    side facing away from the light. No drawn outline: the rim exists only where the surface is tilted.
 *
 * Output is premultiplied and anti-aliased by the SDF.
 */
object LiquidGlassShader {
    const val SOURCE: String = """
uniform shader content;
uniform float2 uBounds;
uniform float2 uCenter;
uniform float2 uHalf;
uniform float  uRadius;
uniform float  uBevel;
uniform float  uAmount;
uniform float  uCA;
uniform float  uSat;
uniform float4 uTint;
uniform float  uSpec;
uniform float  uShine;
uniform float  uFres;
uniform float  uInner;
uniform float  uRimW;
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

    float e = 0.75;
    float2 g = float2(
        sdRR(p + float2(e, 0.0), uHalf, uRadius) - sdRR(p - float2(e, 0.0), uHalf, uRadius),
        sdRR(p + float2(0.0, e), uHalf, uRadius) - sdRR(p - float2(0.0, e), uHalf, uRadius));
    float gl = length(g);
    float2 gn = gl > 0.0001 ? g / gl : float2(0.0, -1.0);

    // ---- bevel height profile (convex squircle) -------------------------------------------------
    float x = clamp(-d / uBevel, 0.0, 1.0);
    float uu = 1.0 - x;
    float u2 = uu * uu;
    float u4 = u2 * u2;
    float h = pow(max(1.0 - u4, 0.0001), 0.25);
    float slope = min(uu * u2 / (h * h * h), 60.0);

    // ---- Snell refraction, n = 1.5 -------------------------------------------------------------
    float th1 = atan(slope);
    float th2 = asin(sin(th1) / 1.5);
    float defl = tan(th1 - th2) / 1.1161;
    float mag = uAmount * defl;
    float edgeW = uu;
    float2 inward = -gn;

    float2 lo = float2(1.0);
    float2 hi = uBounds - float2(1.0);
    half4 c0 = content.eval(clamp(frag + inward * mag * (1.0 + uCA * edgeW), lo, hi));
    half4 c1 = content.eval(clamp(frag + inward * mag, lo, hi));
    half4 c2 = content.eval(clamp(frag + inward * mag * (1.0 - uCA * edgeW), lo, hi));
    float3 col = float3(c0.r, c1.g, c2.b);

    // ---- material: vibrancy + tint ---------------------------------------------------------------
    float l = dot(col, float3(0.2126, 0.7152, 0.0722));
    col = mix(float3(l), col, uSat);
    col = mix(col, uTint.rgb, uTint.a);

    // ---- lighting from the surface normal --------------------------------------------------------
    float3 N = normalize(float3(gn * slope * 0.7, 1.0));
    float3 V = float3(0.0, 0.0, 1.0);
    float3 L1 = normalize(float3(-0.50, -0.68, 0.55));
    float3 L2 = normalize(float3(0.50, 0.68, 0.55));
    float3 H1 = normalize(L1 + V);
    float3 H2 = normalize(L2 + V);

    float rd = -d / uRimW;
    float band = exp(-pow((rd - 0.32) / 0.50, 2.0));
    float spec = pow(max(dot(N, H1), 0.0), uShine) + 0.55 * pow(max(dot(N, H2), 0.0), uShine);
    float fres = pow(1.0 - clamp(N.z, 0.0, 1.0), 4.0);
    float wide = exp(-pow((rd - 0.9) / 1.6, 2.0));
    float light = spec * band * uSpec + fres * wide * uFres;
    light = light * mix(1.0, 0.7, uDark);

    float inner = (1.0 - smoothstep(0.0, uRimW * 3.0, -d));
    float shade = clamp(-dot(gn, L1.xy) * 1.3, 0.0, 1.0) * inner * uInner;

    // crisp thin edge line: a hairline of slight occlusion right at the rim (visible on light backgrounds)
    float edgeLine = 1.0 - smoothstep(0.0, uRimW * 0.45, -d);
    float edgeDark = edgeLine * 0.11 * clamp(uSpec, 0.0, 1.0) * (1.0 - 0.6 * uDark) * (1.0 - min(spec * band, 1.0));

    col = col + float3(light);
    col = col * (1.0 - shade * 0.38) * (1.0 - edgeDark);

    // ---- interactive touch light -----------------------------------------------------------------
    float td = length(frag - uTouch);
    float tl = uTouchAmt * (1.0 - smoothstep(0.0, uBevel * 3.5, td));
    col = col + float3(0.16 * tl * tl + 0.04 * tl);

    col = clamp(col, 0.0, 1.0);
    return half4(half3(col * cover), half(cover));
}
"""
}
