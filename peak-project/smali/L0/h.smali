.class public final LL0/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LL0/b;


# static fields
.field public static final I:LL0/h;

.field public static final J:LD1/m;

.field public static final K:LD1/d;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LL0/h;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LL0/h;->I:LL0/h;

    sget-object v0, LD1/m;->I:LD1/m;

    sput-object v0, LL0/h;->J:LD1/m;

    new-instance v0, LD1/d;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v1}, LD1/d;-><init>(FF)V

    sput-object v0, LL0/h;->K:LD1/d;

    return-void
.end method


# virtual methods
.method public final a()J
    .locals 2

    const-wide v0, 0x7fc000007fc00000L    # 2.247117487993712E307

    return-wide v0
.end method

.method public final getLayoutDirection()LD1/m;
    .locals 1

    sget-object v0, LL0/h;->J:LD1/m;

    return-object v0
.end method

.method public final j()LD1/c;
    .locals 1

    sget-object v0, LL0/h;->K:LD1/d;

    return-object v0
.end method
