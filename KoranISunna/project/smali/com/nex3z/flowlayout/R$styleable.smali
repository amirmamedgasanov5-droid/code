.class public final Lcom/nex3z/flowlayout/R$styleable;
.super Ljava/lang/Object;
.source "R.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nex3z/flowlayout/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "styleable"
.end annotation


# static fields
.field public static final FlowLayout:[I

.field public static final FlowLayout_android_gravity:I = 0x0

.field public static final FlowLayout_flChildSpacing:I = 0x1

.field public static final FlowLayout_flChildSpacingForLastRow:I = 0x2

.field public static final FlowLayout_flFlow:I = 0x3

.field public static final FlowLayout_flMaxRows:I = 0x4

.field public static final FlowLayout_flMinChildSpacing:I = 0x5

.field public static final FlowLayout_flRowSpacing:I = 0x6

.field public static final FlowLayout_flRowVerticalGravity:I = 0x7

.field public static final FlowLayout_flRtl:I = 0x8

.field public static final FlowLayout_horizontalSpacing:I = 0x9

.field public static final FlowLayout_itemSpacing:I = 0xa

.field public static final FlowLayout_lineSpacing:I = 0xb

.field public static final FlowLayout_orientation:I = 0xc

.field public static final FlowLayout_rtl:I = 0xd

.field public static final FlowLayout_verticalSpacing:I = 0xe


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0xf

    new-array v0, v0, [I

    .line 36
    fill-array-data v0, :array_0

    sput-object v0, Lcom/nex3z/flowlayout/R$styleable;->FlowLayout:[I

    return-void

    :array_0
    .array-data 4
        0x10100af
        0x7f0400d8
        0x7f0400d9
        0x7f0400da
        0x7f0400db
        0x7f0400dc
        0x7f0400dd
        0x7f0400de
        0x7f0400df
        0x7f0400fd
        0x7f040116
        0x7f040130
        0x7f04014e
        0x7f040171
        0x7f040219
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
