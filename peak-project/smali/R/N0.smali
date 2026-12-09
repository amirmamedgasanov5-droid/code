.class public abstract LR/N0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    sget-object v1, LR/d;->k:LR/E0;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    new-instance v3, Lx4/f;

    invoke-direct {v3, v1, v2}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, LR/d;->q:LR/E0;

    new-instance v4, Lx4/f;

    invoke-direct {v4, v1, v2}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, LR/d;->p:LR/E0;

    new-instance v5, Lx4/f;

    invoke-direct {v5, v1, v2}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, LR/d;->j:LR/E0;

    const v2, 0x3c23d70a    # 0.01f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    new-instance v6, Lx4/f;

    invoke-direct {v6, v1, v2}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, LR/d;->r:LR/E0;

    new-instance v7, Lx4/f;

    invoke-direct {v7, v1, v0}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, LR/d;->n:LR/E0;

    new-instance v8, Lx4/f;

    invoke-direct {v8, v1, v0}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, LR/d;->o:LR/E0;

    new-instance v9, Lx4/f;

    invoke-direct {v9, v1, v0}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v0, LR/d;->l:LR/E0;

    const v1, 0x3dcccccd    # 0.1f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    new-instance v10, Lx4/f;

    invoke-direct {v10, v0, v2}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v0, LR/d;->m:LR/E0;

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    new-instance v11, Lx4/f;

    invoke-direct {v11, v0, v1}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    filled-new-array/range {v3 .. v11}, [Lx4/f;

    move-result-object v0

    invoke-static {v0}, Ly4/y;->e([Lx4/f;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, LR/N0;->a:Ljava/lang/Object;

    return-void
.end method
