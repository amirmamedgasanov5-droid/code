.class public final Ln2/B;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/Y;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Ln2/B;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Class;)Landroidx/lifecycle/W;
    .locals 1

    iget p1, p0, Ln2/B;->a:I

    packed-switch p1, :pswitch_data_0

    new-instance p1, Lx2/p;

    invoke-direct {p1}, Lx2/p;-><init>()V

    return-object p1

    :pswitch_0
    new-instance p1, Lv2/b;

    invoke-direct {p1}, Lv2/b;-><init>()V

    return-object p1

    :pswitch_1
    new-instance p1, Ln2/C;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ln2/C;-><init>(Z)V

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
