.class public final Lr1/H;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LD/c;

.field public static final b:LD/c;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LD/c;

    const/16 v1, 0x17

    invoke-direct {v0, v1}, LD/c;-><init>(I)V

    sput-object v0, Lr1/H;->a:LD/c;

    new-instance v0, LD/c;

    const/16 v1, 0x18

    invoke-direct {v0, v1}, LD/c;-><init>(I)V

    sput-object v0, Lr1/H;->b:LD/c;

    return-void
.end method
