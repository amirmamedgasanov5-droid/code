.class public abstract LN2/i;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/c0;

.field public static final b:Lv0/c0;

.field public static final c:Lv0/c0;

.field public static d:F

.field public static e:F

.field public static f:F


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lv0/c0;

    const/high16 v1, -0x41000000    # -0.5f

    invoke-direct {v0, v1}, Lv0/c0;-><init>(F)V

    sput-object v0, LN2/i;->a:Lv0/c0;

    new-instance v0, Lv0/c0;

    const v2, -0x40cccccd    # -0.7f

    invoke-direct {v0, v2}, Lv0/c0;-><init>(F)V

    sput-object v0, LN2/i;->b:Lv0/c0;

    new-instance v0, Lv0/c0;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v3}, Lv0/c0;-><init>(F)V

    sput-object v0, LN2/i;->c:Lv0/c0;

    sput v1, LN2/i;->d:F

    sput v2, LN2/i;->e:F

    sput v3, LN2/i;->f:F

    return-void
.end method
