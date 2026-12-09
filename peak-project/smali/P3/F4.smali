.class public abstract LP3/F4;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Lr4/e;FFZZ)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    const/4 v3, 0x0

    const/4 v4, 0x1

    const-string v5, "<this>"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x21

    if-ge v5, v6, :cond_0

    return-void

    :cond_0
    const/4 v6, 0x0

    cmpg-float v7, v1, v6

    if-lez v7, :cond_15

    cmpg-float v7, v2, v6

    if-gtz v7, :cond_1

    goto/16 :goto_a

    :cond_1
    iget v7, v0, Lr4/e;->M:F

    cmpl-float v8, v7, v6

    if-lez v8, :cond_3

    sub-float/2addr v7, v1

    cmpg-float v8, v7, v6

    if-gez v8, :cond_2

    move v7, v6

    :cond_2
    iput v7, v0, Lr4/e;->M:F

    :cond_3
    iget-object v7, v0, Lr4/e;->P:Lr4/f;

    iget-object v7, v7, Lr4/f;->X:Lr4/j;

    iget-object v7, v7, Lr4/j;->a:LK4/a;

    invoke-interface {v7}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LO0/P;

    instance-of v8, v7, Le0/a;

    const/4 v9, 0x0

    if-eqz v8, :cond_4

    check-cast v7, Le0/a;

    goto :goto_0

    :cond_4
    move-object v7, v9

    :goto_0
    if-nez v7, :cond_5

    goto/16 :goto_7

    :cond_5
    iget-wide v8, v0, Lr4/e;->K:J

    invoke-static {v8, v9}, LN0/e;->c(J)F

    move-result v10

    const/high16 v11, 0x40000000    # 2.0f

    div-float/2addr v10, v11

    iget-object v11, v0, Lr4/e;->L:LD1/m;

    sget-object v12, LD1/m;->I:LD1/m;

    if-ne v11, v12, :cond_6

    move v11, v4

    goto :goto_1

    :cond_6
    move v11, v3

    :goto_1
    iget-object v12, v7, Le0/a;->b:Le0/b;

    iget-object v13, v7, Le0/a;->a:Le0/b;

    if-eqz v11, :cond_7

    invoke-interface {v13, v8, v9, v0}, Le0/b;->a(JLD1/c;)F

    move-result v14

    goto :goto_2

    :cond_7
    invoke-interface {v12, v8, v9, v0}, Le0/b;->a(JLD1/c;)F

    move-result v14

    :goto_2
    if-eqz v11, :cond_8

    invoke-interface {v12, v8, v9, v0}, Le0/b;->a(JLD1/c;)F

    move-result v12

    goto :goto_3

    :cond_8
    invoke-interface {v13, v8, v9, v0}, Le0/b;->a(JLD1/c;)F

    move-result v12

    :goto_3
    iget-object v13, v7, Le0/a;->d:Le0/b;

    iget-object v7, v7, Le0/a;->c:Le0/b;

    if-eqz v11, :cond_9

    invoke-interface {v7, v8, v9, v0}, Le0/b;->a(JLD1/c;)F

    move-result v15

    goto :goto_4

    :cond_9
    invoke-interface {v13, v8, v9, v0}, Le0/b;->a(JLD1/c;)F

    move-result v15

    :goto_4
    if-eqz v11, :cond_a

    invoke-interface {v13, v8, v9, v0}, Le0/b;->a(JLD1/c;)F

    move-result v7

    goto :goto_5

    :cond_a
    invoke-interface {v7, v8, v9, v0}, Le0/b;->a(JLD1/c;)F

    move-result v7

    :goto_5
    cmpl-float v8, v14, v10

    if-lez v8, :cond_b

    move v14, v10

    :cond_b
    cmpl-float v8, v12, v10

    if-lez v8, :cond_c

    move v12, v10

    :cond_c
    cmpl-float v8, v15, v10

    if-lez v8, :cond_d

    move v15, v10

    :cond_d
    cmpl-float v8, v7, v10

    if-lez v8, :cond_e

    goto :goto_6

    :cond_e
    move v10, v7

    :goto_6
    const/4 v7, 0x4

    new-array v9, v7, [F

    aput v14, v9, v3

    aput v12, v9, v4

    const/4 v3, 0x2

    aput v15, v9, v3

    const/4 v3, 0x3

    aput v10, v9, v3

    :goto_7
    if-eqz v9, :cond_14

    iget-object v3, v0, Lr4/e;->O:Lr/l;

    if-nez p4, :cond_f

    const-string v4, "Refraction"

    const-string v7, "\nuniform shader content;\n\nuniform float2 size;\nuniform float2 offset;\nuniform float4 cornerRadii;\nuniform float refractionHeight;\nuniform float refractionAmount;\nuniform float depthEffect;\n\n\nfloat radiusAt(float2 coord, float4 radii) {\n    if (coord.x >= 0.0) {\n        if (coord.y <= 0.0) return radii.y;\n        else return radii.z;\n    } else {\n        if (coord.y <= 0.0) return radii.x;\n        else return radii.w;\n    }\n}\n\nfloat sdRoundedRect(float2 coord, float2 halfSize, float radius) {\n    float2 cornerCoord = abs(coord) - (halfSize - float2(radius));\n    float outside = length(max(cornerCoord, 0.0)) - radius;\n    float inside = min(max(cornerCoord.x, cornerCoord.y), 0.0);\n    return outside + inside;\n}\n\nfloat2 gradSdRoundedRect(float2 coord, float2 halfSize, float radius) {\n    float2 cornerCoord = abs(coord) - (halfSize - float2(radius));\n    if (cornerCoord.x >= 0.0 || cornerCoord.y >= 0.0) {\n        return sign(coord) * normalize(max(cornerCoord, 0.0));\n    } else {\n        float gradX = step(cornerCoord.y, cornerCoord.x);\n        return sign(coord) * float2(gradX, 1.0 - gradX);\n    }\n}\n\nfloat circleMap(float x) {\n    return 1.0 - sqrt(1.0 - x * x);\n}\n\nhalf4 main(float2 coord) {\n    float2 halfSize = size * 0.5;\n    float2 centeredCoord = (coord + offset) - halfSize;\n    float radius = radiusAt(coord, cornerRadii);\n    \n    float sd = sdRoundedRect(centeredCoord, halfSize, radius);\n    if (-sd >= refractionHeight) {\n        return content.eval(coord);\n    }\n    sd = min(sd, 0.0);\n    \n    float d = circleMap(1.0 - -sd / refractionHeight) * refractionAmount;\n    float gradRadius = min(radius * 1.5, min(halfSize.x, halfSize.y));\n    float2 grad = normalize(gradSdRoundedRect(centeredCoord, halfSize, gradRadius) + depthEffect * normalize(centeredCoord));\n    \n    float2 refractedCoord = coord + d * grad;\n    return content.eval(refractedCoord);\n}"

    invoke-virtual {v3, v4, v7}, Lr/l;->c(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/RuntimeShader;

    move-result-object v3

    goto :goto_8

    :cond_f
    const-string v4, "RefractionWithDispersion"

    const-string v7, "\nuniform shader content;\n\nuniform float2 size;\nuniform float2 offset;\nuniform float4 cornerRadii;\nuniform float refractionHeight;\nuniform float refractionAmount;\nuniform float depthEffect;\nuniform float chromaticAberration;\n\n\nfloat radiusAt(float2 coord, float4 radii) {\n    if (coord.x >= 0.0) {\n        if (coord.y <= 0.0) return radii.y;\n        else return radii.z;\n    } else {\n        if (coord.y <= 0.0) return radii.x;\n        else return radii.w;\n    }\n}\n\nfloat sdRoundedRect(float2 coord, float2 halfSize, float radius) {\n    float2 cornerCoord = abs(coord) - (halfSize - float2(radius));\n    float outside = length(max(cornerCoord, 0.0)) - radius;\n    float inside = min(max(cornerCoord.x, cornerCoord.y), 0.0);\n    return outside + inside;\n}\n\nfloat2 gradSdRoundedRect(float2 coord, float2 halfSize, float radius) {\n    float2 cornerCoord = abs(coord) - (halfSize - float2(radius));\n    if (cornerCoord.x >= 0.0 || cornerCoord.y >= 0.0) {\n        return sign(coord) * normalize(max(cornerCoord, 0.0));\n    } else {\n        float gradX = step(cornerCoord.y, cornerCoord.x);\n        return sign(coord) * float2(gradX, 1.0 - gradX);\n    }\n}\n\nfloat circleMap(float x) {\n    return 1.0 - sqrt(1.0 - x * x);\n}\n\nhalf4 main(float2 coord) {\n    float2 halfSize = size * 0.5;\n    float2 centeredCoord = (coord + offset) - halfSize;\n    float radius = radiusAt(coord, cornerRadii);\n    \n    float sd = sdRoundedRect(centeredCoord, halfSize, radius);\n    if (-sd >= refractionHeight) {\n        return content.eval(coord);\n    }\n    sd = min(sd, 0.0);\n    \n    float d = circleMap(1.0 - -sd / refractionHeight) * refractionAmount;\n    float gradRadius = min(radius * 1.5, min(halfSize.x, halfSize.y));\n    float2 grad = normalize(gradSdRoundedRect(centeredCoord, halfSize, gradRadius) + depthEffect * normalize(centeredCoord));\n    \n    float2 refractedCoord = coord + d * grad;\n    float dispersionIntensity = chromaticAberration * ((centeredCoord.x * centeredCoord.y) / (halfSize.x * halfSize.y));\n    float2 dispersedCoord = d * grad * dispersionIntensity;\n    \n    half4 color = half4(0.0);\n    \n    half4 red = content.eval(refractedCoord + dispersedCoord);\n    color.r += red.r / 3.5;\n    color.a += red.a / 7.0;\n    \n    half4 orange = content.eval(refractedCoord + dispersedCoord * (2.0 / 3.0));\n    color.r += orange.r / 3.5;\n    color.g += orange.g / 7.0;\n    color.a += orange.a / 7.0;\n    \n    half4 yellow = content.eval(refractedCoord + dispersedCoord * (1.0 / 3.0));\n    color.r += yellow.r / 3.5;\n    color.g += yellow.g / 3.5;\n    color.a += yellow.a / 7.0;\n    \n    half4 green = content.eval(refractedCoord);\n    color.g += green.g / 3.5;\n    color.a += green.a / 7.0;\n    \n    half4 cyan = content.eval(refractedCoord - dispersedCoord * (1.0 / 3.0));\n    color.g += cyan.g / 3.5;\n    color.b += cyan.b / 3.0;\n    color.a += cyan.a / 7.0;\n    \n    half4 blue = content.eval(refractedCoord - dispersedCoord * (2.0 / 3.0));\n    color.b += blue.b / 3.0;\n    color.a += blue.a / 7.0;\n    \n    half4 purple = content.eval(refractedCoord - dispersedCoord);\n    color.r += purple.r / 7.0;\n    color.b += purple.b / 3.0;\n    color.a += purple.a / 7.0;\n    \n    return color;\n}"

    invoke-virtual {v3, v4, v7}, Lr/l;->c(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/RuntimeShader;

    move-result-object v3

    :goto_8
    iget-wide v7, v0, Lr4/e;->K:J

    const/16 v4, 0x20

    shr-long/2addr v7, v4

    long-to-int v4, v7

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    iget-wide v7, v0, Lr4/e;->K:J

    const-wide v10, 0xffffffffL

    and-long/2addr v7, v10

    long-to-int v7, v7

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    invoke-static {v3, v4, v7}, Lo0/i;->p(Landroid/graphics/RuntimeShader;FF)V

    iget v4, v0, Lr4/e;->M:F

    neg-float v4, v4

    invoke-static {v3, v4, v4}, Lo0/i;->y(Landroid/graphics/RuntimeShader;FF)V

    invoke-static {v3, v9}, Lo0/i;->q(Landroid/graphics/RuntimeShader;[F)V

    invoke-static {v3, v1}, Lo0/i;->o(Landroid/graphics/RuntimeShader;F)V

    neg-float v1, v2

    invoke-static {v3, v1}, Lo0/i;->x(Landroid/graphics/RuntimeShader;F)V

    if-eqz p3, :cond_10

    const/high16 v6, 0x3f800000    # 1.0f

    :cond_10
    invoke-static {v3, v6}, Lo0/i;->A(Landroid/graphics/RuntimeShader;F)V

    if-eqz p4, :cond_11

    invoke-static {v3}, Lo0/i;->n(Landroid/graphics/RuntimeShader;)V

    :cond_11
    invoke-static {v3}, LL2/i;->a(Landroid/graphics/RuntimeShader;)Landroid/graphics/RenderEffect;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    const/16 v2, 0x1f

    if-ge v5, v2, :cond_12

    goto :goto_9

    :cond_12
    iget-object v2, v0, Lr4/e;->N:Landroid/graphics/RenderEffect;

    if-eqz v2, :cond_13

    invoke-static {v1, v2}, LJ0/b;->e(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object v1

    :cond_13
    iput-object v1, v0, Lr4/e;->N:Landroid/graphics/RenderEffect;

    :goto_9
    return-void

    :cond_14
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Only CornerBasedShape is supported in lens effects."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_15
    :goto_a
    return-void
.end method
