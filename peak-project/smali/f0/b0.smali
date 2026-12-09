.class public final enum Lf0/b0;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum L:Lf0/b0;

.field public static final synthetic M:[Lf0/b0;


# instance fields
.field public final I:Ljava/lang/Object;

.field public final J:I

.field public final K:I


# direct methods
.method static constructor <clinit>()V
    .locals 19

    new-instance v6, Lf0/b0;

    sget-object v3, Li0/e;->a:Ljava/lang/Object;

    const-string v1, "Cut"

    const/4 v2, 0x0

    const v4, 0x1040003

    const v5, 0x1010311

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lf0/b0;-><init>(Ljava/lang/String;ILjava/lang/Object;II)V

    new-instance v0, Lf0/b0;

    sget-object v10, Li0/e;->b:Ljava/lang/Object;

    const-string v8, "Copy"

    const/4 v9, 0x1

    const v11, 0x1040001

    const v12, 0x1010312

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lf0/b0;-><init>(Ljava/lang/String;ILjava/lang/Object;II)V

    new-instance v1, Lf0/b0;

    sget-object v16, Li0/e;->c:Ljava/lang/Object;

    const-string v14, "Paste"

    const/4 v15, 0x2

    const v17, 0x104000b

    const v18, 0x1010313

    move-object v13, v1

    invoke-direct/range {v13 .. v18}, Lf0/b0;-><init>(Ljava/lang/String;ILjava/lang/Object;II)V

    new-instance v2, Lf0/b0;

    sget-object v10, Li0/e;->d:Ljava/lang/Object;

    const-string v8, "SelectAll"

    const/4 v9, 0x3

    const v11, 0x104000d

    const v12, 0x101037e

    move-object v7, v2

    invoke-direct/range {v7 .. v12}, Lf0/b0;-><init>(Ljava/lang/String;ILjava/lang/Object;II)V

    new-instance v3, Lf0/b0;

    sget-object v16, Li0/e;->e:Ljava/lang/Object;

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1a

    if-gt v4, v5, :cond_0

    const v4, 0x7f0e001f

    :goto_0
    move/from16 v17, v4

    goto :goto_1

    :cond_0
    const v4, 0x104001a

    goto :goto_0

    :goto_1
    const-string v14, "Autofill"

    const/4 v15, 0x4

    const/16 v18, 0x0

    move-object v13, v3

    invoke-direct/range {v13 .. v18}, Lf0/b0;-><init>(Ljava/lang/String;ILjava/lang/Object;II)V

    sput-object v3, Lf0/b0;->L:Lf0/b0;

    filled-new-array {v6, v0, v1, v2, v3}, [Lf0/b0;

    move-result-object v0

    sput-object v0, Lf0/b0;->M:[Lf0/b0;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/Object;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lf0/b0;->I:Ljava/lang/Object;

    iput p4, p0, Lf0/b0;->J:I

    iput p5, p0, Lf0/b0;->K:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lf0/b0;
    .locals 1

    const-class v0, Lf0/b0;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lf0/b0;

    return-object p0
.end method

.method public static values()[Lf0/b0;
    .locals 1

    sget-object v0, Lf0/b0;->M:[Lf0/b0;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lf0/b0;

    return-object v0
.end method
