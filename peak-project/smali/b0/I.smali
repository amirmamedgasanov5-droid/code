.class public final Lb0/I;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/T0;


# instance fields
.field public final I:Lv0/g0;

.field public J:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(I)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    div-int/lit8 v0, p1, 0x1e

    mul-int/lit8 v0, v0, 0x1e

    add-int/lit8 v1, v0, -0x64

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/lit16 v0, v0, 0x82

    invoke-static {v1, v0}, LO3/y3;->j(II)LP4/e;

    move-result-object v0

    sget-object v1, Lv0/U;->N:Lv0/U;

    new-instance v2, Lv0/g0;

    invoke-direct {v2, v0, v1}, Lv0/g0;-><init>(Ljava/lang/Object;Lv0/K0;)V

    iput-object v2, p0, Lb0/I;->I:Lv0/g0;

    iput p1, p0, Lb0/I;->J:I

    return-void
.end method


# virtual methods
.method public final getValue()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lb0/I;->I:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LP4/e;

    return-object v0
.end method
