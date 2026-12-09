.class public final LP3/C0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LP3/B0;

.field public final b:Ljava/lang/Integer;

.field public final c:LP3/k5;


# direct methods
.method public synthetic constructor <init>(LP3/A0;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, LP3/A0;->a:Ljava/lang/Object;

    check-cast v0, LP3/B0;

    iput-object v0, p0, LP3/C0;->a:LP3/B0;

    iget-object v0, p1, LP3/A0;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    iput-object v0, p0, LP3/C0;->b:Ljava/lang/Integer;

    iget-object p1, p1, LP3/A0;->c:Ljava/lang/Object;

    check-cast p1, LP3/k5;

    iput-object p1, p0, LP3/C0;->c:LP3/k5;

    return-void
.end method
