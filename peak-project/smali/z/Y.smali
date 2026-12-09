.class public final Lz/Y;
.super Lz/V;
.source "SourceFile"


# static fields
.field public static final k:Ljava/util/List;


# instance fields
.field public final h:LF/a;

.field public i:Z

.field public j:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lz/Y;->k:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lz/V;-><init>()V

    new-instance v0, LF/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LF/a;-><init>(I)V

    iput-object v0, p0, Lz/Y;->h:LF/a;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lz/Y;->i:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lz/Y;->j:Z

    return-void
.end method


# virtual methods
.method public final a(Lz/Z;)V
    .locals 9

    iget-object v0, p1, Lz/Z;->f:Lz/x;

    iget v1, v0, Lz/x;->c:I

    const/4 v2, -0x1

    iget-object v3, p0, Lz/V;->b:Lz/w;

    if-eq v1, v2, :cond_1

    const/4 v2, 0x1

    iput-boolean v2, p0, Lz/Y;->j:Z

    iget v2, v3, Lz/w;->c:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    sget-object v5, Lz/Y;->k:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v5

    if-lt v4, v5, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    iput v1, v3, Lz/w;->c:I

    :cond_1
    sget-object v1, Lz/x;->k:Lz/c;

    sget-object v2, Lz/f;->e:Landroid/util/Range;

    iget-object v4, v0, Lz/x;->b:Lz/P;

    :try_start_0
    invoke-virtual {v4, v1}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    check-cast v2, Landroid/util/Range;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lz/f;->e:Landroid/util/Range;

    invoke-virtual {v2, v1}, Landroid/util/Range;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "ValidatingBuilder"

    const/4 v7, 0x0

    if-eqz v5, :cond_2

    goto :goto_2

    :cond_2
    iget-object v5, v3, Lz/w;->b:Lz/N;

    sget-object v8, Lz/x;->k:Lz/c;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_1
    invoke-virtual {v5, v8}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v5
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-object v5, v1

    :goto_1
    check-cast v5, Landroid/util/Range;

    invoke-virtual {v5, v1}, Landroid/util/Range;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    sget-object v1, Lz/x;->k:Lz/c;

    iget-object v5, v3, Lz/w;->b:Lz/N;

    invoke-virtual {v5, v1, v2}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    iget-object v1, v3, Lz/w;->b:Lz/N;

    sget-object v5, Lz/x;->k:Lz/c;

    sget-object v8, Lz/f;->e:Landroid/util/Range;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_2
    invoke-virtual {v1, v5}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v8
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    check-cast v8, Landroid/util/Range;

    invoke-virtual {v8, v2}, Landroid/util/Range;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    iput-boolean v7, p0, Lz/Y;->i:Z

    const-string v1, "Different ExpectedFrameRateRange values"

    invoke-static {v6, v1}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_2
    iget-object v1, p1, Lz/Z;->f:Lz/x;

    iget-object v2, v1, Lz/x;->g:Lz/d0;

    iget-object v5, v3, Lz/w;->g:Lz/O;

    iget-object v5, v5, Lz/d0;->a:Landroid/util/ArrayMap;

    iget-object v2, v2, Lz/d0;->a:Landroid/util/ArrayMap;

    invoke-virtual {v5, v2}, Landroid/util/ArrayMap;->putAll(Ljava/util/Map;)V

    iget-object v2, p0, Lz/V;->c:Ljava/util/ArrayList;

    iget-object v5, p1, Lz/Z;->b:Ljava/util/List;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v2, p0, Lz/V;->d:Ljava/util/ArrayList;

    iget-object v5, p1, Lz/Z;->c:Ljava/util/List;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v1, v1, Lz/x;->e:Ljava/util/List;

    invoke-virtual {v3, v1}, Lz/w;->a(Ljava/util/Collection;)V

    iget-object v1, p0, Lz/V;->f:Ljava/util/ArrayList;

    iget-object v2, p1, Lz/Z;->d:Ljava/util/List;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v1, p0, Lz/V;->e:Ljava/util/ArrayList;

    iget-object v2, p1, Lz/Z;->e:Ljava/util/List;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v1, p1, Lz/Z;->g:Landroid/hardware/camera2/params/InputConfiguration;

    if-eqz v1, :cond_5

    iput-object v1, p0, Lz/V;->g:Landroid/hardware/camera2/params/InputConfiguration;

    :cond_5
    iget-object v1, p0, Lz/V;->a:Ljava/util/LinkedHashSet;

    iget-object p1, p1, Lz/Z;->a:Ljava/util/ArrayList;

    invoke-interface {v1, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    iget-object p1, v3, Lz/w;->a:Ljava/util/HashSet;

    iget-object v0, v0, Lz/x;->a:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lz/e;

    iget-object v5, v2, Lz/e;->a:Lz/D;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, v2, Lz/e;->b:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lz/D;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_7
    invoke-interface {v0, p1}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    move-result p1

    if-nez p1, :cond_8

    const-string p1, "Invalid configuration due to capture request surfaces are not a subset of surfaces"

    invoke-static {v6, p1}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean v7, p0, Lz/Y;->i:Z

    :cond_8
    invoke-virtual {v3, v4}, Lz/w;->c(Lz/A;)V

    return-void
.end method

.method public final b()Lz/Z;
    .locals 9

    iget-boolean v0, p0, Lz/Y;->i:Z

    if-eqz v0, :cond_1

    new-instance v2, Ljava/util/ArrayList;

    iget-object v0, p0, Lz/V;->a:Ljava/util/LinkedHashSet;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v0, p0, Lz/Y;->h:LF/a;

    iget-boolean v1, v0, LF/a;->a:Z

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, LA4/a;

    const/4 v3, 0x1

    invoke-direct {v1, v3, v0}, LA4/a;-><init>(ILjava/lang/Object;)V

    invoke-static {v2, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :goto_0
    new-instance v0, Lz/Z;

    new-instance v3, Ljava/util/ArrayList;

    iget-object v1, p0, Lz/V;->c:Ljava/util/ArrayList;

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v4, Ljava/util/ArrayList;

    iget-object v1, p0, Lz/V;->d:Ljava/util/ArrayList;

    invoke-direct {v4, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v5, Ljava/util/ArrayList;

    iget-object v1, p0, Lz/V;->f:Ljava/util/ArrayList;

    invoke-direct {v5, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v6, Ljava/util/ArrayList;

    iget-object v1, p0, Lz/V;->e:Ljava/util/ArrayList;

    invoke-direct {v6, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v1, p0, Lz/V;->b:Lz/w;

    invoke-virtual {v1}, Lz/w;->d()Lz/x;

    move-result-object v7

    iget-object v8, p0, Lz/V;->g:Landroid/hardware/camera2/params/InputConfiguration;

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lz/Z;-><init>(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Lz/x;Landroid/hardware/camera2/params/InputConfiguration;)V

    return-object v0

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unsupported session configuration combination"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
