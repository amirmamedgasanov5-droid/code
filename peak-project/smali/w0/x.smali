.class public final Lw0/x;
.super Lw0/J;
.source "SourceFile"


# static fields
.field public static final c:Lw0/x;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lw0/x;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lw0/J;-><init>(III)V

    sput-object v0, Lw0/x;->c:Lw0/x;

    return-void
.end method


# virtual methods
.method public final a(Lq0/t;Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    .locals 0

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv0/p0;

    iget-object p2, p4, LD0/n;->a:Ljava/lang/Object;

    check-cast p2, Ljava/util/Set;

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p3, LD0/i;

    invoke-direct {p3, p2}, LD0/i;-><init>(Ljava/util/Set;)V

    iget-object p2, p4, LD0/n;->j:Ljava/lang/Object;

    check-cast p2, LO/L;

    if-nez p2, :cond_1

    sget-object p2, LO/T;->a:[J

    new-instance p2, LO/L;

    invoke-direct {p2}, LO/L;-><init>()V

    iput-object p2, p4, LD0/n;->j:Ljava/lang/Object;

    :cond_1
    invoke-virtual {p2, p1, p3}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p1, p4, LD0/n;->d:Ljava/lang/Object;

    check-cast p1, Lx0/b;

    new-instance p2, Lv0/y0;

    const/4 p4, 0x0

    invoke-direct {p2, p3, p4}, Lv0/y0;-><init>(Lv0/x0;Lv0/a;)V

    invoke-virtual {p1, p2}, Lx0/b;->b(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method
