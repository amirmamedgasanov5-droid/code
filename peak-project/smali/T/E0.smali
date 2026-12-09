.class public final synthetic LT/E0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LT/F0;


# direct methods
.method public synthetic constructor <init>(LT/F0;I)V
    .locals 0

    iput p2, p0, LT/E0;->I:I

    iput-object p1, p0, LT/E0;->J:LT/F0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    iget v0, p0, LT/E0;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LT/E0;->J:LT/F0;

    iget-object v0, v0, LT/F0;->W:LT/H0;

    iget-object v0, v0, LT/H0;->d:Lv0/d0;

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v0

    int-to-float v0, v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0

    :pswitch_0
    iget-object v0, p0, LT/E0;->J:LT/F0;

    iget-object v0, v0, LT/F0;->W:LT/H0;

    iget-object v0, v0, LT/H0;->a:Lv0/d0;

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v0

    int-to-float v0, v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
