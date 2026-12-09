.class public final LV1/g;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:I

.field public b:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, LV1/g;->a:I

    iput p2, p0, LV1/g;->b:I

    return-void
.end method


# virtual methods
.method public a(I)I
    .locals 1

    if-ltz p1, :cond_0

    iget v0, p0, LV1/g;->a:I

    if-gt p1, v0, :cond_0

    iget v0, p0, LV1/g;->b:I

    invoke-static {p1, v0, p1}, Lf0/O;->v(III)V

    :cond_0
    return p1
.end method

.method public b(I)I
    .locals 1

    if-ltz p1, :cond_0

    iget v0, p0, LV1/g;->b:I

    if-gt p1, v0, :cond_0

    iget v0, p0, LV1/g;->a:I

    invoke-static {p1, v0, p1}, Lf0/O;->w(III)V

    :cond_0
    return p1
.end method
