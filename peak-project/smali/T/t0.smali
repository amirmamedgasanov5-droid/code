.class public abstract LT/t0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/B;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, LB2/a;

    const/16 v1, 0x18

    invoke-direct {v0, v1}, LB2/a;-><init>(I)V

    sget-object v1, Lv0/U;->N:Lv0/U;

    new-instance v2, Lv0/B;

    invoke-direct {v2, v1, v0}, Lv0/B;-><init>(Lv0/K0;LK4/a;)V

    sput-object v2, LT/t0;->a:Lv0/B;

    return-void
.end method
