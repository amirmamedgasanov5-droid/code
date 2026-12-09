.class public final synthetic LB2/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, LB2/a;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 5

    const-string v0, ""

    const/4 v1, 0x0

    const/4 v2, 0x0

    sget-object v3, Lx4/n;->a:Lx4/n;

    iget v4, p0, LB2/a;->I:I

    packed-switch v4, :pswitch_data_0

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_0
    new-instance v0, Lv0/d0;

    invoke-direct {v0, v1}, Lv0/d0;-><init>(I)V

    return-object v0

    :pswitch_1
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_2
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_3
    sget-object v0, LT2/J;->a:Ljava/util/Set;

    return-object v3

    :pswitch_4
    new-instance v0, LT/s0;

    invoke-direct {v0}, LT/s0;-><init>()V

    return-object v0

    :pswitch_5
    sget-object v0, Landroidx/compose/foundation/c;->a:Lv0/B;

    sget-object v0, LT/H;->a:LT/H;

    return-object v0

    :pswitch_6
    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_7
    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_8
    invoke-static {v2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_9
    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_a
    const/16 v0, 0xc

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_b
    sget-object v0, LR2/y;->I:LR2/y;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_c
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_d
    sget-object v0, LR2/f;->a:LP4/e;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0

    :pswitch_e
    new-instance v0, LF0/z;

    new-instance v1, LN2/p;

    const/16 v2, 0x10

    invoke-direct {v1, v2}, LN2/p;-><init>(I)V

    invoke-direct {v0, v1}, LF0/z;-><init>(LK4/c;)V

    invoke-virtual {v0}, LF0/z;->e()V

    return-object v0

    :pswitch_f
    new-instance v0, Lv0/d0;

    invoke-direct {v0, v1}, Lv0/d0;-><init>(I)V

    return-object v0

    :pswitch_10
    new-instance v0, Lv0/d0;

    invoke-direct {v0, v1}, Lv0/d0;-><init>(I)V

    return-object v0

    :pswitch_11
    sget-object v0, Le0/g;->a:Le0/f;

    return-object v0

    :pswitch_12
    sget-object v0, Le0/g;->a:Le0/f;

    return-object v0

    :pswitch_13
    sget-object v0, Le0/g;->a:Le0/f;

    return-object v0

    :pswitch_14
    sget-object v0, LJ2/a;->a:LJ2/a;

    return-object v3

    :pswitch_15
    sget-object v0, LI2/a;->a:Lv0/g0;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sget-object v1, LI2/a;->a:Lv0/g0;

    invoke-virtual {v1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-object v3

    :pswitch_16
    sget-object v0, LI2/a;->a:Lv0/g0;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sget-object v1, LI2/a;->a:Lv0/g0;

    invoke-virtual {v1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-object v3

    :pswitch_17
    sget-object v0, LI2/a;->a:Lv0/g0;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sget-object v1, LI2/a;->a:Lv0/g0;

    invoke-virtual {v1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-object v3

    :pswitch_18
    sget-object v0, LG0/g;->a:Lv0/U0;

    return-object v2

    :pswitch_19
    sget-object v0, LG0/e;->a:Lv0/U0;

    return-object v2

    :pswitch_1a
    sget-object v0, LE0/m;->a:Lv0/U0;

    return-object v2

    :pswitch_1b
    new-instance v0, LE0/i;

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-direct {v0, v1}, LE0/i;-><init>(Ljava/util/Map;)V

    return-object v0

    :pswitch_1c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "CompositionLocal LocalSavedStateRegistryOwner not present"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
