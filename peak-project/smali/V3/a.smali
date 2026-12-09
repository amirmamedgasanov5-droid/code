.class public final LV3/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/y5;


# static fields
.field public static final b:LV3/a;

.field public static final c:LV3/a;

.field public static final d:LV3/a;

.field public static final e:LV3/a;

.field public static final f:LV3/a;

.field public static final g:LV3/a;

.field public static final h:LV3/a;

.field public static final i:LV3/a;

.field public static final j:LV3/a;

.field public static final k:LV3/a;


# instance fields
.field public final synthetic a:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, LV3/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LV3/a;-><init>(I)V

    sput-object v0, LV3/a;->b:LV3/a;

    new-instance v0, LV3/a;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, LV3/a;-><init>(I)V

    sput-object v0, LV3/a;->c:LV3/a;

    new-instance v0, LV3/a;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, LV3/a;-><init>(I)V

    sput-object v0, LV3/a;->d:LV3/a;

    new-instance v0, LV3/a;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, LV3/a;-><init>(I)V

    sput-object v0, LV3/a;->e:LV3/a;

    new-instance v0, LV3/a;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, LV3/a;-><init>(I)V

    sput-object v0, LV3/a;->f:LV3/a;

    new-instance v0, LV3/a;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, LV3/a;-><init>(I)V

    sput-object v0, LV3/a;->g:LV3/a;

    new-instance v0, LV3/a;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, LV3/a;-><init>(I)V

    sput-object v0, LV3/a;->h:LV3/a;

    new-instance v0, LV3/a;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, LV3/a;-><init>(I)V

    sput-object v0, LV3/a;->i:LV3/a;

    new-instance v0, LV3/a;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, LV3/a;-><init>(I)V

    sput-object v0, LV3/a;->j:LV3/a;

    new-instance v0, LV3/a;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, LV3/a;-><init>(I)V

    sput-object v0, LV3/a;->k:LV3/a;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, LV3/a;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(I)Z
    .locals 2

    iget v0, p0, LV3/a;->a:I

    packed-switch v0, :pswitch_data_0

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    if-eq p1, v0, :cond_0

    const/4 v0, 0x0

    :cond_0
    return v0

    :pswitch_0
    const/4 v0, 0x1

    if-eqz p1, :cond_1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x0

    :cond_1
    return v0

    :pswitch_1
    const/4 v0, 0x1

    if-eqz p1, :cond_2

    if-eq p1, v0, :cond_2

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2

    const/4 v0, 0x0

    :cond_2
    return v0

    :pswitch_2
    if-eqz p1, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 p1, 0x0

    goto :goto_0

    :cond_3
    const/4 p1, 0x1

    :goto_0
    return p1

    :pswitch_3
    const/4 v0, 0x1

    if-eqz p1, :cond_4

    if-eq p1, v0, :cond_4

    const/4 v0, 0x0

    :cond_4
    return v0

    :pswitch_4
    const/4 v0, 0x1

    if-eqz p1, :cond_5

    if-eq p1, v0, :cond_5

    const/4 v1, 0x2

    if-eq p1, v1, :cond_5

    const/4 v1, 0x3

    if-eq p1, v1, :cond_5

    const/4 v1, 0x4

    if-eq p1, v1, :cond_5

    const/4 v0, 0x0

    :cond_5
    return v0

    :pswitch_5
    const/4 v0, 0x1

    if-eqz p1, :cond_6

    if-eq p1, v0, :cond_6

    const/4 v1, 0x2

    if-eq p1, v1, :cond_6

    const/4 v1, 0x3

    if-eq p1, v1, :cond_6

    const/4 v1, 0x4

    if-eq p1, v1, :cond_6

    const/4 v0, 0x0

    :cond_6
    return v0

    :pswitch_6
    const/4 v0, 0x1

    if-eqz p1, :cond_7

    if-eq p1, v0, :cond_7

    const/4 v1, 0x2

    if-eq p1, v1, :cond_7

    const/4 v0, 0x0

    :cond_7
    return v0

    :pswitch_7
    const/4 v0, 0x1

    if-eqz p1, :cond_8

    if-eq p1, v0, :cond_8

    const/4 v0, 0x0

    :cond_8
    return v0

    :pswitch_8
    const/4 v0, 0x1

    if-eqz p1, :cond_9

    if-eq p1, v0, :cond_9

    const/4 v1, 0x2

    if-eq p1, v1, :cond_9

    const/4 v0, 0x0

    :cond_9
    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
