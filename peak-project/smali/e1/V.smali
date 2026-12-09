.class public abstract Le1/V;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/B;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    sget-object v0, Le1/e;->K:Le1/e;

    sget-object v1, Lv0/U;->N:Lv0/U;

    new-instance v2, Lv0/B;

    invoke-direct {v2, v1, v0}, Lv0/B;-><init>(Lv0/K0;LK4/a;)V

    sput-object v2, Le1/V;->a:Lv0/B;

    return-void
.end method
