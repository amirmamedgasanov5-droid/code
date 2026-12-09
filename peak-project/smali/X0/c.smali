.class public final LX0/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LX0/b;


# instance fields
.field public final a:Lv0/g0;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LX0/a;

    invoke-direct {v0, p1}, LX0/a;-><init>(I)V

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, LX0/c;->a:Lv0/g0;

    return-void
.end method
