.class public final Lo0/r;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/l;
.implements Lg1/q;
.implements Lg1/m;


# instance fields
.field public W:Lo0/e;

.field public X:Lf0/T;

.field public Y:Lq0/Z;

.field public final Z:Lv0/g0;


# direct methods
.method public constructor <init>(Lo0/e;Lf0/T;Lq0/Z;)V
    .locals 0

    invoke-direct {p0}, LH0/p;-><init>()V

    iput-object p1, p0, Lo0/r;->W:Lo0/e;

    iput-object p2, p0, Lo0/r;->X:Lf0/T;

    iput-object p3, p0, Lo0/r;->Y:Lq0/Z;

    const/4 p1, 0x0

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, Lo0/r;->Z:Lv0/g0;

    return-void
.end method


# virtual methods
.method public final C0(Lg1/j0;)V
    .locals 1

    iget-object v0, p0, Lo0/r;->Z:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final c1()V
    .locals 2

    iget-object v0, p0, Lo0/r;->W:Lo0/e;

    iget-object v1, v0, Lo0/e;->a:Lo0/r;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "Expected textInputModifierNode to be null"

    invoke-static {v1}, LX/a;->c(Ljava/lang/String;)V

    :goto_0
    iput-object p0, v0, Lo0/e;->a:Lo0/r;

    return-void
.end method

.method public final d1()V
    .locals 1

    iget-object v0, p0, Lo0/r;->W:Lo0/e;

    invoke-virtual {v0, p0}, Lo0/e;->k(Lo0/r;)V

    return-void
.end method
