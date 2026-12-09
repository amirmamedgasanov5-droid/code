.class public abstract Lv1/p;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lk/t;

.field public static final b:LB/d;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lk/t;

    const/16 v1, 0x18

    invoke-direct {v0, v1}, Lk/t;-><init>(I)V

    sput-object v0, Lv1/p;->a:Lk/t;

    new-instance v0, LB/d;

    const/16 v1, 0x19

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, LB/d;-><init>(IB)V

    sput-object v0, Lv1/p;->b:LB/d;

    return-void
.end method
