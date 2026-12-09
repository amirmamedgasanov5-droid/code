.class public final LY/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/L;


# static fields
.field public static final b:LY/k;

.field public static final c:LY/k;


# instance fields
.field public final synthetic a:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, LY/k;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LY/k;-><init>(I)V

    sput-object v0, LY/k;->b:LY/k;

    new-instance v0, LY/k;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, LY/k;-><init>(I)V

    sput-object v0, LY/k;->c:LY/k;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, LY/k;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final h(Le1/N;Ljava/util/List;J)Le1/M;
    .locals 2

    iget p2, p0, LY/k;->a:I

    packed-switch p2, :pswitch_data_0

    invoke-static {p3, p4}, LD1/a;->f(J)Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    invoke-static {p3, p4}, LD1/a;->h(J)I

    move-result p2

    goto :goto_0

    :cond_0
    move p2, v0

    :goto_0
    invoke-static {p3, p4}, LD1/a;->e(J)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p3, p4}, LD1/a;->g(J)I

    move-result v0

    :cond_1
    new-instance p3, LR/F0;

    const/16 p4, 0xd

    invoke-direct {p3, p4}, LR/F0;-><init>(I)V

    sget-object p4, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, p2, v0, p4, p3}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1

    :pswitch_0
    invoke-static {p3, p4}, LD1/a;->j(J)I

    move-result p2

    invoke-static {p3, p4}, LD1/a;->i(J)I

    move-result p3

    new-instance p4, LR/F0;

    const/16 v0, 0xd

    invoke-direct {p4, v0}, LR/F0;-><init>(I)V

    sget-object v0, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, p2, p3, v0, p4}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
