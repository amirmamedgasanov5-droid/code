.class public final LI/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LI/a;

.field public final b:LI/a;

.field public final c:I


# direct methods
.method public constructor <init>(LI/a;LI/a;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LI/b;->a:LI/a;

    iput-object p2, p0, LI/b;->b:LI/a;

    iput p3, p0, LI/b;->c:I

    return-void
.end method
