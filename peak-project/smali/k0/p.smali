.class public final synthetic Lk0/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lk0/q;

.field public final synthetic K:Landroid/graphics/drawable/Icon;

.field public final synthetic L:I


# direct methods
.method public synthetic constructor <init>(Lk0/q;Landroid/graphics/drawable/Icon;II)V
    .locals 0

    iput p4, p0, Lk0/p;->I:I

    iput-object p1, p0, Lk0/p;->J:Lk0/q;

    iput-object p2, p0, Lk0/p;->K:Landroid/graphics/drawable/Icon;

    iput p3, p0, Lk0/p;->L:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lk0/p;->I:I

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    packed-switch v0, :pswitch_data_0

    iget p2, p0, Lk0/p;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, Lk0/p;->J:Lk0/q;

    iget-object v1, p0, Lk0/p;->K:Landroid/graphics/drawable/Icon;

    invoke-virtual {v0, v1, p1, p2}, Lk0/q;->b(Landroid/graphics/drawable/Icon;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    iget p2, p0, Lk0/p;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, Lk0/p;->J:Lk0/q;

    iget-object v1, p0, Lk0/p;->K:Landroid/graphics/drawable/Icon;

    invoke-virtual {v0, v1, p1, p2}, Lk0/q;->b(Landroid/graphics/drawable/Icon;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
