.class public final Lc/n;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Z

.field public final synthetic J:LK4/e;

.field public final synthetic K:I


# direct methods
.method public constructor <init>(ZLK4/e;I)V
    .locals 0

    iput-boolean p1, p0, Lc/n;->I:Z

    iput-object p2, p0, Lc/n;->J:LK4/e;

    iput p3, p0, Lc/n;->K:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    iget p2, p0, Lc/n;->K:I

    or-int/lit8 p2, p2, 0x1

    iget-boolean v0, p0, Lc/n;->I:Z

    iget-object v1, p0, Lc/n;->J:LK4/e;

    invoke-static {v0, v1, p1, p2}, LO3/x4;->a(ZLK4/e;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
