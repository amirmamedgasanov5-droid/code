.class public final Lw0/a;
.super LP3/X4;
.source "SourceFile"


# instance fields
.field public final a:Lw0/L;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lw0/L;

    invoke-direct {v0}, Lw0/L;-><init>()V

    iput-object v0, p0, Lw0/a;->a:Lw0/L;

    return-void
.end method


# virtual methods
.method public final a(Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    .locals 1

    iget-object v0, p0, Lw0/a;->a:Lw0/L;

    invoke-virtual {v0, p1, p2, p3, p4}, Lw0/L;->b(Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V

    return-void
.end method
