.class public final synthetic Lq/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LI1/j;


# instance fields
.field public final synthetic I:Lq/j;

.field public final synthetic J:J


# direct methods
.method public synthetic constructor <init>(Lq/j;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq/f;->I:Lq/j;

    iput-wide p2, p0, Lq/f;->J:J

    return-void
.end method


# virtual methods
.method public final b(LI1/i;)Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, Lq/f;->I:Lq/j;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lq/g;

    iget-wide v2, p0, Lq/f;->J:J

    invoke-direct {v1, v2, v3, p1}, Lq/g;-><init>(JLI1/i;)V

    invoke-virtual {v0, v1}, Lq/j;->a(Lq/i;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "waitForSessionUpdateId:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
