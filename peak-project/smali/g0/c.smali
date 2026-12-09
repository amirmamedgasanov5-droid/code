.class public final synthetic Lg0/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:Landroid/content/Context;

.field public final synthetic J:Landroid/content/pm/ResolveInfo;

.field public final synthetic K:Z

.field public final synthetic L:Ljava/lang/String;

.field public final synthetic M:J


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Landroid/content/pm/ResolveInfo;ZLjava/lang/String;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg0/c;->I:Landroid/content/Context;

    iput-object p2, p0, Lg0/c;->J:Landroid/content/pm/ResolveInfo;

    iput-boolean p3, p0, Lg0/c;->K:Z

    iput-object p4, p0, Lg0/c;->L:Ljava/lang/String;

    iput-wide p5, p0, Lg0/c;->M:J

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    check-cast p1, Li0/g;

    sget-object v0, Lg0/b;->b:Lg0/a;

    iget-boolean v1, p0, Lg0/c;->K:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    new-instance v5, Lr1/M;

    iget-wide v1, p0, Lg0/c;->M:J

    invoke-direct {v5, v1, v2}, Lr1/M;-><init>(J)V

    iget-object v2, p0, Lg0/c;->J:Landroid/content/pm/ResolveInfo;

    iget-object v4, p0, Lg0/c;->L:Ljava/lang/String;

    iget-object v1, p0, Lg0/c;->I:Landroid/content/Context;

    invoke-virtual/range {v0 .. v5}, Lg0/a;->e(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {p1}, Li0/g;->close()V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
