.class public final LQ/B;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LQ/P;

.field public final b:LQ/Q;

.field public final c:Lv0/c0;

.field public d:LQ/Z;


# direct methods
.method public constructor <init>(LQ/P;LQ/Q;FLQ/Z;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LQ/B;->a:LQ/P;

    iput-object p2, p0, LQ/B;->b:LQ/Q;

    new-instance p1, Lv0/c0;

    invoke-direct {p1, p3}, Lv0/c0;-><init>(F)V

    iput-object p1, p0, LQ/B;->c:Lv0/c0;

    iput-object p4, p0, LQ/B;->d:LQ/Z;

    return-void
.end method
