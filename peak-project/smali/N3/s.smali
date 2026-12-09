.class public final LN3/s;
.super LG0/a;
.source "SourceFile"


# instance fields
.field public final synthetic J:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, LN3/s;->J:I

    const/4 p1, 0x3

    invoke-direct {p0, p1}, LG0/a;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final f(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    iget v0, p0, LN3/s;->J:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LP3/O7;

    new-instance v0, LP3/V7;

    invoke-static {}, Li4/g;->c()Li4/g;

    move-result-object v1

    new-instance v2, LP3/Q7;

    invoke-static {}, Li4/g;->c()Li4/g;

    move-result-object v3

    invoke-virtual {v3}, Li4/g;->b()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3, p1}, LP3/Q7;-><init>(Landroid/content/Context;LP3/O7;)V

    invoke-virtual {v1}, Li4/g;->b()Landroid/content/Context;

    move-result-object v3

    const-class v4, Li4/j;

    invoke-virtual {v1, v4}, Li4/g;->a(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li4/j;

    iget-object p1, p1, LP3/O7;->a:Ljava/lang/String;

    invoke-direct {v0, v3, v1, v2, p1}, LP3/V7;-><init>(Landroid/content/Context;Li4/j;LP3/Q7;Ljava/lang/String;)V

    return-object v0

    :pswitch_0
    check-cast p1, LO3/N4;

    new-instance v0, LO3/R4;

    invoke-static {}, Li4/g;->c()Li4/g;

    move-result-object v1

    new-instance v2, LO3/P4;

    invoke-static {}, Li4/g;->c()Li4/g;

    move-result-object v3

    invoke-virtual {v3}, Li4/g;->b()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3, p1}, LO3/P4;-><init>(Landroid/content/Context;LO3/N4;)V

    invoke-virtual {v1}, Li4/g;->b()Landroid/content/Context;

    move-result-object p1

    const-class v3, Li4/j;

    invoke-virtual {v1, v3}, Li4/g;->a(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li4/j;

    invoke-direct {v0, p1, v1, v2}, LO3/R4;-><init>(Landroid/content/Context;Li4/j;LO3/P4;)V

    return-object v0

    :pswitch_1
    check-cast p1, LN3/p;

    new-instance v0, LN3/r;

    invoke-static {}, Li4/g;->c()Li4/g;

    move-result-object v1

    invoke-static {}, Li4/g;->c()Li4/g;

    move-result-object v2

    invoke-virtual {v2}, Li4/g;->b()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Lj4/a;

    const/4 v4, 0x3

    invoke-direct {p1, v4}, Lj4/a;-><init>(I)V

    sget-object v4, Lb3/a;->e:Lb3/a;

    invoke-static {v2}, Ld3/h;->b(Landroid/content/Context;)V

    invoke-static {}, Ld3/h;->a()Ld3/h;

    move-result-object v2

    invoke-virtual {v2, v4}, Ld3/h;->c(Lb3/a;)LB/d;

    sget-object v2, Lb3/a;->d:Ljava/util/Set;

    new-instance v4, La3/b;

    const-string v5, "json"

    invoke-direct {v4, v5}, La3/b;-><init>(Ljava/lang/String;)V

    invoke-interface {v2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Li4/g;->b()Landroid/content/Context;

    move-result-object p1

    const-class v2, Li4/j;

    invoke-virtual {v1, v2}, Li4/g;->a(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li4/j;

    invoke-direct {v0, p1, v1}, LN3/r;-><init>(Landroid/content/Context;Li4/j;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
