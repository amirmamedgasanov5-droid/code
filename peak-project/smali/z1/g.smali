.class public final Lz1/g;
.super Li2/g;
.source "SourceFile"


# instance fields
.field public final synthetic I:Lv0/g0;

.field public final synthetic J:Lx/w;


# direct methods
.method public constructor <init>(Lv0/g0;Lx/w;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lz1/g;->I:Lv0/g0;

    iput-object p2, p0, Lz1/g;->J:Lx/w;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    sget-object v0, Lz1/j;->a:Lz1/k;

    iget-object v1, p0, Lz1/g;->J:Lx/w;

    iput-object v0, v1, Lx/w;->I:Ljava/lang/Object;

    return-void
.end method

.method public final b()V
    .locals 2

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lz1/g;->I:Lv0/g0;

    invoke-virtual {v1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    new-instance v0, Lz1/k;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lz1/k;-><init>(Z)V

    iget-object v1, p0, Lz1/g;->J:Lx/w;

    iput-object v0, v1, Lx/w;->I:Ljava/lang/Object;

    return-void
.end method
