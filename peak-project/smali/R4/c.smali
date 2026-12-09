.class public final LR4/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LR4/g;


# static fields
.field public static final a:LR4/c;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LR4/c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LR4/c;->a:LR4/c;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .locals 1

    sget-object v0, Ly4/r;->I:Ly4/r;

    return-object v0
.end method
