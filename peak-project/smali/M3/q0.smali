.class public final LM3/q0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final b:LM3/q0;


# instance fields
.field public final a:LM3/g;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LM3/q0;

    invoke-direct {v0}, LM3/q0;-><init>()V

    sput-object v0, LM3/q0;->b:LM3/q0;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LM3/s0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, LM3/g;

    invoke-direct {v1, v0}, LM3/g;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, LM3/q0;->a:LM3/g;

    return-void
.end method
