.class public final synthetic Lf0/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LH0/q;

.field public final synthetic J:I

.field public final synthetic K:I


# direct methods
.method public synthetic constructor <init>(LH0/q;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf0/b;->I:LH0/q;

    iput p2, p0, Lf0/b;->J:I

    iput p3, p0, Lf0/b;->K:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p2, p0, Lf0/b;->J:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, Lf0/b;->I:LH0/q;

    iget v1, p0, Lf0/b;->K:I

    invoke-static {v0, p1, p2, v1}, Lf0/e;->b(LH0/q;Lv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
