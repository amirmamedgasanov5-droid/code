.class public abstract Lr0/A;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/U0;

.field public static final b:Lr0/h;

.field public static final c:Lr0/h;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    sget-object v0, Lr0/z;->I:Lr0/z;

    new-instance v1, Lv0/U0;

    invoke-direct {v1, v0}, Lv0/o0;-><init>(LK4/a;)V

    sput-object v1, Lr0/A;->a:Lv0/U0;

    new-instance v0, Lr0/h;

    const v1, 0x3e23d70a    # 0.16f

    const v2, 0x3e75c28f    # 0.24f

    const v3, 0x3da3d70a    # 0.08f

    invoke-direct {v0, v1, v2, v3, v2}, Lr0/h;-><init>(FFFF)V

    sput-object v0, Lr0/A;->b:Lr0/h;

    new-instance v0, Lr0/h;

    const v1, 0x3df5c28f    # 0.12f

    const v2, 0x3d23d70a    # 0.04f

    invoke-direct {v0, v3, v1, v2, v1}, Lr0/h;-><init>(FFFF)V

    sput-object v0, Lr0/A;->c:Lr0/h;

    return-void
.end method
