.class public final LU3/b;
.super La2/s;
.source "SourceFile"


# instance fields
.field public final d:Ljava/lang/String;

.field public final e:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 6

    invoke-static {p1}, LO3/U3;->a(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    invoke-static {p1}, LO3/U3;->a(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    sget-object v4, Ly4/u;->I:Ly4/u;

    const/16 v5, 0x7d0

    const/4 v3, 0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, La2/l;-><init>(Landroid/os/Bundle;Landroid/os/Bundle;ZLjava/util/Set;I)V

    const-string v0, "446273687819-n3mrt7eb4nmvpm4amrland2ajbpbgsnp.apps.googleusercontent.com"

    iput-object v0, p0, LU3/b;->d:Ljava/lang/String;

    iput-object p1, p0, LU3/b;->e:Ljava/lang/String;

    return-void
.end method
