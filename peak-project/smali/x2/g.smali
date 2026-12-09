.class public abstract Lx2/g;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(Landroid/content/Context;I)Ljava/lang/String;
    .locals 1

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0xffffff

    if-gt p1, v0, :cond_0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    :goto_0
    const-string p1, "try {\n                  \u2026tring()\n                }"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_1
    return-object p0
.end method

.method public static b(Lx2/w;)LR4/g;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lx2/b;->P:Lx2/b;

    invoke-static {v0, p0}, LR4/i;->c(LK4/c;Ljava/lang/Object;)LR4/g;

    move-result-object p0

    return-object p0
.end method

.method public static c(Ljava/lang/Class;)Ljava/lang/String;
    .locals 3

    sget-object v0, Lx2/N;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_2

    const-class v1, Lx2/L;

    invoke-virtual {p0, v1}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v1

    check-cast v1, Lx2/L;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lx2/L;->value()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "No @Navigator.Name annotation found for "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    :goto_1
    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    return-object v1
.end method

.method public static final d(Ljava/util/Map;LK4/c;)Ljava/util/ArrayList;
    .locals 4

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx2/f;

    if-eqz v2, :cond_1

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-nez v3, :cond_0

    iget-boolean v2, v2, Lx2/f;->b:Z

    if-nez v2, :cond_0

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    invoke-interface {p1, v2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    return-object v0
.end method

.method public static final e(LK4/c;)Lx2/F;
    .locals 19

    new-instance v0, Lx2/G;

    invoke-direct {v0}, Lx2/G;-><init>()V

    move-object/from16 v1, p0

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-boolean v1, v0, Lx2/G;->b:Z

    iget-object v2, v0, Lx2/G;->a:Lx2/E;

    iput-boolean v1, v2, Lx2/E;->a:Z

    iget-boolean v1, v0, Lx2/G;->c:Z

    iput-boolean v1, v2, Lx2/E;->b:Z

    iget-object v1, v0, Lx2/G;->e:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-boolean v3, v0, Lx2/G;->f:Z

    iget-boolean v0, v0, Lx2/G;->g:Z

    iput-object v1, v2, Lx2/E;->d:Ljava/lang/String;

    const/4 v1, -0x1

    iput v1, v2, Lx2/E;->c:I

    iput-boolean v3, v2, Lx2/E;->e:Z

    iput-boolean v0, v2, Lx2/E;->f:Z

    goto :goto_0

    :cond_0
    iget v1, v0, Lx2/G;->d:I

    iget-boolean v3, v0, Lx2/G;->f:Z

    iget-boolean v0, v0, Lx2/G;->g:Z

    iput v1, v2, Lx2/E;->c:I

    const/4 v1, 0x0

    iput-object v1, v2, Lx2/E;->d:Ljava/lang/String;

    iput-boolean v3, v2, Lx2/E;->e:Z

    iput-boolean v0, v2, Lx2/E;->f:Z

    :goto_0
    iget-object v0, v2, Lx2/E;->d:Ljava/lang/String;

    if-eqz v0, :cond_1

    new-instance v1, Lx2/F;

    iget-boolean v4, v2, Lx2/E;->a:Z

    iget-boolean v5, v2, Lx2/E;->b:Z

    iget-boolean v7, v2, Lx2/E;->e:Z

    iget-boolean v8, v2, Lx2/E;->f:Z

    iget v9, v2, Lx2/E;->g:I

    iget v10, v2, Lx2/E;->h:I

    sget v2, Lx2/w;->Q:I

    const-string v2, "android-app://androidx.navigation/"

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v6

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lx2/F;-><init>(ZZIZZII)V

    iput-object v0, v1, Lx2/F;->h:Ljava/lang/String;

    goto :goto_1

    :cond_1
    new-instance v1, Lx2/F;

    iget-boolean v12, v2, Lx2/E;->a:Z

    iget-boolean v13, v2, Lx2/E;->b:Z

    iget v14, v2, Lx2/E;->c:I

    iget-boolean v15, v2, Lx2/E;->e:Z

    iget-boolean v0, v2, Lx2/E;->f:Z

    iget v3, v2, Lx2/E;->g:I

    iget v2, v2, Lx2/E;->h:I

    move-object v11, v1

    move/from16 v16, v0

    move/from16 v17, v3

    move/from16 v18, v2

    invoke-direct/range {v11 .. v18}, Lx2/F;-><init>(ZZIZZII)V

    :goto_1
    return-object v1
.end method
