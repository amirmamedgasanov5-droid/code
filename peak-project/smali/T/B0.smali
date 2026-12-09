.class public final synthetic LT/B0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:F

.field public final synthetic J:LP4/a;

.field public final synthetic K:I


# direct methods
.method public synthetic constructor <init>(FLP4/a;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, LT/B0;->I:F

    iput-object p2, p0, LT/B0;->J:LP4/a;

    iput p3, p0, LT/B0;->K:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    check-cast p1, Lo1/j;

    new-instance v0, Lo1/f;

    iget v1, p0, LT/B0;->I:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget-object v2, p0, LT/B0;->J:LP4/a;

    invoke-static {v1, v2}, LO3/y3;->h(Ljava/lang/Comparable;LP4/a;)Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    iget v3, p0, LT/B0;->K:I

    invoke-direct {v0, v1, v2, v3}, Lo1/f;-><init>(FLP4/a;I)V

    sget-object v1, Lo1/v;->a:[LQ4/h;

    sget-object v1, Lo1/t;->c:Lo1/w;

    sget-object v2, Lo1/v;->a:[LQ4/h;

    const/4 v3, 0x1

    aget-object v2, v2, v3

    invoke-virtual {v1, p1, v0}, Lo1/w;->a(Lo1/j;Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
