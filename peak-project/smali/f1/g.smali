.class public final Lf1/g;
.super LO3/B4;
.source "SourceFile"


# instance fields
.field public final a:Lf1/f;

.field public final b:Lv0/g0;


# direct methods
.method public constructor <init>(Lf1/f;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf1/g;->a:Lf1/f;

    const/4 p1, 0x0

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, Lf1/g;->b:Lv0/g0;

    return-void
.end method


# virtual methods
.method public final a(Lf1/f;)Z
    .locals 1

    iget-object v0, p0, Lf1/g;->a:Lf1/f;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final b(Lf1/f;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lf1/g;->a:Lf1/f;

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "Check failed."

    invoke-static {p1}, Ld1/a;->b(Ljava/lang/String;)V

    :goto_0
    iget-object p1, p0, Lf1/g;->b:Lv0/g0;

    invoke-virtual {p1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_1

    const/4 p1, 0x0

    :cond_1
    return-object p1
.end method
