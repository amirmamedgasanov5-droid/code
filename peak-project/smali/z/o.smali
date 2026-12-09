.class public abstract Lz/o;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lx/w;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lx/w;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, Lz/d;

    invoke-direct {v2, v1}, Lz/d;-><init>(Ljava/lang/Object;)V

    iput-object v2, v0, Lx/w;->I:Ljava/lang/Object;

    sput-object v0, Lz/o;->a:Lx/w;

    return-void
.end method
