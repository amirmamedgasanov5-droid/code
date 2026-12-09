.class public final LR/B0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/G;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:LR/x0;


# direct methods
.method public synthetic constructor <init>(LR/x0;I)V
    .locals 0

    iput p2, p0, LR/B0;->a:I

    iput-object p1, p0, LR/B0;->b:LR/x0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    iget v0, p0, LR/B0;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LR/B0;->b:LR/x0;

    invoke-virtual {v0}, LR/x0;->i()V

    iget-object v0, v0, LR/x0;->a:LG0/a;

    invoke-virtual {v0}, LG0/a;->s()V

    return-void

    :pswitch_0
    iget-object v0, p0, LR/B0;->b:LR/x0;

    invoke-virtual {v0}, LR/x0;->i()V

    iget-object v0, v0, LR/x0;->a:LG0/a;

    invoke-virtual {v0}, LG0/a;->s()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
