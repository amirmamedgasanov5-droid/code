.class public final Lv1/b;
.super LM1/b;
.source "SourceFile"


# instance fields
.field public final synthetic e:LU4/g;

.field public final synthetic f:Lv1/F;


# direct methods
.method public constructor <init>(LU4/g;Lv1/F;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv1/b;->e:LU4/g;

    iput-object p2, p0, Lv1/b;->f:Lv1/F;

    return-void
.end method


# virtual methods
.method public final g(I)V
    .locals 3

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unable to load font "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lv1/b;->f:Lv1/F;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " (reason="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p1, 0x29

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lv1/b;->e:LU4/g;

    invoke-virtual {p1, v0}, LU4/g;->H(Ljava/lang/Throwable;)Z

    return-void
.end method

.method public final h(Landroid/graphics/Typeface;)V
    .locals 1

    iget-object v0, p0, Lv1/b;->e:LU4/g;

    invoke-virtual {v0, p1}, LU4/g;->y(Ljava/lang/Object;)V

    return-void
.end method
