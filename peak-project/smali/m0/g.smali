.class public abstract Lm0/g;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/B;

.field public static final b:Lv0/B;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, LU2/b;

    const/16 v1, 0x18

    invoke-direct {v0, v1}, LU2/b;-><init>(I)V

    sget-object v1, Lv0/U;->N:Lv0/U;

    new-instance v2, Lv0/B;

    invoke-direct {v2, v1, v0}, Lv0/B;-><init>(Lv0/K0;LK4/a;)V

    sput-object v2, Lm0/g;->a:Lv0/B;

    new-instance v0, LU2/b;

    const/16 v2, 0x18

    invoke-direct {v0, v2}, LU2/b;-><init>(I)V

    new-instance v2, Lv0/B;

    invoke-direct {v2, v1, v0}, Lv0/B;-><init>(Lv0/K0;LK4/a;)V

    sput-object v2, Lm0/g;->b:Lv0/B;

    return-void
.end method
