.class public final Lw0/h;
.super Lw0/J;
.source "SourceFile"


# static fields
.field public static final c:Lw0/h;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lw0/h;

    const/4 v1, 0x4

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Lw0/J;-><init>(III)V

    sput-object v0, Lw0/h;->c:Lw0/h;

    return-void
.end method


# virtual methods
.method public final a(Lq0/t;Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    .locals 0

    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lv0/X;

    const/4 p3, 0x3

    invoke-virtual {p1, p3}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lv0/X;

    const/4 p3, 0x1

    invoke-virtual {p1, p3}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lv0/u;

    const/4 p4, 0x0

    invoke-virtual {p1, p4}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv0/W;

    invoke-virtual {p3, p2}, Lv0/u;->l(Lv0/X;)Lv0/W;

    const-string p1, "Could not resolve state for movable content"

    invoke-static {p1}, Lv0/s;->d(Ljava/lang/String;)Ljava/lang/Void;

    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
.end method
