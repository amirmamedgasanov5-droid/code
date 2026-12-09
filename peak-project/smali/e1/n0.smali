.class public final Le1/n0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/m0;


# instance fields
.field public final b:Ljava/lang/String;

.field public final c:Le1/o;

.field public final d:Le1/o;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le1/n0;->b:Ljava/lang/String;

    new-instance v0, Le1/o;

    invoke-direct {v0, p1}, Le1/o;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Le1/n0;->c:Le1/o;

    const-string v0, " maximum"

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Le1/o;

    invoke-direct {v0, p1}, Le1/o;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Le1/n0;->d:Le1/o;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Le1/n0;->b:Ljava/lang/String;

    return-object v0
.end method
