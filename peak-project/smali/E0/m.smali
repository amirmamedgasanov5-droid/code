.class public abstract LE0/m;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/U0;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LB2/a;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, LB2/a;-><init>(I)V

    new-instance v1, Lv0/U0;

    invoke-direct {v1, v0}, Lv0/o0;-><init>(LK4/a;)V

    sput-object v1, LE0/m;->a:Lv0/U0;

    return-void
.end method
