.class public final Lb0/L;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:I

.field public final b:Ljava/util/ArrayList;

.field public final synthetic c:Lb0/N;


# direct methods
.method public constructor <init>(Lb0/N;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb0/L;->c:Lb0/N;

    iput p2, p0, Lb0/L;->a:I

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lb0/L;->b:Ljava/util/ArrayList;

    return-void
.end method
