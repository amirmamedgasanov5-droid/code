.class public final synthetic LT/C0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, LT/C0;->I:I

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    new-instance v0, LT/H0;

    iget v1, p0, LT/C0;->I:I

    invoke-direct {v0, v1}, LT/H0;-><init>(I)V

    return-object v0
.end method
