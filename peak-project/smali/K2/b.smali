.class public final LK2/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LS4/i;

.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(LS4/i;Ljava/lang/String;)V
    .locals 1

    const-string v0, "out"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LK2/b;->a:LS4/i;

    iput-object p2, p0, LK2/b;->b:Ljava/lang/String;

    return-void
.end method
