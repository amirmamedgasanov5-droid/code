.class public final Lv1/e;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:Lv1/F;

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:Lv1/g;

.field public O:I


# direct methods
.method public constructor <init>(Lv1/g;LD4/c;)V
    .locals 0

    iput-object p1, p0, Lv1/e;->N:Lv1/g;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lv1/e;->M:Ljava/lang/Object;

    iget p1, p0, Lv1/e;->O:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lv1/e;->O:I

    iget-object p1, p0, Lv1/e;->N:Lv1/g;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lv1/g;->c(Lv1/F;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
