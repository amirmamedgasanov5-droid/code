.class public final LM3/I;
.super LM3/J;
.source "SourceFile"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public final J:[B


# direct methods
.method public constructor <init>([B)V
    .locals 0

    invoke-direct {p0}, LM3/J;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, LM3/I;->J:[B

    return-void
.end method
