.class public final LQ/Q;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final b:LQ/Q;

.field public static final c:LQ/Q;


# instance fields
.field public final a:LQ/c0;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    new-instance v0, LQ/Q;

    new-instance v9, LQ/c0;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v8, 0x3f

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, LQ/c0;-><init>(LQ/S;LQ/a0;LQ/A;LQ/X;ZLjava/util/LinkedHashMap;I)V

    invoke-direct {v0, v9}, LQ/Q;-><init>(LQ/c0;)V

    sput-object v0, LQ/Q;->b:LQ/Q;

    new-instance v0, LQ/Q;

    new-instance v9, LQ/c0;

    const/4 v6, 0x1

    const/16 v8, 0x2f

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, LQ/c0;-><init>(LQ/S;LQ/a0;LQ/A;LQ/X;ZLjava/util/LinkedHashMap;I)V

    invoke-direct {v0, v9}, LQ/Q;-><init>(LQ/c0;)V

    sput-object v0, LQ/Q;->c:LQ/Q;

    return-void
.end method

.method public constructor <init>(LQ/c0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LQ/Q;->a:LQ/c0;

    return-void
.end method


# virtual methods
.method public final a(LQ/Q;)LQ/Q;
    .locals 9

    new-instance v0, LQ/Q;

    new-instance v8, LQ/c0;

    iget-object p1, p1, LQ/Q;->a:LQ/c0;

    iget-object v1, p0, LQ/Q;->a:LQ/c0;

    iget-object v2, p1, LQ/c0;->a:LQ/S;

    if-nez v2, :cond_0

    iget-object v2, v1, LQ/c0;->a:LQ/S;

    :cond_0
    iget-object v3, p1, LQ/c0;->b:LQ/a0;

    if-nez v3, :cond_1

    iget-object v3, v1, LQ/c0;->b:LQ/a0;

    :cond_1
    iget-object v4, p1, LQ/c0;->c:LQ/A;

    if-nez v4, :cond_2

    iget-object v4, v1, LQ/c0;->c:LQ/A;

    :cond_2
    iget-object v5, p1, LQ/c0;->d:LQ/X;

    if-nez v5, :cond_3

    iget-object v5, v1, LQ/c0;->d:LQ/X;

    :cond_3
    iget-boolean v6, p1, LQ/c0;->e:Z

    if-nez v6, :cond_5

    iget-boolean v6, v1, LQ/c0;->e:Z

    if-eqz v6, :cond_4

    goto :goto_0

    :cond_4
    const/4 v6, 0x0

    goto :goto_1

    :cond_5
    :goto_0
    const/4 v6, 0x1

    :goto_1
    const-string v7, "<this>"

    iget-object v1, v1, LQ/c0;->f:Ljava/util/Map;

    invoke-static {v1, v7}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "map"

    iget-object p1, p1, LQ/c0;->f:Ljava/util/Map;

    invoke-static {p1, v7}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7, v1}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    invoke-virtual {v7, p1}, Ljava/util/AbstractMap;->putAll(Ljava/util/Map;)V

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, LQ/c0;-><init>(LQ/S;LQ/a0;LQ/A;LQ/X;ZLjava/util/Map;)V

    invoke-direct {v0, v8}, LQ/Q;-><init>(LQ/c0;)V

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    instance-of v0, p1, LQ/Q;

    if-eqz v0, :cond_0

    check-cast p1, LQ/Q;

    iget-object p1, p1, LQ/Q;->a:LQ/c0;

    iget-object v0, p0, LQ/Q;->a:LQ/c0;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final hashCode()I
    .locals 1

    iget-object v0, p0, LQ/Q;->a:LQ/c0;

    invoke-virtual {v0}, LQ/c0;->hashCode()I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 4

    sget-object v0, LQ/Q;->b:LQ/Q;

    invoke-virtual {p0, v0}, LQ/Q;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ExitTransition.None"

    goto :goto_3

    :cond_0
    sget-object v0, LQ/Q;->c:LQ/Q;

    invoke-virtual {p0, v0}, LQ/Q;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "ExitTransition.KeepUntilTransitionsFinished"

    goto :goto_3

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ExitTransition: \nFade - "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, LQ/Q;->a:LQ/c0;

    iget-object v2, v1, LQ/c0;->a:LQ/S;

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    invoke-virtual {v2}, LQ/S;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_2
    move-object v2, v3

    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",\nSlide - "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, LQ/c0;->b:LQ/a0;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, LQ/a0;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_3
    move-object v2, v3

    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",\nShrink - "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, LQ/c0;->c:LQ/A;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, LQ/A;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_4
    move-object v2, v3

    :goto_2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",\nScale - "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, LQ/c0;->d:LQ/X;

    if-eqz v2, :cond_5

    invoke-virtual {v2}, LQ/X;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_5
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",\nKeepUntilTransitionsFinished - "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, v1, LQ/c0;->e:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3
    return-object v0
.end method
