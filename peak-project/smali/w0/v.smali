.class public final Lw0/v;
.super Lw0/J;
.source "SourceFile"


# static fields
.field public static final c:Lw0/v;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lw0/v;

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x3

    invoke-direct {v0, v3, v1, v2}, Lw0/J;-><init>(III)V

    sput-object v0, Lw0/v;->c:Lw0/v;

    return-void
.end method


# virtual methods
.method public final a(Lq0/t;Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    .locals 0

    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Lq0/t;->c(I)I

    move-result p3

    const/4 p4, 0x1

    invoke-virtual {p1, p4}, Lq0/t;->c(I)I

    move-result p4

    const/4 p5, 0x2

    invoke-virtual {p1, p5}, Lq0/t;->c(I)I

    move-result p1

    invoke-interface {p2, p3, p4, p1}, Lv0/c;->k(III)V

    return-void
.end method
