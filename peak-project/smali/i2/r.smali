.class public final Li2/r;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final d:Li4/b;


# instance fields
.field public final a:Li2/h;

.field public b:I

.field public final c:Li2/d;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Li4/b;

    const/16 v1, 0xc

    invoke-direct {v0, v1}, Li4/b;-><init>(I)V

    sput-object v0, Li2/r;->d:Li4/b;

    return-void
.end method

.method public constructor <init>(Li2/h;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Li2/r;->b:I

    new-instance v0, Li2/d;

    invoke-direct {v0}, Li2/d;-><init>()V

    iput-object v0, p0, Li2/r;->c:Li2/d;

    iput-object p1, p0, Li2/r;->a:Li2/h;

    return-void
.end method
