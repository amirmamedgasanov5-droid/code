.class public final Lw0/d;
.super Lw0/J;
.source "SourceFile"


# static fields
.field public static final c:Lw0/d;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lw0/d;

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    invoke-direct {v0, v3, v1, v2}, Lw0/J;-><init>(III)V

    sput-object v0, Lw0/d;->c:Lw0/d;

    return-void
.end method


# virtual methods
.method public final a(Lq0/t;Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    .locals 0

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lq0/t;->c(I)I

    move-result p1

    invoke-virtual {p3, p1}, Lv0/F0;->a(I)V

    return-void
.end method
