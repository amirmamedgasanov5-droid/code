.class public abstract synthetic Lv0/L0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LB/d;

.field public static final b:LB/d;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, LB/d;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, LB/d;-><init>(IB)V

    sput-object v0, Lv0/L0;->a:LB/d;

    new-instance v0, LB/d;

    invoke-direct {v0, v1, v2}, LB/d;-><init>(IB)V

    sput-object v0, Lv0/L0;->b:LB/d;

    return-void
.end method
