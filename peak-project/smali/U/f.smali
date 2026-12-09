.class public abstract LU/f;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:F

.field public static final b:F

.field public static final c:F

.field public static final d:F

.field public static final e:F

.field public static final f:LH0/g;

.field public static final g:I

.field public static final h:F

.field public static final i:F

.field public static final j:F

.field public static final k:F

.field public static final l:F

.field public static final m:J

.field public static final n:Lv1/y;

.field public static final o:J

.field public static final p:J


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x70

    int-to-float v0, v0

    sput v0, LU/f;->a:F

    const/16 v0, 0x118

    int-to-float v0, v0

    sput v0, LU/f;->b:F

    const/16 v0, 0x30

    int-to-float v0, v0

    sput v0, LU/f;->c:F

    const/4 v0, 0x3

    int-to-float v0, v0

    sput v0, LU/f;->d:F

    const/4 v0, 0x4

    int-to-float v0, v0

    sput v0, LU/f;->e:F

    sget-object v0, LH0/c;->S:LH0/g;

    sput-object v0, LU/f;->f:LH0/g;

    const/4 v0, 0x5

    sput v0, LU/f;->g:I

    const/16 v0, 0xc

    int-to-float v0, v0

    sput v0, LU/f;->h:F

    const/16 v0, 0x8

    int-to-float v0, v0

    sput v0, LU/f;->i:F

    const/16 v1, 0x18

    int-to-float v1, v1

    sput v1, LU/f;->j:F

    const/4 v1, 0x1

    int-to-float v1, v1

    sput v1, LU/f;->k:F

    sput v0, LU/f;->l:F

    const/16 v0, 0xe

    invoke-static {v0}, LO3/D;->b(I)J

    move-result-wide v0

    sput-wide v0, LU/f;->m:J

    sget-object v0, Lv1/y;->N:Lv1/y;

    sput-object v0, LU/f;->n:Lv1/y;

    const/16 v0, 0x14

    invoke-static {v0}, LO3/D;->b(I)J

    move-result-wide v0

    sput-wide v0, LU/f;->o:J

    const-wide v0, 0x100000000L

    const v2, 0x3dcccccd    # 0.1f

    invoke-static {v0, v1, v2}, LO3/D;->c(JF)J

    move-result-wide v0

    sput-wide v0, LU/f;->p:J

    return-void
.end method
