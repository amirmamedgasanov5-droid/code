.class public final Lq0/x;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lq0/g;


# static fields
.field public static final b:Lq0/x;

.field public static final c:Lq0/x;

.field public static final d:LD/c;

.field public static final e:LD/c;

.field public static final f:LD/c;

.field public static final g:LD/c;


# instance fields
.field public final synthetic a:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, Lq0/x;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lq0/x;-><init>(I)V

    sput-object v0, Lq0/x;->b:Lq0/x;

    new-instance v0, Lq0/x;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lq0/x;-><init>(I)V

    sput-object v0, Lq0/x;->c:Lq0/x;

    new-instance v0, LD/c;

    const/16 v1, 0x13

    invoke-direct {v0, v1}, LD/c;-><init>(I)V

    sput-object v0, Lq0/x;->d:LD/c;

    new-instance v0, LD/c;

    const/16 v1, 0x14

    invoke-direct {v0, v1}, LD/c;-><init>(I)V

    sput-object v0, Lq0/x;->e:LD/c;

    new-instance v0, LD/c;

    const/16 v1, 0x15

    invoke-direct {v0, v1}, LD/c;-><init>(I)V

    sput-object v0, Lq0/x;->f:LD/c;

    new-instance v0, LD/c;

    const/16 v1, 0x16

    invoke-direct {v0, v1}, LD/c;-><init>(I)V

    sput-object v0, Lq0/x;->g:LD/c;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lq0/x;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lq0/t;I)J
    .locals 1

    iget v0, p0, Lq0/x;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object p1, p1, Lq0/t;->e:Ljava/lang/Object;

    check-cast p1, Lr1/J;

    invoke-virtual {p1, p2}, Lr1/J;->j(I)J

    move-result-wide p1

    return-wide p1

    :pswitch_0
    iget-object p1, p1, Lq0/t;->e:Ljava/lang/Object;

    check-cast p1, Lr1/J;

    iget-object p1, p1, Lr1/J;->a:Lr1/I;

    iget-object p1, p1, Lr1/I;->a:Lr1/g;

    iget-object p1, p1, Lr1/g;->J:Ljava/lang/String;

    invoke-static {p1, p2}, Lf0/O;->o(Ljava/lang/CharSequence;I)I

    move-result v0

    invoke-static {p1, p2}, Lf0/O;->n(Ljava/lang/CharSequence;I)I

    move-result p1

    invoke-static {v0, p1}, Lr1/D;->b(II)J

    move-result-wide p1

    return-wide p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
