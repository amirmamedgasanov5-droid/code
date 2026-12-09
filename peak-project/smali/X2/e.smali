.class public final synthetic LX2/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:Landroid/content/Context;

.field public final synthetic J:LX2/G;

.field public final synthetic K:Ljava/lang/Integer;

.field public final synthetic L:Lv0/Y;

.field public final synthetic M:Lv0/Y;

.field public final synthetic N:Lv0/Y;

.field public final synthetic O:Lv0/Y;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;LX2/G;Ljava/lang/Integer;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX2/e;->I:Landroid/content/Context;

    iput-object p2, p0, LX2/e;->J:LX2/G;

    iput-object p3, p0, LX2/e;->K:Ljava/lang/Integer;

    iput-object p4, p0, LX2/e;->L:Lv0/Y;

    iput-object p5, p0, LX2/e;->M:Lv0/Y;

    iput-object p6, p0, LX2/e;->N:Lv0/Y;

    iput-object p7, p0, LX2/e;->O:Lv0/Y;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, LX2/e;->J:LX2/G;

    iget-object v0, v0, LX2/G;->a:Ljava/lang/String;

    iget-object v1, p0, LX2/e;->K:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, LX2/e;->L:Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    iget-object v3, p0, LX2/e;->I:Landroid/content/Context;

    invoke-static {v3, v0, v1, v2}, LX2/r;->j(Landroid/content/Context;Ljava/lang/String;II)V

    iget-object v0, p0, LX2/e;->M:Lv0/Y;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, LX2/e;->N:Lv0/Y;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, LX2/e;->O:Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method
