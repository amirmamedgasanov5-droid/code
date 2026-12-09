.class public final Lb/E;
.super Lb/v;
.source "SourceFile"


# instance fields
.field public final synthetic d:I

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lb/E;->d:I

    iput-object p2, p0, Lb/E;->e:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lb/v;-><init>(Z)V

    return-void
.end method

.method public constructor <init>(ZLH1/c;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lb/E;->d:I

    iput-object p2, p0, Lb/E;->e:Ljava/lang/Object;

    .line 2
    invoke-direct {p0, p1}, Lb/v;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public final b()V
    .locals 2

    iget v0, p0, Lb/E;->d:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lb/E;->e:Ljava/lang/Object;

    check-cast v0, Lx2/C;

    invoke-virtual {v0}, Lx2/C;->n()V

    return-void

    :pswitch_0
    iget-object v0, p0, Lb/E;->e:Ljava/lang/Object;

    check-cast v0, Ln2/z;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ln2/z;->y(Z)Z

    iget-object v1, v0, Ln2/z;->h:Lb/E;

    iget-boolean v1, v1, Lb/v;->a:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ln2/z;->M()Z

    goto :goto_0

    :cond_0
    iget-object v0, v0, Ln2/z;->g:Lb/D;

    invoke-virtual {v0}, Lb/D;->c()V

    :goto_0
    return-void

    :pswitch_1
    iget-object v0, p0, Lb/E;->e:Ljava/lang/Object;

    check-cast v0, LH1/c;

    invoke-virtual {v0, p0}, LH1/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
