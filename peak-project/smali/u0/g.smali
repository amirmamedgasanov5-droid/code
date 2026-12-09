.class public abstract Lu0/g;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Le0/f;

.field public static final b:Le0/f;

.field public static final c:Le0/f;

.field public static final d:Le0/f;

.field public static final e:Le0/f;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide/high16 v0, 0x403c000000000000L    # 28.0

    double-to-float v0, v0

    invoke-static {v0}, Le0/g;->b(F)Le0/f;

    move-result-object v0

    sput-object v0, Lu0/g;->a:Le0/f;

    const-wide/high16 v0, 0x4010000000000000L    # 4.0

    double-to-float v0, v0

    invoke-static {v0}, Le0/g;->b(F)Le0/f;

    move-result-object v0

    sput-object v0, Lu0/g;->b:Le0/f;

    const-wide/high16 v0, 0x4030000000000000L    # 16.0

    double-to-float v0, v0

    invoke-static {v0}, Le0/g;->b(F)Le0/f;

    move-result-object v0

    sput-object v0, Lu0/g;->c:Le0/f;

    const-wide/high16 v0, 0x4028000000000000L    # 12.0

    double-to-float v0, v0

    invoke-static {v0}, Le0/g;->b(F)Le0/f;

    move-result-object v0

    sput-object v0, Lu0/g;->d:Le0/f;

    const-wide/high16 v0, 0x4020000000000000L    # 8.0

    double-to-float v0, v0

    invoke-static {v0}, Le0/g;->b(F)Le0/f;

    move-result-object v0

    sput-object v0, Lu0/g;->e:Le0/f;

    return-void
.end method
