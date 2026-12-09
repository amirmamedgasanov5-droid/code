.class public final enum LS2/o;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum L:LS2/o;

.field public static final enum M:LS2/o;

.field public static final enum N:LS2/o;

.field public static final enum O:LS2/o;

.field public static final synthetic P:[LS2/o;


# instance fields
.field public final I:F

.field public final J:F

.field public final K:F


# direct methods
.method static constructor <clinit>()V
    .locals 19

    new-instance v6, LS2/o;

    const/4 v2, 0x0

    const/high16 v3, 0x40a00000    # 5.0f

    const-string v1, "Ball"

    const/high16 v4, 0x40a00000    # 5.0f

    const/high16 v5, 0x42900000    # 72.0f

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, LS2/o;-><init>(Ljava/lang/String;IFFF)V

    sput-object v6, LS2/o;->L:LS2/o;

    new-instance v0, LS2/o;

    const/4 v9, 0x1

    const/high16 v10, 0x40e00000    # 7.0f

    const-string v8, "Shoe"

    const/high16 v11, 0x40800000    # 4.0f

    const/high16 v12, 0x42ac0000    # 86.0f

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, LS2/o;-><init>(Ljava/lang/String;IFFF)V

    sput-object v0, LS2/o;->M:LS2/o;

    new-instance v1, LS2/o;

    const/4 v15, 0x2

    const/high16 v16, 0x40c00000    # 6.0f

    const-string v14, "Kettlebell"

    const/high16 v17, 0x40a00000    # 5.0f

    const/high16 v18, 0x42ec0000    # 118.0f

    move-object v13, v1

    invoke-direct/range {v13 .. v18}, LS2/o;-><init>(Ljava/lang/String;IFFF)V

    sput-object v1, LS2/o;->N:LS2/o;

    new-instance v2, LS2/o;

    const/4 v9, 0x3

    const/high16 v10, 0x41000000    # 8.0f

    const-string v8, "Dumbbell"

    const/high16 v11, 0x40200000    # 2.5f

    const/high16 v12, 0x42980000    # 76.0f

    move-object v7, v2

    invoke-direct/range {v7 .. v12}, LS2/o;-><init>(Ljava/lang/String;IFFF)V

    sput-object v2, LS2/o;->O:LS2/o;

    filled-new-array {v6, v0, v1, v2}, [LS2/o;

    move-result-object v0

    sput-object v0, LS2/o;->P:[LS2/o;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IFFF)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, LS2/o;->I:F

    iput p4, p0, LS2/o;->J:F

    iput p5, p0, LS2/o;->K:F

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)LS2/o;
    .locals 1

    const-class v0, LS2/o;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LS2/o;

    return-object p0
.end method

.method public static values()[LS2/o;
    .locals 1

    sget-object v0, LS2/o;->P:[LS2/o;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LS2/o;

    return-object v0
.end method
