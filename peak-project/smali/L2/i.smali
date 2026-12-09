.class public abstract synthetic LL2/i;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static bridge synthetic A(Landroid/graphics/RuntimeShader;)V
    .locals 2

    const-string v0, "dispersion"

    const v1, 0x3ccccccd    # 0.025f

    invoke-virtual {p0, v0, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    return-void
.end method

.method public static bridge synthetic B(Landroid/graphics/RuntimeShader;)V
    .locals 2

    const-string v0, "blurR"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    return-void
.end method

.method public static bridge synthetic C(Landroid/graphics/RuntimeShader;)V
    .locals 2

    const-string v0, "shine"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    return-void
.end method

.method public static bridge synthetic D(Landroid/graphics/RuntimeShader;)V
    .locals 2

    const-string v0, "adapt"

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    return-void
.end method

.method public static bridge synthetic a(Landroid/graphics/RuntimeShader;)Landroid/graphics/RenderEffect;
    .locals 1

    const-string v0, "content"

    invoke-static {p0, v0}, Landroid/graphics/RenderEffect;->createRuntimeShaderEffect(Landroid/graphics/RuntimeShader;Ljava/lang/String;)Landroid/graphics/RenderEffect;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic b()Landroid/graphics/RuntimeShader;
    .locals 2

    new-instance v0, Landroid/graphics/RuntimeShader;

    const-string v1, "\nuniform shader content;\nuniform float2 center;\nuniform float2 halfSize;\nuniform float radius;\nuniform float bezel;\nuniform float strength;\nuniform float magnify;\nuniform float blurR;\nuniform float shine;\nuniform float2 lightDir;   // \u043a\u0443\u0434\u0430 \u0441\u043c\u043e\u0442\u0440\u0438\u0442 \u0441\u0432\u0435\u0442 \u0432 \u043f\u043b\u043e\u0441\u043a\u043e\u0441\u0442\u0438 \u044d\u043a\u0440\u0430\u043d\u0430 (\u0438\u0437 \u0434\u0430\u0442\u0447\u0438\u043a\u0430 \u043d\u0430\u043a\u043b\u043e\u043d\u0430)\nuniform float gain;        // \u0441\u0438\u043b\u0430 \u0431\u043b\u0438\u043a\u0430 \u043f\u043e \u043e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u044e \u0432\u043e\u043a\u0440\u0443\u0433\nuniform float adapt;       // 1 \u2014 \u0441\u0442\u0435\u043a\u043b\u043e \u043f\u043e\u0434\u0441\u0442\u0440\u0430\u0438\u0432\u0430\u0435\u0442\u0441\u044f \u043f\u043e\u0434 \u044f\u0440\u043a\u043e\u0441\u0442\u044c \u0444\u043e\u043d\u0430\nuniform float2 clampMin;\nuniform float2 clampMax;\nuniform float dispersion;  // \u0440\u0430\u0437\u0431\u0440\u043e\u0441 \u0446\u0432\u0435\u0442\u043e\u0432: \u043a\u0440\u0430\u0441\u043d\u044b\u0439 \u0438 \u0441\u0438\u043d\u0438\u0439 \u0431\u0435\u0440\u0443\u0442\u0441\u044f \u0441 \u0440\u0430\u0437\u043d\u044b\u0445 \u0442\u043e\u0447\u0435\u043a (\u0446\u0432\u0435\u0442\u043d\u0430\u044f \u043a\u0430\u0439\u043c\u0430)\n\nhalf4 tap(float2 c) {\n    if (blurR < 0.5) {\n        return content.eval(c);\n    }\n    half4 acc = half4(0.0);\n    for (int i = 0; i < 20; i++) {\n        float fi = float(i);\n        float a = fi * 2.39996323;\n        float r = blurR * sqrt((fi + 0.5) / 20.0);\n        acc += content.eval(c + r * float2(cos(a), sin(a)));\n    }\n    return acc / 20.0;\n}\n\nhalf4 main(float2 coord) {\n    float2 p = coord - center;\n    float2 inner = halfSize - float2(radius);\n    float2 q = abs(p) - inner;\n    float2 qm = max(q, float2(0.0));\n    float outside = length(qm);\n    float sd = outside + min(max(q.x, q.y), 0.0) - radius;\n    float depth = -sd;\n    float2 n;\n    if (outside > 0.0) {\n        n = normalize(qm) * sign(p);\n    } else if (q.x > q.y) {\n        n = float2(sign(p.x), 0.0);\n    } else {\n        n = float2(0.0, sign(p.y));\n    }\n    // \u0424\u0438\u0437\u0438\u043a\u0430 \u0433\u0440\u0430\u043d\u0438: \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0432\u044b\u0441\u043e\u0442\u044b \u2014 \u0447\u0435\u0442\u0432\u0435\u0440\u0442\u044c \u043e\u043a\u0440\u0443\u0436\u043d\u043e\u0441\u0442\u0438 (\u0432\u044b\u043f\u0443\u043a\u043b\u0430\u044f \u0433\u0440\u0430\u043d\u044c), \u0441\u0442\u0435\u043a\u043b\u043e n = 1.5.\n    // u: 0 \u0432 \u0433\u043b\u0443\u0431\u0438\u043d\u0435, 1 \u043d\u0430 \u0441\u0430\u043c\u043e\u043c \u043a\u0440\u0430\u044e. \u041d\u0430\u043a\u043b\u043e\u043d \u043f\u043e\u0432\u0435\u0440\u0445\u043d\u043e\u0441\u0442\u0438 \u0440\u0430\u0441\u0442\u0451\u0442 \u043a \u043a\u0440\u0430\u044e \u0434\u043e \u0431\u0435\u0441\u043a\u043e\u043d\u0435\u0447\u043d\u043e\u0441\u0442\u0438;\n    // \u043b\u0443\u0447, \u0438\u0434\u0443\u0449\u0438\u0439 \u043e\u0442\u0432\u0435\u0441\u043d\u043e, \u043f\u0440\u0435\u043b\u043e\u043c\u043b\u044f\u0435\u0442\u0441\u044f \u043d\u0430 \u0443\u0433\u043e\u043b (\u03b8 - \u03b8\'), \u043f\u043e \u0437\u0430\u043a\u043e\u043d\u0443 \u0421\u043d\u0435\u043b\u043b\u0438\u0443\u0441\u0430 sin \u03b8 = n sin \u03b8\'\n    // \u041f\u0440\u043e\u0444\u0438\u043b\u044c \u00ab\u0441\u043a\u0440\u0443\u0433\u043b\u0451\u043d\u043d\u044b\u0439 \u043a\u0432\u0430\u0434\u0440\u0430\u0442\u00bb h(x) = (1 - (1 - x)^4)^(1/4): \u0433\u043b\u0430\u0434\u043a\u043e \u043f\u0435\u0440\u0435\u0445\u043e\u0434\u0438\u0442 \u0432 \u043f\u043b\u043e\u0441\u043a\u0443\u044e \u0441\u0435\u0440\u0435\u0434\u0438\u043d\u0443\n    // (\u043d\u0430\u043a\u043b\u043e\u043d ~ (1 - x)^3 \u2192 0), \u043f\u043e\u044d\u0442\u043e\u043c\u0443 \u0443 \u043d\u0430\u0447\u0430\u043b\u0430 \u0438\u0441\u043a\u0430\u0436\u0435\u043d\u0438\u044f \u043d\u0435\u0442 \u043d\u0438 \u0438\u0437\u043b\u043e\u043c\u0430, \u043d\u0438 \u0432\u0438\u0434\u0438\u043c\u043e\u0439 \u0433\u0440\u0430\u043d\u0438\u0446\u044b\n    float x = clamp(depth / bezel, 0.0, 1.0);\n    float t = 1.0 - x;\n    // \u041a\u0430\u043a \u0443 \u043d\u0430\u0441\u0442\u043e\u044f\u0449\u0435\u0433\u043e Liquid Glass: \u043a\u0440\u0430\u0439 \u0431\u0435\u0440\u0451\u0442 \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0443 \u0418\u0417\u041d\u0423\u0422\u0420\u0418 \u043b\u0438\u043d\u0437\u044b (\u0437\u043d\u0430\u043a \u043c\u0438\u043d\u0443\u0441 \u043d\u0438\u0436\u0435), \u043f\u043e\u044d\u0442\u043e\u043c\u0443 \u0441\u043e\u0434\u0435\u0440\u0436\u0438\u043c\u043e\u0435\n    // \u0432\u044b\u0442\u044f\u0433\u0438\u0432\u0430\u0435\u0442\u0441\u044f \u043a \u043a\u0440\u0430\u044e, \u043a\u0430\u043a \u043a\u0430\u043f\u043b\u044f, \u0430 \u0441\u043d\u0430\u0440\u0443\u0436\u0438 \u0432 \u0441\u0442\u0435\u043a\u043b\u043e \u043d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u043f\u043e\u043f\u0430\u0434\u0430\u0435\u0442. \u0421\u043c\u0435\u0449\u0435\u043d\u0438\u0435 \u0440\u0430\u0441\u0442\u0451\u0442 \u043a\u0432\u0430\u0434\u0440\u0430\u0442\u0438\u0447\u043d\u043e;\n    // \u0443 \u0441\u0430\u043c\u043e\u0439 \u043a\u0440\u043e\u043c\u043a\u0438 \u0435\u0433\u043e \u043f\u0440\u043e\u0438\u0437\u0432\u043e\u0434\u043d\u0430\u044f \u0431\u043e\u043b\u044c\u0448\u0435 1, \u0438 \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u0442\u0430\u043c \u0437\u0430\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u0435\u0442\u0441\u044f (\u0432\u0441\u043f\u0443\u0447\u0438\u0432\u0430\u043d\u0438\u0435 \u0438 \u00ab\u0437\u0430\u0433\u0438\u0431\u00bb \u0437\u043d\u0430\u0447\u043a\u043e\u0432)\n    // \u0417\u0430\u043a\u043e\u043d \u0421\u043d\u0435\u043b\u043b\u0438\u0443\u0441\u0430 \u0434\u043b\u044f \u0432\u044b\u043f\u0443\u043a\u043b\u043e\u0439 \u043a\u0440\u043e\u043c\u043a\u0438: \u043d\u0430 \u0433\u043b\u0443\u0431\u0438\u043d\u0435 u (0 \u0432 \u0441\u0435\u0440\u0435\u0434\u0438\u043d\u0435, 1 \u043d\u0430 \u0441\u0430\u043c\u043e\u043c \u043a\u0440\u0430\u044e) \u0441\u0438\u043d\u0443\u0441 \u0443\u0433\u043b\u0430 \u043d\u0430\u043a\u043b\u043e\u043d\u0430 \u043f\u043e\u0432\u0435\u0440\u0445\u043d\u043e\u0441\u0442\u0438 \u0440\u0430\u0432\u0435\u043d u,\n    // \u043b\u0443\u0447 \u0432 \u0441\u0442\u0435\u043a\u043b\u0435 (n = 1,5) \u0438\u0434\u0451\u0442 \u043f\u043e\u0434 \u0443\u0433\u043b\u043e\u043c asin(u / 1,5), \u043f\u043e\u044d\u0442\u043e\u043c\u0443 \u043e\u0442\u043a\u043b\u043e\u043d\u044f\u0435\u0442\u0441\u044f \u043d\u0430 asin(u) - asin(u / 1,5); \u0441\u0434\u0432\u0438\u0433 \u0442\u043e\u0447\u043a\u0438, \u043e\u0442\u043a\u0443\u0434\u0430\n    // \u0431\u0435\u0440\u0451\u0442\u0441\u044f \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0430, = \u0442\u043e\u043b\u0449\u0438\u043d\u0430 \u0441\u0442\u0435\u043a\u043b\u0430 \u00d7 tan(\u043e\u0442\u043a\u043b\u043e\u043d\u0435\u043d\u0438\u0435). \u0412 \u0441\u0435\u0440\u0435\u0434\u0438\u043d\u0435 0, \u043a \u043a\u0440\u0430\u044e \u0440\u0430\u0441\u0442\u0451\u0442 \u0432\u0441\u0451 \u043a\u0440\u0443\u0447\u0435: \u0442\u0430\u043a \u0438 \u0432\u0435\u0434\u0451\u0442 \u0441\u0435\u0431\u044f \u0432\u043e\u0434\u0430 \u0432 \u0441\u0442\u0430\u043a\u0430\u043d\u0435\n    float uu = clamp(t, 0.0, 0.995);\n    float shift = strength * tan(asin(uu) - asin(uu / 1.5));\n    // \u0432\u0438\u0434\u0438\u043c\u044b\u0439 \u043d\u0430\u043a\u043b\u043e\u043d \u043f\u043e\u0432\u0435\u0440\u0445\u043d\u043e\u0441\u0442\u0438 \u0434\u043b\u044f \u043e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u044f (\u0432 \u0441\u0435\u0440\u0435\u0434\u0438\u043d\u0435 0, \u043a \u043a\u0440\u0430\u044e \u0440\u0430\u0441\u0442\u0451\u0442)\n    // \u0434\u043b\u044f \u043e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u044f \u043d\u0430\u043a\u043b\u043e\u043d \u0441\u043e\u0441\u0440\u0435\u0434\u043e\u0442\u043e\u0447\u0435\u043d \u0432 \u0441\u0430\u043c\u043e\u0439 \u043a\u0440\u043e\u043c\u043a\u0435 (t^4): \u0431\u043b\u0438\u043a \u0438 \u0441\u0432\u0435\u0442 \u2014 \u0442\u043e\u043d\u043a\u0438\u0439 \u043f\u043e\u044f\u0441\u043e\u043a \u0443 \u043a\u0440\u0430\u044f, \u0430 \u0441\u0435\u0440\u0435\u0434\u0438\u043d\u0430\n    // \u043b\u0438\u043d\u0437\u044b \u043f\u043b\u043e\u0441\u043a\u0430\u044f \u0438 \u0440\u043e\u0432\u043d\u0430\u044f, \u0431\u0435\u0437 \u00ab\u043f\u043e\u0434\u0443\u0448\u043a\u0438\u00bb\n    float slope = pow(t, 20.0) * 3.0;\n    // \u0428\u0430\u0440\u043e\u0432\u0430\u044f \u043b\u0438\u043d\u0437\u0430: \u0432 \u0446\u0435\u043d\u0442\u0440\u0435 \u0443\u0432\u0435\u043b\u0438\u0447\u0435\u043d\u0438\u0435 magnify, \u043a \u043a\u0440\u0430\u044e \u043e\u043d\u043e \u0441\u0445\u043e\u0434\u0438\u0442 \u043d\u0430 \u043d\u0435\u0442 (\u0442\u043e\u0447\u043a\u0430 \u0431\u0435\u0440\u0451\u0442\u0441\u044f \u0432\u0441\u0451 \u0431\u043b\u0438\u0436\u0435 \u043a \u0441\u0432\u043e\u0435\u043c\u0443 \u043c\u0435\u0441\u0442\u0443),\n    // \u043f\u043e\u044d\u0442\u043e\u043c\u0443 \u0441\u043e\u0434\u0435\u0440\u0436\u0438\u043c\u043e\u0435 \u0432\u044b\u043f\u0443\u043a\u043b\u043e\u0435, \u0430 \u043d\u0435 \u043f\u0440\u043e\u0441\u0442\u043e \u043a\u0440\u0443\u043f\u043d\u0435\u0435; \u0443 \u043a\u0440\u043e\u043c\u043a\u0438 \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u0441\u0436\u0430\u0442\u0430, \u043a\u0430\u043a \u0443 \u0441\u0442\u0435\u043a\u043b\u044f\u043d\u043d\u043e\u0433\u043e \u0448\u0430\u0440\u0430\n    float2 pe = p / max(halfSize, float2(1.0));\n    float rr = clamp(length(pe), 0.0, 1.0);\n    float sMul = 1.0 / magnify + (1.0 - 1.0 / magnify) * rr * rr * rr;\n    float2 base = center + p * sMul;\n    // \u0421\u0430\u043c\u044b\u0439 \u043a\u0440\u0430\u0439 \u0440\u0435\u0431\u0440\u0430: \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u0431\u0435\u0440\u0451\u0442\u0441\u044f \u0443\u0436\u0435 \u0421\u041d\u0410\u0420\u0423\u0416\u0418 \u043b\u0438\u043d\u0437\u044b \u0438 \u0437\u0430\u0433\u0438\u0431\u0430\u0435\u0442\u0441\u044f \u0432\u043d\u0443\u0442\u0440\u044c (\u043a\u0430\u043a \u0443 \u043a\u0440\u043e\u043c\u043a\u0438 \u0441\u0442\u0435\u043a\u043b\u0430 \u043d\u0430 iPhone: \u043f\u043e\u0434\u043f\u0438\u0441\u044c \u0443 \u043a\u0440\u0430\u044f\n    // \u043f\u043e\u0432\u0442\u043e\u0440\u044f\u0435\u0442\u0441\u044f \u0441\u0436\u0430\u0442\u044b\u043c \u0434\u0443\u0431\u043b\u0435\u043c). \u0412\u043d\u0443\u0442\u0440\u0438 \u0437\u043e\u043d\u044b \u043f\u043e-\u043f\u0440\u0435\u0436\u043d\u0435\u043c\u0443 \u0440\u0430\u0441\u0442\u044f\u0436\u0435\u043d\u0438\u0435 \u0438\u0437\u043d\u0443\u0442\u0440\u0438, \u0443 \u043a\u0440\u043e\u043c\u043a\u0438 \u0441\u0434\u0432\u0438\u0433 \u043c\u0435\u043d\u044f\u0435\u0442 \u0437\u043d\u0430\u043a\n    float rimT = smoothstep(0.55, 1.0, t);\n    float2 disp = -n * shift + n * (strength * 1.9 * rimT * rimT);\n    // \u041e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435 \u0432\u044b\u043f\u0443\u043a\u043b\u043e\u0439 \u0433\u0440\u0430\u043d\u0438 \u043f\u043e \u0435\u0451 \u043d\u043e\u0440\u043c\u0430\u043b\u0438 (\u043e\u0434\u043d\u043e \u0438 \u0442\u043e \u0436\u0435 \u0434\u043b\u044f \u0441\u0442\u0435\u043a\u043b\u0430 \u0438 \u0434\u043b\u044f \u0437\u043d\u0430\u0447\u043a\u043e\u0432): \u0441\u0432\u0435\u0442\u043b\u0430\u044f \u043f\u043e\u043b\u043e\u0441\u0430 \u043d\u0430 \u0441\u0442\u043e\u0440\u043e\u043d\u0435 \u0441\u0432\u0435\u0442\u0430,\n    // \u0441\u043b\u0430\u0431\u0435\u0435 \u043d\u0430 \u043f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043b\u043e\u0436\u043d\u043e\u0439, \u043f\u043b\u044e\u0441 \u0441\u0432\u0435\u0447\u0435\u043d\u0438\u0435 \u043f\u043e \u043a\u043e\u043d\u0442\u0443\u0440\u0443 (\u0424\u0440\u0435\u043d\u0435\u043b\u044c). \u0412 \u0441\u0435\u0440\u0435\u0434\u0438\u043d\u0435 \u043d\u0430\u043a\u043b\u043e\u043d 0, \u043f\u043e\u044d\u0442\u043e\u043c\u0443 \u0441\u0432\u0435\u0442 \u0442\u0430\u043c \u0433\u0430\u0441\u043d\u0435\u0442\n    float3 N = normalize(float3(n * slope, 1.0));\n    float3 Ld = normalize(float3(lightDir.x, lightDir.y, 0.75));\n    float3 Hh = normalize(Ld + float3(0.0, 0.0, 1.0));\n    float3 Ld2 = normalize(float3(-lightDir.x, -lightDir.y, 0.75));\n    float3 Hh2 = normalize(Ld2 + float3(0.0, 0.0, 1.0));\n    float lit = max(dot(N, Ld) - Ld.z, 0.0) * 0.07;\n    float spec = pow(max(dot(N, Hh), 0.0), 70.0) * 0.45;\n    float fres = pow(1.0 - N.z, 3.0) * 0.18;\n    float h = (lit + spec + fres) * gain;\n    half4 col;\n    if (shine > 0.5) {\n        // \u0434\u0438\u0441\u043f\u0435\u0440\u0441\u0438\u044f: \u043a\u0440\u0430\u0441\u043d\u044b\u0439, \u0437\u0435\u043b\u0451\u043d\u044b\u0439, \u0441\u0438\u043d\u0438\u0439 \u0431\u0435\u0440\u0443\u0442\u0441\u044f \u0447\u0443\u0442\u044c \u0441 \u0440\u0430\u0437\u043d\u044b\u0445 \u0442\u043e\u0447\u0435\u043a; \u043a\u0430\u0436\u0434\u0430\u044f \u0442\u043e\u0447\u043a\u0430 \u0443\u0441\u0440\u0435\u0434\u043d\u0435\u043d\u0430 \u043f\u043e 4 \u043e\u0442\u0441\u0447\u0451\u0442\u0430\u043c,\n        // \u0447\u0442\u043e\u0431\u044b \u043a\u0440\u0430\u044f \u0437\u043d\u0430\u0447\u043a\u043e\u0432 \u0438 \u0442\u0435\u043a\u0441\u0442\u0430 \u043f\u0440\u0438 \u0438\u0441\u043a\u0430\u0436\u0435\u043d\u0438\u0438 \u043e\u0441\u0442\u0430\u0432\u0430\u043b\u0438\u0441\u044c \u0433\u043b\u0430\u0434\u043a\u0438\u043c\u0438\n        half4 g = half4(0.0);\n        half4 r = half4(0.0);\n        half4 b = half4(0.0);\n        for (int i = 0; i < 4; i++) {\n            float2 j = float2((i == 0 || i == 3) ? -0.4 : 0.4, (i < 2) ? -0.4 : 0.4);\n            g += content.eval(base + disp + j);\n            r += content.eval(base + disp * 1.05 + j);\n            b += content.eval(base + disp * 0.95 + j);\n        }\n        g *= 0.25;\n        r *= 0.25;\n        b *= 0.25;\n        col = half4(r.r, g.g, b.b, g.a);\n        // \u041e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435 \u0432\u044b\u043f\u0443\u043a\u043b\u043e\u0439 \u043f\u043e\u0432\u0435\u0440\u0445\u043d\u043e\u0441\u0442\u0438 \u043f\u043e \u0435\u0451 \u043d\u043e\u0440\u043c\u0430\u043b\u0438: N = (\u043d\u0430\u043a\u043b\u043e\u043d \u043d\u0430\u0440\u0443\u0436\u0443, 1). \u0412 \u0441\u0435\u0440\u0435\u0434\u0438\u043d\u0435 \u043d\u0430\u043a\u043b\u043e\u043d 0, \u043f\u043e\u044d\u0442\u043e\u043c\u0443\n        // \u0441\u0432\u0435\u0442 \u0438 \u0442\u0435\u043d\u044c \u043f\u043b\u0430\u0432\u043d\u043e \u0438\u0441\u0447\u0435\u0437\u0430\u044e\u0442 \u0432\u043d\u0443\u0442\u0440\u044c \u2014 \u043d\u0438\u043a\u0430\u043a\u043e\u0439 \u0432\u0438\u0434\u0438\u043c\u043e\u0439 \u0433\u0440\u0430\u043d\u0438\u0446\u044b, \u0441\u0442\u0435\u043a\u043b\u043e \u0432\u044b\u0433\u043b\u044f\u0434\u0438\u0442 \u0446\u0435\u043b\u044c\u043d\u044b\u043c.\n        float innerShadow = 0.0;\n        col.rgb = col.rgb + half3(h);\n        col.a = clamp(col.a + h + innerShadow * (1.0 - col.a), 0.0, 1.0);\n    } else {\n        // \u0426\u0432\u0435\u0442\u043d\u0430\u044f \u043a\u0430\u0439\u043c\u0430: \u0447\u0435\u043c \u0433\u043b\u0443\u0431\u0436\u0435 \u0432 \u043a\u0440\u043e\u043c\u043a\u0435, \u0442\u0435\u043c \u0441\u0438\u043b\u044c\u043d\u0435\u0435 \u043a\u0440\u0430\u0441\u043d\u044b\u0439 \u0438 \u0441\u0438\u043d\u0438\u0439 \u0440\u0430\u0441\u0445\u043e\u0434\u044f\u0442\u0441\u044f\n        float spread = dispersion * smoothstep(0.0, 1.0, t);\n        half4 cg = tap(clamp(base + disp, clampMin, clampMax));\n        half4 cr = tap(clamp(base + disp * (1.0 + spread * 3.0), clampMin, clampMax));\n        half4 cb = tap(clamp(base + disp * (1.0 - spread * 3.0), clampMin, clampMax));\n        col = half4(cr.r, cg.g, cb.b, cg.a);\n        if (adapt > 0.5) {\n            // \u043a\u0430\u043a \u0443 \u043d\u0430\u0441\u0442\u043e\u044f\u0449\u0435\u0433\u043e \u0441\u0442\u0435\u043a\u043b\u0430: \u0444\u043e\u043d \u043f\u043e\u0434 \u043d\u0438\u043c \u0447\u0443\u0442\u044c \u043d\u0430\u0441\u044b\u0449\u0435\u043d\u043d\u0435\u0435, \u0430 \u043d\u0430\u0434 \u0441\u0432\u0435\u0442\u043b\u044b\u043c \u0441\u043e\u0434\u0435\u0440\u0436\u0438\u043c\u044b\u043c \u043e\u043d\u043e \u0442\u0435\u043c\u043d\u0435\u0435\u0442,\n            // \u0447\u0442\u043e\u0431\u044b \u0437\u043d\u0430\u0447\u043a\u0438 \u0438 \u043f\u043e\u0434\u043f\u0438\u0441\u0438 \u043d\u0430 \u043d\u0451\u043c \u043e\u0441\u0442\u0430\u0432\u0430\u043b\u0438\u0441\u044c \u0447\u0438\u0442\u0430\u0435\u043c\u044b\u043c\u0438\n            half lum = dot(col.rgb, half3(0.299, 0.587, 0.114));\n            col.rgb = mix(half3(lum), col.rgb, half(1.3));\n            col.rgb *= half(1.0 - 0.5 * smoothstep(0.30, 0.85, float(lum)));\n        }\n    }\n    return col;\n}\n"

    invoke-direct {v0, v1}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static bridge synthetic c(Ljava/lang/Object;)Landroid/graphics/RuntimeShader;
    .locals 0

    check-cast p0, Landroid/graphics/RuntimeShader;

    return-object p0
.end method

.method public static bridge synthetic d()Landroid/os/VibrationAttributes;
    .locals 1

    const/16 v0, 0x13

    invoke-static {v0}, Landroid/os/VibrationAttributes;->createForUsage(I)Landroid/os/VibrationAttributes;

    move-result-object v0

    return-object v0
.end method

.method public static bridge synthetic e()Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;
    .locals 1

    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SHOW_TEXT_SUGGESTIONS:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    return-object v0
.end method

.method public static bridge synthetic f(Lb/o;)Landroid/window/OnBackInvokedDispatcher;
    .locals 0

    invoke-virtual {p0}, Landroid/app/Dialog;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic g(Landroid/os/Bundle;)Ljava/lang/Object;
    .locals 2

    const-string v0, "com.google.android.libraries.identity.googleid.BUNDLE_KEY_PROFILE_PICTURE_URI"

    const-class v1, Landroid/net/Uri;

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic h()V
    .locals 1

    new-instance v0, Landroid/graphics/RuntimeShader;

    return-void
.end method

.method public static bridge synthetic i(Landroid/graphics/RuntimeShader;)V
    .locals 2

    const-string v0, "magnify"

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    return-void
.end method

.method public static bridge synthetic j(Landroid/graphics/RuntimeShader;F)V
    .locals 1

    const-string v0, "strength"

    invoke-virtual {p0, v0, p1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    return-void
.end method

.method public static bridge synthetic k(Landroid/graphics/RuntimeShader;FF)V
    .locals 1

    const-string v0, "clampMax"

    invoke-virtual {p0, v0, p1, p2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    return-void
.end method

.method public static bridge synthetic l(Landroid/os/Vibrator;Landroid/os/VibrationEffect;Landroid/os/VibrationAttributes;)V
    .locals 0

    invoke-virtual {p0, p1, p2}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;Landroid/os/VibrationAttributes;)V

    return-void
.end method

.method public static bridge synthetic m(Landroid/view/inputmethod/InputMethodManager;Landroid/view/View;)V
    .locals 0

    invoke-virtual {p0, p1}, Landroid/view/inputmethod/InputMethodManager;->startStylusHandwriting(Landroid/view/View;)V

    return-void
.end method

.method public static bridge synthetic n(Landroid/graphics/RuntimeShader;)V
    .locals 2

    const-string v0, "dispersion"

    const v1, 0x3d4ccccd    # 0.05f

    invoke-virtual {p0, v0, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    return-void
.end method

.method public static bridge synthetic o(Landroid/graphics/RuntimeShader;F)V
    .locals 1

    const-string v0, "blurR"

    invoke-virtual {p0, v0, p1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    return-void
.end method

.method public static bridge synthetic p(Landroid/graphics/RuntimeShader;FF)V
    .locals 1

    const-string v0, "center"

    invoke-virtual {p0, v0, p1, p2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    return-void
.end method

.method public static bridge synthetic q(Landroid/graphics/RuntimeShader;)V
    .locals 2

    const-string v0, "clampMin"

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0, v1, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    return-void
.end method

.method public static bridge synthetic r(Landroid/graphics/RuntimeShader;F)V
    .locals 1

    const-string v0, "shine"

    invoke-virtual {p0, v0, p1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    return-void
.end method

.method public static bridge synthetic s(Landroid/graphics/RuntimeShader;FF)V
    .locals 1

    const-string v0, "lightDir"

    invoke-virtual {p0, v0, p1, p2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    return-void
.end method

.method public static bridge synthetic t(Landroid/graphics/RuntimeShader;)V
    .locals 2

    const-string v0, "adapt"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    return-void
.end method

.method public static bridge synthetic u(Landroid/graphics/RuntimeShader;F)V
    .locals 1

    const-string v0, "gain"

    invoke-virtual {p0, v0, p1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    return-void
.end method

.method public static bridge synthetic v(Landroid/graphics/RuntimeShader;FF)V
    .locals 1

    const-string v0, "halfSize"

    invoke-virtual {p0, v0, p1, p2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    return-void
.end method

.method public static bridge synthetic w(Landroid/graphics/RuntimeShader;)V
    .locals 2

    const-string v0, "shine"

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    return-void
.end method

.method public static bridge synthetic x(Landroid/graphics/RuntimeShader;F)V
    .locals 1

    const-string v0, "radius"

    invoke-virtual {p0, v0, p1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    return-void
.end method

.method public static bridge synthetic y(Landroid/graphics/RuntimeShader;)V
    .locals 2

    const-string v0, "strength"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    return-void
.end method

.method public static bridge synthetic z(Landroid/graphics/RuntimeShader;F)V
    .locals 1

    const-string v0, "bezel"

    invoke-virtual {p0, v0, p1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    return-void
.end method
