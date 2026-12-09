.class public abstract Lf0/l;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/U0;

.field public static b:Ljava/lang/Boolean;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LU2/b;

    const/16 v1, 0x17

    invoke-direct {v0, v1}, LU2/b;-><init>(I)V

    new-instance v1, Lv0/U0;

    invoke-direct {v1, v0}, Lv0/o0;-><init>(LK4/a;)V

    sput-object v1, Lf0/l;->a:Lv0/U0;

    return-void
.end method
