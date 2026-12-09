.class public final Lo1/w;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:LK4/e;

.field public final c:Z

.field public final d:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 6
    invoke-direct {p0, p2}, Lo1/w;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 7
    iput-boolean p1, p0, Lo1/w;->c:Z

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 4
    sget-object v0, Lo1/s;->a0:Lo1/s;

    .line 5
    invoke-direct {p0, p1, v0}, Lo1/w;-><init>(Ljava/lang/String;LK4/e;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;LK4/e;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lo1/w;->a:Ljava/lang/String;

    .line 3
    iput-object p2, p0, Lo1/w;->b:LK4/e;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZLK4/e;)V
    .locals 0

    .line 8
    invoke-direct {p0, p1, p3}, Lo1/w;-><init>(Ljava/lang/String;LK4/e;)V

    .line 9
    iput-boolean p2, p0, Lo1/w;->c:Z

    const/4 p1, 0x0

    .line 10
    iput-object p1, p0, Lo1/w;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Lo1/j;Ljava/lang/Object;)V
    .locals 0

    invoke-virtual {p1, p0, p2}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AccessibilityKey: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lo1/w;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
