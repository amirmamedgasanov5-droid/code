.class public final LP3/d7;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LP3/t5;

.field public final b:LP3/p5;

.field public final c:LP3/f7;


# direct methods
.method public synthetic constructor <init>(LP3/A0;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, LP3/A0;->a:Ljava/lang/Object;

    check-cast v0, LP3/t5;

    iput-object v0, p0, LP3/d7;->a:LP3/t5;

    iget-object v0, p1, LP3/A0;->b:Ljava/lang/Object;

    check-cast v0, LP3/p5;

    iput-object v0, p0, LP3/d7;->b:LP3/p5;

    iget-object p1, p1, LP3/A0;->c:Ljava/lang/Object;

    check-cast p1, LP3/f7;

    iput-object p1, p0, LP3/d7;->c:LP3/f7;

    return-void
.end method
