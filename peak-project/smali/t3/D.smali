.class public final Lt3/D;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:I

.field public final b:Lr3/a;


# direct methods
.method public constructor <init>(Lr3/a;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lu3/s;->f(Ljava/lang/Object;)V

    iput-object p1, p0, Lt3/D;->b:Lr3/a;

    iput p2, p0, Lt3/D;->a:I

    return-void
.end method
