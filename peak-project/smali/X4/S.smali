.class public final LX4/S;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LX4/f;


# instance fields
.field public final I:Ljava/lang/Throwable;


# direct methods
.method public constructor <init>(Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX4/S;->I:Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;LB4/d;)Ljava/lang/Object;
    .locals 0

    iget-object p1, p0, LX4/S;->I:Ljava/lang/Throwable;

    throw p1
.end method
