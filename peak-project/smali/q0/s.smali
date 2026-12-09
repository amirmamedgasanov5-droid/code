.class public abstract Lq0/s;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/U0;

.field public static final b:LM2/d;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LU2/b;

    const/16 v1, 0x19

    invoke-direct {v0, v1}, LU2/b;-><init>(I)V

    new-instance v1, Lv0/U0;

    invoke-direct {v1, v0}, Lv0/o0;-><init>(LK4/a;)V

    sput-object v1, Lq0/s;->a:Lv0/U0;

    new-instance v0, LM2/d;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, LM2/d;-><init>(I)V

    sput-object v0, Lq0/s;->b:LM2/d;

    return-void
.end method
