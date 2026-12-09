.class public final Lw0/t;
.super Lw0/J;
.source "SourceFile"


# static fields
.field public static final c:Lw0/t;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lw0/t;

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Lw0/J;-><init>(III)V

    sput-object v0, Lw0/t;->c:Lw0/t;

    return-void
.end method


# virtual methods
.method public final a(Lq0/t;Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    .locals 7

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv0/C0;

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lv0/a;

    const/4 v4, 0x2

    invoke-virtual {p1, v4}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lw0/c;

    invoke-virtual {v1}, Lv0/C0;->g()Lv0/F0;

    move-result-object v4

    if-eqz p5, :cond_0

    :try_start_0
    new-instance v5, Lk/t;

    const/16 v6, 0x1a

    invoke-direct {v5, p5, v6, p3}, Lk/t;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    const/4 v5, 0x0

    :goto_0
    iget-object p5, p1, Lw0/c;->b:Lw0/L;

    invoke-virtual {p5}, Lw0/L;->c()Z

    move-result p5

    if-nez p5, :cond_1

    const-string p5, "FixupList has pending fixup operations that were not realized. Were there mismatched insertNode() and endNodeInsert() calls?"

    invoke-static {p5}, Lv0/s;->c(Ljava/lang/String;)V

    :cond_1
    iget-object p1, p1, Lw0/c;->a:Lw0/L;

    invoke-virtual {p1, p2, v4, p4, v5}, Lw0/L;->b(Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v4, v0}, Lv0/F0;->e(Z)V

    invoke-virtual {p3}, Lv0/F0;->d()V

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1, v3}, Lv0/C0;->b(Lv0/a;)I

    move-result p1

    invoke-virtual {p3, v1, p1}, Lv0/F0;->z(Lv0/C0;I)V

    invoke-virtual {p3}, Lv0/F0;->k()V

    return-void

    :goto_1
    invoke-virtual {v4, v2}, Lv0/F0;->e(Z)V

    throw p1
.end method
