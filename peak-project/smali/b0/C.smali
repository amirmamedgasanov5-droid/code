.class public final Lb0/C;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LF0/A;


# direct methods
.method public synthetic constructor <init>(LF0/A;I)V
    .locals 0

    iput p2, p0, Lb0/C;->I:I

    iput-object p1, p0, Lb0/C;->J:LF0/A;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    iget v0, p0, Lb0/C;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p2, La0/o;

    iget-object p2, p2, La0/o;->l:Ljava/lang/Object;

    iget-object v0, p0, Lb0/C;->J:LF0/A;

    invoke-virtual {v0, p2}, LF0/A;->e(Ljava/lang/Object;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    check-cast p1, La0/o;

    iget-object p1, p1, La0/o;->l:Ljava/lang/Object;

    invoke-virtual {v0, p1}, LF0/A;->e(Ljava/lang/Object;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2, p1}, LO3/l;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1

    :pswitch_0
    check-cast p2, La0/o;

    iget-object p2, p2, La0/o;->l:Ljava/lang/Object;

    iget-object v0, p0, Lb0/C;->J:LF0/A;

    invoke-virtual {v0, p2}, LF0/A;->e(Ljava/lang/Object;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    check-cast p1, La0/o;

    iget-object p1, p1, La0/o;->l:Ljava/lang/Object;

    invoke-virtual {v0, p1}, LF0/A;->e(Ljava/lang/Object;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2, p1}, LO3/l;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1

    :pswitch_1
    check-cast p1, La0/o;

    iget-object p1, p1, La0/o;->l:Ljava/lang/Object;

    iget-object v0, p0, Lb0/C;->J:LF0/A;

    invoke-virtual {v0, p1}, LF0/A;->e(Ljava/lang/Object;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p2, La0/o;

    iget-object p2, p2, La0/o;->l:Ljava/lang/Object;

    invoke-virtual {v0, p2}, LF0/A;->e(Ljava/lang/Object;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, LO3/l;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1

    :pswitch_2
    check-cast p1, La0/o;

    iget-object p1, p1, La0/o;->l:Ljava/lang/Object;

    iget-object v0, p0, Lb0/C;->J:LF0/A;

    invoke-virtual {v0, p1}, LF0/A;->e(Ljava/lang/Object;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p2, La0/o;

    iget-object p2, p2, La0/o;->l:Ljava/lang/Object;

    invoke-virtual {v0, p2}, LF0/A;->e(Ljava/lang/Object;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, LO3/l;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
