.class public abstract Lr0/v;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LR/D0;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LR/D0;

    sget-object v1, LR/y;->b:LD/c;

    const/4 v2, 0x2

    const/16 v3, 0xf

    invoke-direct {v0, v3, v1, v2}, LR/D0;-><init>(ILR/x;I)V

    sput-object v0, Lr0/v;->a:LR/D0;

    return-void
.end method
