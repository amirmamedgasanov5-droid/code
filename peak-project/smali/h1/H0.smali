.class public final Lh1/H0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lg1/t0;


# instance fields
.field public final I:I

.field public final J:Ljava/util/ArrayList;

.field public K:Ljava/lang/Float;

.field public L:Ljava/lang/Float;

.field public M:Lo1/h;

.field public N:Lo1/h;


# direct methods
.method public constructor <init>(ILjava/util/ArrayList;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lh1/H0;->I:I

    iput-object p2, p0, Lh1/H0;->J:Ljava/util/ArrayList;

    const/4 p1, 0x0

    iput-object p1, p0, Lh1/H0;->K:Ljava/lang/Float;

    iput-object p1, p0, Lh1/H0;->L:Ljava/lang/Float;

    iput-object p1, p0, Lh1/H0;->M:Lo1/h;

    iput-object p1, p0, Lh1/H0;->N:Lo1/h;

    return-void
.end method


# virtual methods
.method public final r0()Z
    .locals 1

    iget-object v0, p0, Lh1/H0;->J:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
