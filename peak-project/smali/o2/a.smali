.class public final Lo2/a;
.super Ljava/lang/RuntimeException;
.source "SourceFile"


# instance fields
.field public final I:Ln2/n;


# direct methods
.method public constructor <init>(Ln2/n;Ljava/lang/String;)V
    .locals 1

    const-string v0, "fragment"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lo2/a;->I:Ln2/n;

    return-void
.end method
