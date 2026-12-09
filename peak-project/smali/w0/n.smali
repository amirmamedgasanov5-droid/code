.class public final Lw0/n;
.super Lw0/J;
.source "SourceFile"


# static fields
.field public static final c:Lw0/n;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lw0/n;

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-direct {v0, v1, v1, v2}, Lw0/J;-><init>(III)V

    sput-object v0, Lw0/n;->c:Lw0/n;

    return-void
.end method


# virtual methods
.method public final a(Lq0/t;Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    .locals 0

    const-string p1, "null cannot be cast to non-null type androidx.compose.runtime.Applier<kotlin.Any?>"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-static {p3, p2, p1}, LP3/V4;->a(Lv0/F0;Lv0/c;I)V

    invoke-virtual {p3}, Lv0/F0;->j()V

    return-void
.end method
