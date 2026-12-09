.class public final synthetic LX2/s1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:Ljava/util/List;

.field public final synthetic J:Ljava/lang/String;

.field public final synthetic K:Z

.field public final synthetic L:LK4/c;

.field public final synthetic M:LL2/j;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Ljava/lang/String;ZLK4/c;LL2/j;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX2/s1;->I:Ljava/util/List;

    iput-object p2, p0, LX2/s1;->J:Ljava/lang/String;

    iput-boolean p3, p0, LX2/s1;->K:Z

    iput-object p4, p0, LX2/s1;->L:LK4/c;

    iput-object p5, p0, LX2/s1;->M:LL2/j;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    check-cast p1, La0/g;

    const-string v0, "$this$LazyColumn"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, LL2/r;

    iget-object v1, p0, LX2/s1;->I:Ljava/util/List;

    const/4 v2, 0x4

    invoke-direct {v0, v2, v1}, LL2/r;-><init>(ILjava/lang/Object;)V

    new-instance v2, LD0/g;

    const v3, 0x12e436bb

    const/4 v4, 0x1

    invoke-direct {v2, v3, v0, v4}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    const/4 v0, 0x3

    const/4 v3, 0x0

    invoke-static {p1, v3, v2, v0}, La0/g;->a(La0/g;Ljava/lang/String;LD0/g;I)V

    new-instance v0, LV2/n;

    const/16 v2, 0x18

    invoke-direct {v0, v2}, LV2/n;-><init>(I)V

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    new-instance v3, LF0/a;

    const/4 v5, 0x3

    invoke-direct {v3, v0, v5, v1}, LF0/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance v0, LX2/Z0;

    const/4 v5, 0x2

    invoke-direct {v0, v5, v1}, LX2/Z0;-><init>(ILjava/util/List;)V

    new-instance v5, LX2/Y0;

    iget-object v6, p0, LX2/s1;->L:LK4/c;

    const/4 v7, 0x2

    invoke-direct {v5, v1, v6, v7}, LX2/Y0;-><init>(Ljava/util/List;Ljava/lang/Object;I)V

    new-instance v1, LD0/g;

    const v7, 0x2fd4df92

    invoke-direct {v1, v7, v5, v4}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    invoke-virtual {p1, v2, v3, v0, v1}, La0/g;->b(ILK4/c;LK4/c;LD0/g;)V

    iget-object v0, p0, LX2/s1;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_0

    iget-boolean v1, p0, LX2/s1;->K:Z

    if-nez v1, :cond_0

    new-instance v1, LP2/j;

    iget-object v3, p0, LX2/s1;->M:LL2/j;

    const/4 v5, 0x4

    invoke-direct {v1, v0, v3, v6, v5}, LP2/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    new-instance v0, LD0/g;

    const v3, 0x31607ac0

    invoke-direct {v0, v3, v1, v4}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    const-string v1, "custom"

    invoke-static {p1, v1, v0, v2}, La0/g;->a(La0/g;Ljava/lang/String;LD0/g;I)V

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
