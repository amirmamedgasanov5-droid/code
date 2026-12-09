.class public final Lw0/g;
.super Lw0/J;
.source "SourceFile"


# static fields
.field public static final c:Lw0/g;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lw0/g;

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Lw0/J;-><init>(III)V

    sput-object v0, Lw0/g;->c:Lw0/g;

    return-void
.end method


# virtual methods
.method public final a(Lq0/t;Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    .locals 2

    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, LD0/h;

    iget p4, p4, LD0/h;->a:I

    const/4 p5, 0x1

    invoke-virtual {p1, p5}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p5

    :goto_0
    if-ge p3, p5, :cond_0

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type androidx.compose.runtime.Applier<kotlin.Any?>"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    add-int v1, p4, p3

    invoke-interface {p2, v1, v0}, Lv0/c;->a(ILjava/lang/Object;)V

    invoke-interface {p2, v1, v0}, Lv0/c;->i(ILjava/lang/Object;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
