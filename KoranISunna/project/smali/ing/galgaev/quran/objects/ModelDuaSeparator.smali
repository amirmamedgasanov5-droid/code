.class public Ling/galgaev/quran/objects/ModelDuaSeparator;
.super Ljava/lang/Object;
.source "ModelDuaSeparator.java"

# interfaces
.implements Ling/galgaev/quran/intrface/ItemDua;


# static fields
.field public static final TYPE_FUTURE:I = 0x7f1001ac

.field public static final TYPE_OVERDUE:I = 0x7f1001ae

.field public static final TYPE_TODAY:I = 0x7f1001af

.field public static final TYPE_TOMORROW:I = 0x7f1001b0


# instance fields
.field private type:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput p1, p0, Ling/galgaev/quran/objects/ModelDuaSeparator;->type:I

    return-void
.end method


# virtual methods
.method public getType()I
    .locals 1

    .line 24
    iget v0, p0, Ling/galgaev/quran/objects/ModelDuaSeparator;->type:I

    return v0
.end method

.method public isDua()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setType(I)V
    .locals 0

    .line 28
    iput p1, p0, Ling/galgaev/quran/objects/ModelDuaSeparator;->type:I

    return-void
.end method
