.class public final Lv0/D0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Iterable;
.implements LL4/a;


# instance fields
.field public final I:Lv0/C0;

.field public final J:I

.field public final K:I


# direct methods
.method public constructor <init>(Lv0/C0;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv0/D0;->I:Lv0/C0;

    iput p2, p0, Lv0/D0;->J:I

    iput p3, p0, Lv0/D0;->K:I

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .locals 5

    iget-object v0, p0, Lv0/D0;->I:Lv0/C0;

    iget v1, v0, Lv0/C0;->P:I

    iget v2, p0, Lv0/D0;->K:I

    if-eq v1, v2, :cond_0

    invoke-static {}, Lv0/E0;->f()V

    :cond_0
    iget v1, p0, Lv0/D0;->J:I

    invoke-virtual {v0, v1}, Lv0/C0;->i(I)Lv0/M;

    new-instance v2, Lv0/L;

    add-int/lit8 v3, v1, 0x1

    iget-object v4, v0, Lv0/C0;->I:[I

    invoke-static {v4, v1}, Lv0/E0;->a([II)I

    move-result v4

    add-int/2addr v4, v1

    invoke-direct {v2, v0, v3, v4}, Lv0/L;-><init>(Lv0/C0;II)V

    return-object v2
.end method
