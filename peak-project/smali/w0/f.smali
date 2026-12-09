.class public final Lw0/f;
.super Lw0/J;
.source "SourceFile"


# static fields
.field public static final c:Lw0/f;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lw0/f;

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Lw0/J;-><init>(III)V

    sput-object v0, Lw0/f;->c:Lw0/f;

    return-void
.end method


# virtual methods
.method public final a(Lq0/t;Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    .locals 2

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LD0/h;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget v0, v0, LD0/h;->a:I

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-virtual {p1, v1}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lw0/a;

    if-lez v0, :cond_1

    new-instance v1, LR/M0;

    invoke-direct {v1, p2, v0}, LR/M0;-><init>(Lv0/c;I)V

    move-object p2, v1

    :cond_1
    if-eqz p5, :cond_2

    new-instance v0, Lk/t;

    const/16 v1, 0x1a

    invoke-direct {v0, p5, v1, p3}, Lk/t;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p1, p2, p3, p4, v0}, Lw0/a;->a(Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V

    return-void
.end method
