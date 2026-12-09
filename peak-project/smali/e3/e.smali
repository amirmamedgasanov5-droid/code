.class public final Le3/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lf3/b;


# instance fields
.field public final synthetic I:I

.field public final J:LX3/a;


# direct methods
.method public synthetic constructor <init>(LX3/a;I)V
    .locals 0

    iput p2, p0, Le3/e;->I:I

    iput-object p1, p0, Le3/e;->J:LX3/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 4

    iget v0, p0, Le3/e;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Le3/e;->J:LX3/a;

    iget-object v0, v0, LX3/a;->I:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    sget-object v1, Lj3/d;->a:Lj3/e;

    invoke-virtual {v1}, Lj3/e;->get()Ljava/lang/Object;

    const/4 v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    new-instance v2, Lj3/k;

    const-string v3, "com.google.android.datatransport.events"

    invoke-direct {v2, v1, v0, v3}, Lj3/k;-><init>(ILandroid/content/Context;Ljava/lang/String;)V

    return-object v2

    :pswitch_0
    iget-object v0, p0, Le3/e;->J:LX3/a;

    iget-object v0, v0, LX3/a;->I:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    new-instance v1, LN3/v;

    const/16 v2, 0xf

    invoke-direct {v1, v2}, LN3/v;-><init>(I)V

    new-instance v2, Lj4/a;

    const/16 v3, 0xe

    invoke-direct {v2, v3}, Lj4/a;-><init>(I)V

    new-instance v3, Le3/d;

    invoke-direct {v3, v0, v1, v2}, Le3/d;-><init>(Landroid/content/Context;Ll3/a;Ll3/a;)V

    return-object v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
