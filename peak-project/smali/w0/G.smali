.class public final Lw0/G;
.super Lw0/J;
.source "SourceFile"


# static fields
.field public static final c:Lw0/G;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lw0/G;

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Lw0/J;-><init>(III)V

    sput-object v0, Lw0/G;->c:Lw0/G;

    return-void
.end method


# virtual methods
.method public final a(Lq0/t;Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    .locals 0

    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p3

    const/4 p4, 0x1

    invoke-virtual {p1, p4}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LK4/e;

    invoke-interface {p2, p1, p3}, Lv0/c;->n(LK4/e;Ljava/lang/Object;)V

    return-void
.end method
