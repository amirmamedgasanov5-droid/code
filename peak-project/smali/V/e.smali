.class public abstract LV/e;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/B;

.field public static final b:LV/d;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LR/F0;

    const/16 v1, 0x17

    invoke-direct {v0, v1}, LR/F0;-><init>(I)V

    new-instance v1, Lv0/B;

    invoke-direct {v1, v0}, Lv0/B;-><init>(LK4/c;)V

    sput-object v1, LV/e;->a:Lv0/B;

    new-instance v0, LV/d;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LV/e;->b:LV/d;

    return-void
.end method
