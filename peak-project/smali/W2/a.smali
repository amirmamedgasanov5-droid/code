.class public final LW2/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:[I

.field public final b:[I

.field public final c:[I

.field public final d:[I

.field public final e:[I

.field public final f:[I

.field public final g:[I

.field public final h:[I

.field public final i:Z

.field public final j:Z

.field public final k:Z


# direct methods
.method public constructor <init>([I[I[I[I[I[I[I[IZZZI)V
    .locals 2

    and-int/lit16 v0, p12, 0x80

    if-eqz v0, :cond_0

    const/4 p8, 0x0

    :cond_0
    and-int/lit16 v0, p12, 0x100

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    move p9, v1

    :cond_1
    and-int/lit16 v0, p12, 0x200

    if-eqz v0, :cond_2

    move p10, v1

    :cond_2
    and-int/lit16 p12, p12, 0x400

    if-eqz p12, :cond_3

    move p11, v1

    :cond_3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LW2/a;->a:[I

    iput-object p2, p0, LW2/a;->b:[I

    iput-object p3, p0, LW2/a;->c:[I

    iput-object p4, p0, LW2/a;->d:[I

    iput-object p5, p0, LW2/a;->e:[I

    iput-object p6, p0, LW2/a;->f:[I

    iput-object p7, p0, LW2/a;->g:[I

    iput-object p8, p0, LW2/a;->h:[I

    iput-boolean p9, p0, LW2/a;->i:Z

    iput-boolean p10, p0, LW2/a;->j:Z

    iput-boolean p11, p0, LW2/a;->k:Z

    return-void
.end method
