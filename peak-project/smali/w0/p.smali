.class public final Lw0/p;
.super Lw0/J;
.source "SourceFile"


# static fields
.field public static final c:Lw0/p;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lw0/p;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lw0/J;-><init>(III)V

    sput-object v0, Lw0/p;->c:Lw0/p;

    return-void
.end method


# virtual methods
.method public final a(Lq0/t;Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    .locals 0

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lq0/t;->d(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv0/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3, p1}, Lv0/F0;->c(Lv0/a;)I

    move-result p1

    invoke-virtual {p3, p1}, Lv0/F0;->l(I)V

    return-void
.end method
