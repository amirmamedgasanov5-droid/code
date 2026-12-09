.class public final Lw0/y;
.super Lw0/J;
.source "SourceFile"


# static fields
.field public static final c:Lw0/y;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lw0/y;

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-direct {v0, v1, v1, v2}, Lw0/J;-><init>(III)V

    sput-object v0, Lw0/y;->c:Lw0/y;

    return-void
.end method


# virtual methods
.method public final a(Lq0/t;Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    .locals 0

    iget p1, p3, Lv0/F0;->t:I

    new-instance p2, LE0/a;

    const/16 p5, 0xb

    invoke-direct {p2, p5, p4}, LE0/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p3, p1, p2}, Lv0/F0;->n(ILK4/e;)V

    invoke-virtual {p3}, Lv0/F0;->G()Z

    return-void
.end method
