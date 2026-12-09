.class public final LB1/b;
.super Landroid/text/style/CharacterStyle;
.source "SourceFile"

# interfaces
.implements Landroid/text/style/UpdateAppearance;


# instance fields
.field public final a:LO0/N;

.field public final b:F

.field public final c:Lv0/g0;

.field public final d:Lv0/E;


# direct methods
.method public constructor <init>(LO0/N;F)V
    .locals 2

    invoke-direct {p0}, Landroid/text/style/CharacterStyle;-><init>()V

    iput-object p1, p0, LB1/b;->a:LO0/N;

    iput p2, p0, LB1/b;->b:F

    new-instance p1, LN0/e;

    const-wide v0, 0x7fc000007fc00000L    # 2.247117487993712E307

    invoke-direct {p1, v0, v1}, LN0/e;-><init>(J)V

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, LB1/b;->c:Lv0/g0;

    new-instance p1, LA2/e;

    const/4 p2, 0x1

    invoke-direct {p1, p2, p0}, LA2/e;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lv0/b;->m(LK4/a;)Lv0/E;

    move-result-object p1

    iput-object p1, p0, LB1/b;->d:Lv0/E;

    return-void
.end method


# virtual methods
.method public final updateDrawState(Landroid/text/TextPaint;)V
    .locals 1

    iget v0, p0, LB1/b;->b:F

    invoke-static {p1, v0}, Lz1/j;->b(Landroid/text/TextPaint;F)V

    iget-object v0, p0, LB1/b;->d:Lv0/E;

    invoke-virtual {v0}, Lv0/E;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Shader;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method
