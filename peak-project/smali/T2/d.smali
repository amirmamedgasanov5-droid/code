.class public final synthetic LT2/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:LK4/f;

.field public final synthetic J:LT2/b;

.field public final synthetic K:F

.field public final synthetic L:Lv0/Y;

.field public final synthetic M:Lv0/c0;


# direct methods
.method public synthetic constructor <init>(LK4/f;LT2/b;FLv0/Y;Lv0/c0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LT2/d;->I:LK4/f;

    iput-object p2, p0, LT2/d;->J:LT2/b;

    iput p3, p0, LT2/d;->K:F

    iput-object p4, p0, LT2/d;->L:Lv0/Y;

    iput-object p5, p0, LT2/d;->M:Lv0/c0;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, LT2/d;->L:Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, LT2/d;->J:LT2/b;

    if-eqz v1, :cond_0

    iget v1, v1, LT2/b;->c:F

    goto :goto_0

    :cond_0
    iget v1, p0, LT2/d;->K:F

    :goto_0
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget-object v2, p0, LT2/d;->M:Lv0/c0;

    invoke-virtual {v2}, Lv0/c0;->h()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    iget-object v3, p0, LT2/d;->I:LK4/f;

    invoke-interface {v3, v0, v1, v2}, LK4/f;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method
