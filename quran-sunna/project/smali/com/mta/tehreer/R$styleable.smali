.class public final Lcom/mta/tehreer/R$styleable;
.super Ljava/lang/Object;
.source "R.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "styleable"
.end annotation


# static fields
.field public static final TLabel:[I

.field public static final TLabel_extraLineSpacing:I = 0x0

.field public static final TLabel_gravity:I = 0x1

.field public static final TLabel_lineHeightMultiplier:I = 0x2

.field public static final TLabel_maxLines:I = 0x3

.field public static final TLabel_shadowColor:I = 0x4

.field public static final TLabel_shadowDx:I = 0x5

.field public static final TLabel_shadowDy:I = 0x6

.field public static final TLabel_shadowRadius:I = 0x7

.field public static final TLabel_text:I = 0x8

.field public static final TLabel_textColor:I = 0x9

.field public static final TLabel_textSize:I = 0xa

.field public static final TLabel_truncationMode:I = 0xb

.field public static final TLabel_truncationPlace:I = 0xc

.field public static final TLabel_typeface:I = 0xd


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0xe

    new-array v0, v0, [I

    .line 43
    fill-array-data v0, :array_0

    sput-object v0, Lcom/mta/tehreer/R$styleable;->TLabel:[I

    return-void

    :array_0
    .array-data 4
        0x7f0400cb
        0x7f0400ef
        0x7f04012f
        0x7f040143
        0x7f04017f
        0x7f040180
        0x7f040181
        0x7f040182
        0x7f0401c3
        0x7f0401da
        0x7f0401df
        0x7f040214
        0x7f040215
        0x7f040217
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
