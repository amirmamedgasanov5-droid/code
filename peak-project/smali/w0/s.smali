.class public final Lw0/s;
.super Lw0/J;
.source "SourceFile"


# static fields
.field public static final c:Lw0/s;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lw0/s;

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Lw0/J;-><init>(III)V

    sput-object v0, Lw0/s;->c:Lw0/s;

    return-void
.end method


# virtual methods
.method public final a(Lq0/t;Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    .locals 0

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lv0/C0;

    const/4 p4, 0x0

    invoke-virtual {p1, p4}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv0/a;

    invoke-virtual {p3}, Lv0/F0;->d()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2, p1}, Lv0/C0;->b(Lv0/a;)I

    move-result p1

    invoke-virtual {p3, p2, p1}, Lv0/F0;->z(Lv0/C0;I)V

    invoke-virtual {p3}, Lv0/F0;->k()V

    return-void
.end method
