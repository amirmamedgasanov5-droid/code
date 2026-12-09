.class public final Lw0/I;
.super Lw0/J;
.source "SourceFile"


# static fields
.field public static final c:Lw0/I;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lw0/I;

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-direct {v0, v1, v1, v2}, Lw0/J;-><init>(III)V

    sput-object v0, Lw0/I;->c:Lw0/I;

    return-void
.end method


# virtual methods
.method public final a(Lq0/t;Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    .locals 0

    invoke-interface {p2}, Lv0/c;->e()V

    return-void
.end method
