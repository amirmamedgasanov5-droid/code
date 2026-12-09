.class public final synthetic LX2/f0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:LR/c;

.field public final synthetic J:F

.field public final synthetic K:F

.field public final synthetic L:F

.field public final synthetic M:Ljava/lang/Float;

.field public final synthetic N:LL2/j;

.field public final synthetic O:LK4/c;

.field public final synthetic P:Lv0/Y;

.field public final synthetic Q:Lv0/Y;

.field public final synthetic R:Lv0/Y;

.field public final synthetic S:Lv0/Y;


# direct methods
.method public synthetic constructor <init>(LR/c;FFFLjava/lang/Float;LL2/j;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX2/f0;->I:LR/c;

    iput p2, p0, LX2/f0;->J:F

    iput p3, p0, LX2/f0;->K:F

    iput p4, p0, LX2/f0;->L:F

    iput-object p5, p0, LX2/f0;->M:Ljava/lang/Float;

    iput-object p6, p0, LX2/f0;->N:LL2/j;

    iput-object p7, p0, LX2/f0;->O:LK4/c;

    iput-object p8, p0, LX2/f0;->P:Lv0/Y;

    iput-object p9, p0, LX2/f0;->Q:Lv0/Y;

    iput-object p10, p0, LX2/f0;->R:Lv0/Y;

    iput-object p11, p0, LX2/f0;->S:Lv0/Y;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    check-cast p1, LR/c;

    const-string v0, "$this$animateTo"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v10, p0, LX2/f0;->R:Lv0/Y;

    iget-object v11, p0, LX2/f0;->S:Lv0/Y;

    iget-object v1, p0, LX2/f0;->I:LR/c;

    iget v2, p0, LX2/f0;->J:F

    iget v3, p0, LX2/f0;->K:F

    iget v4, p0, LX2/f0;->L:F

    iget-object v5, p0, LX2/f0;->M:Ljava/lang/Float;

    iget-object v6, p0, LX2/f0;->N:LL2/j;

    iget-object v7, p0, LX2/f0;->O:LK4/c;

    iget-object v8, p0, LX2/f0;->P:Lv0/Y;

    iget-object v9, p0, LX2/f0;->Q:Lv0/Y;

    invoke-static/range {v1 .. v11}, LX2/s0;->c(LR/c;FFFLjava/lang/Float;LL2/j;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/T0;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
