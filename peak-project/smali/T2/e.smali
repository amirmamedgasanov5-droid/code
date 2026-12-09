.class public final synthetic LT2/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:Z

.field public final synthetic J:Ljava/lang/String;

.field public final synthetic K:LT2/L;

.field public final synthetic L:Lv0/Y;

.field public final synthetic M:Lv0/c0;


# direct methods
.method public synthetic constructor <init>(ZLjava/lang/String;LT2/L;Lv0/Y;Lv0/c0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, LT2/e;->I:Z

    iput-object p2, p0, LT2/e;->J:Ljava/lang/String;

    iput-object p3, p0, LT2/e;->K:LT2/L;

    iput-object p4, p0, LT2/e;->L:Lv0/Y;

    iput-object p5, p0, LT2/e;->M:Lv0/c0;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    iget-boolean v0, p0, LT2/e;->I:Z

    if-nez v0, :cond_0

    iget-object v0, p0, LT2/e;->L:Lv0/Y;

    iget-object v1, p0, LT2/e;->J:Ljava/lang/String;

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, LT2/e;->K:LT2/L;

    invoke-virtual {v0, v1}, LT2/L;->a(Ljava/lang/String;)F

    move-result v0

    const/high16 v1, 0x40a00000    # 5.0f

    add-float/2addr v0, v1

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {v0, v1}, LO3/y3;->a(FF)F

    move-result v0

    iget-object v1, p0, LT2/e;->M:Lv0/c0;

    invoke-virtual {v1, v0}, Lv0/c0;->i(F)V

    :cond_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method
