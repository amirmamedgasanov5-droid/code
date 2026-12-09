.class public final synthetic LH/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LI1/j;


# instance fields
.field public final synthetic I:LH/k;

.field public final synthetic J:I

.field public final synthetic K:I


# direct methods
.method public synthetic constructor <init>(LH/k;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LH/f;->I:LH/k;

    iput p2, p0, LH/f;->J:I

    iput p3, p0, LH/f;->K:I

    return-void
.end method


# virtual methods
.method public final b(LI1/i;)Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, LH/f;->I:LH/k;

    new-instance v1, LH/a;

    iget v2, p0, LH/f;->J:I

    iget v3, p0, LH/f;->K:I

    invoke-direct {v1, v2, v3, p1}, LH/a;-><init>(IILI1/i;)V

    new-instance v2, LH/e;

    const/4 v3, 0x1

    invoke-direct {v2, v0, v3, v1}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance v1, LG1/a;

    const/4 v3, 0x2

    invoke-direct {v1, v3, p1}, LG1/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v2, v1}, LH/k;->b(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    const-string p1, "DefaultSurfaceProcessor#snapshot"

    return-object p1
.end method
