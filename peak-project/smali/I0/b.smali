.class public final LI0/b;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/g;


# instance fields
.field public final synthetic I:LI0/d;

.field public final synthetic J:I


# direct methods
.method public constructor <init>(LI0/d;I)V
    .locals 0

    iput-object p1, p0, LI0/b;->I:LI0/d;

    iput p2, p0, LI0/b;->J:I

    const/4 p1, 0x4

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->intValue()I

    move-result p4

    iget-object v0, p0, LI0/b;->I:LI0/d;

    iget-object v1, v0, LI0/d;->a:Lh4/c;

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2, p1, p2, p3, p4}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object p1, v1, Lh4/c;->J:Ljava/lang/Object;

    check-cast p1, Landroid/view/autofill/AutofillManager;

    iget-object p2, v0, LI0/d;->c:Lh1/v;

    iget p3, p0, LI0/b;->J:I

    invoke-virtual {p1, p2, p3, v2}, Landroid/view/autofill/AutofillManager;->notifyViewEntered(Landroid/view/View;ILandroid/graphics/Rect;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
