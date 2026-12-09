.class public abstract LP3/V4;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Lv0/F0;Lv0/c;I)V
    .locals 2

    :goto_0
    iget v0, p0, Lv0/F0;->v:I

    if-le p2, v0, :cond_0

    iget v1, p0, Lv0/F0;->u:I

    if-lt p2, v1, :cond_1

    :cond_0
    if-nez v0, :cond_2

    if-nez p2, :cond_2

    :cond_1
    return-void

    :cond_2
    invoke-virtual {p0}, Lv0/F0;->L()V

    iget v0, p0, Lv0/F0;->v:I

    invoke-virtual {p0, v0}, Lv0/F0;->x(I)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Lv0/c;->g()V

    :cond_3
    invoke-virtual {p0}, Lv0/F0;->j()V

    goto :goto_0
.end method
