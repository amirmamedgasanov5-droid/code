.class public final synthetic La0/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:I


# direct methods
.method public synthetic constructor <init>(II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, La0/t;->I:I

    iput p2, p0, La0/t;->J:I

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    new-instance v0, La0/s;

    iget v1, p0, La0/t;->I:I

    iget v2, p0, La0/t;->J:I

    invoke-direct {v0, v1, v2}, La0/s;-><init>(II)V

    return-object v0
.end method
