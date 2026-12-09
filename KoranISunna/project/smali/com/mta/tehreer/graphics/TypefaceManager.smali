.class public Lcom/mta/tehreer/graphics/TypefaceManager;
.super Ljava/lang/Object;
.source "TypefaceManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mta/tehreer/graphics/TypefaceManager$TypefaceComparator;
    }
.end annotation


# static fields
.field private static sorted:Z

.field private static final tags:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Object;",
            "Lcom/mta/tehreer/graphics/Typeface;",
            ">;"
        }
    .end annotation
.end field

.field private static final typefaces:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mta/tehreer/graphics/Typeface;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 49
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/mta/tehreer/graphics/TypefaceManager;->tags:Ljava/util/HashMap;

    .line 50
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/mta/tehreer/graphics/TypefaceManager;->typefaces:Ljava/util/ArrayList;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAvailableFamilies()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mta/tehreer/graphics/TypeFamily;",
            ">;"
        }
    .end annotation

    .line 189
    new-instance v0, Ljava/util/TreeMap;

    sget-object v1, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-direct {v0, v1}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    .line 191
    const-class v1, Lcom/mta/tehreer/graphics/TypefaceManager;

    monitor-enter v1

    .line 192
    :try_start_0
    invoke-static {}, Lcom/mta/tehreer/graphics/TypefaceManager;->sortTypefaces()V

    .line 194
    sget-object v2, Lcom/mta/tehreer/graphics/TypefaceManager;->typefaces:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mta/tehreer/graphics/Typeface;

    .line 195
    invoke-virtual {v3}, Lcom/mta/tehreer/graphics/Typeface;->getFamilyName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    if-nez v4, :cond_0

    .line 197
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 198
    invoke-virtual {v3}, Lcom/mta/tehreer/graphics/Typeface;->getFamilyName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 201
    :cond_0
    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 203
    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 205
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 207
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 208
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 209
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 211
    new-instance v4, Lcom/mta/tehreer/graphics/TypeFamily;

    invoke-direct {v4, v3, v2}, Lcom/mta/tehreer/graphics/TypeFamily;-><init>(Ljava/lang/String;Ljava/util/List;)V

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 214
    :cond_2
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :catchall_0
    move-exception v0

    .line 203
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method

.method public static getAvailableTypefaces()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mta/tehreer/graphics/Typeface;",
            ">;"
        }
    .end annotation

    .line 224
    const-class v0, Lcom/mta/tehreer/graphics/TypefaceManager;

    monitor-enter v0

    .line 225
    :try_start_0
    invoke-static {}, Lcom/mta/tehreer/graphics/TypefaceManager;->sortTypefaces()V

    .line 227
    new-instance v1, Ljava/util/ArrayList;

    sget-object v2, Lcom/mta/tehreer/graphics/TypefaceManager;->typefaces:Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 228
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static getTypeFamily(Ljava/lang/String;)Lcom/mta/tehreer/graphics/TypeFamily;
    .locals 5

    .line 143
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 145
    const-class v1, Lcom/mta/tehreer/graphics/TypefaceManager;

    monitor-enter v1

    .line 146
    :try_start_0
    invoke-static {}, Lcom/mta/tehreer/graphics/TypefaceManager;->sortTypefaces()V

    .line 148
    sget-object v2, Lcom/mta/tehreer/graphics/TypefaceManager;->typefaces:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mta/tehreer/graphics/Typeface;

    .line 149
    invoke-virtual {v3}, Lcom/mta/tehreer/graphics/Typeface;->getFamilyName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 150
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 153
    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    .line 157
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_2

    .line 158
    new-instance v1, Lcom/mta/tehreer/graphics/TypeFamily;

    invoke-direct {v1, p0, v0}, Lcom/mta/tehreer/graphics/TypeFamily;-><init>(Ljava/lang/String;Ljava/util/List;)V

    :cond_2
    return-object v1

    :catchall_0
    move-exception p0

    .line 153
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method public static getTypeface(Ljava/lang/Object;)Lcom/mta/tehreer/graphics/Typeface;
    .locals 2

    const-string v0, "tag"

    .line 110
    invoke-static {p0, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 112
    const-class v0, Lcom/mta/tehreer/graphics/TypefaceManager;

    monitor-enter v0

    .line 113
    :try_start_0
    sget-object v1, Lcom/mta/tehreer/graphics/TypefaceManager;->tags:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/mta/tehreer/graphics/Typeface;

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    .line 114
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static getTypefaceByName(Ljava/lang/String;)Lcom/mta/tehreer/graphics/Typeface;
    .locals 4

    .line 172
    const-class v0, Lcom/mta/tehreer/graphics/TypefaceManager;

    monitor-enter v0

    .line 173
    :try_start_0
    sget-object v1, Lcom/mta/tehreer/graphics/TypefaceManager;->typefaces:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mta/tehreer/graphics/Typeface;

    .line 174
    invoke-virtual {v2}, Lcom/mta/tehreer/graphics/Typeface;->getFullName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 175
    monitor-exit v0

    return-object v2

    .line 178
    :cond_1
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :goto_0
    throw p0

    :goto_1
    goto :goto_0
.end method

.method public static getTypefaceTag(Lcom/mta/tehreer/graphics/Typeface;)Ljava/lang/Object;
    .locals 3

    const-string v0, "typeface"

    .line 127
    invoke-static {p0, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 129
    const-class v0, Lcom/mta/tehreer/graphics/TypefaceManager;

    monitor-enter v0

    .line 130
    :try_start_0
    sget-object v1, Lcom/mta/tehreer/graphics/TypefaceManager;->typefaces:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "This typeface is not registered"

    invoke-static {v1, v2}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 132
    iget-object p0, p0, Lcom/mta/tehreer/graphics/Typeface;->tag:Ljava/lang/Object;

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    .line 133
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static registerTypeface(Lcom/mta/tehreer/graphics/Typeface;Ljava/lang/Object;)V
    .locals 5

    const-string v0, "typeface"

    .line 65
    invoke-static {p0, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    const-class v0, Lcom/mta/tehreer/graphics/TypefaceManager;

    monitor-enter v0

    .line 68
    :try_start_0
    sget-object v1, Lcom/mta/tehreer/graphics/TypefaceManager;->typefaces:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const-string v4, "This typeface is already registered"

    invoke-static {v1, v4}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    if-eqz p1, :cond_2

    .line 71
    sget-object v1, Lcom/mta/tehreer/graphics/TypefaceManager;->tags:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    const-string v1, "This tag is already taken"

    invoke-static {v2, v1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 73
    sget-object v1, Lcom/mta/tehreer/graphics/TypefaceManager;->tags:Ljava/util/HashMap;

    invoke-virtual {v1, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    iput-object p1, p0, Lcom/mta/tehreer/graphics/Typeface;->tag:Ljava/lang/Object;

    .line 77
    :cond_2
    sput-boolean v3, Lcom/mta/tehreer/graphics/TypefaceManager;->sorted:Z

    .line 78
    sget-object p1, Lcom/mta/tehreer/graphics/TypefaceManager;->typefaces:Ljava/util/ArrayList;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 79
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static sortTypefaces()V
    .locals 3

    .line 232
    sget-boolean v0, Lcom/mta/tehreer/graphics/TypefaceManager;->sorted:Z

    if-nez v0, :cond_0

    .line 233
    sget-object v0, Lcom/mta/tehreer/graphics/TypefaceManager;->typefaces:Ljava/util/ArrayList;

    new-instance v1, Lcom/mta/tehreer/graphics/TypefaceManager$TypefaceComparator;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/mta/tehreer/graphics/TypefaceManager$TypefaceComparator;-><init>(Lcom/mta/tehreer/graphics/TypefaceManager$1;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const/4 v0, 0x1

    .line 234
    sput-boolean v0, Lcom/mta/tehreer/graphics/TypefaceManager;->sorted:Z

    :cond_0
    return-void
.end method

.method public static unregisterTypeface(Lcom/mta/tehreer/graphics/Typeface;)V
    .locals 4

    const-string v0, "typeface"

    .line 90
    invoke-static {p0, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 92
    const-class v0, Lcom/mta/tehreer/graphics/TypefaceManager;

    monitor-enter v0

    .line 93
    :try_start_0
    sget-object v1, Lcom/mta/tehreer/graphics/TypefaceManager;->typefaces:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    if-ltz v1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const-string v3, "This typeface is not registered"

    .line 94
    invoke-static {v2, v3}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 96
    sget-object v2, Lcom/mta/tehreer/graphics/TypefaceManager;->typefaces:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 97
    sget-object v1, Lcom/mta/tehreer/graphics/TypefaceManager;->tags:Ljava/util/HashMap;

    iget-object v2, p0, Lcom/mta/tehreer/graphics/Typeface;->tag:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x0

    .line 98
    iput-object v1, p0, Lcom/mta/tehreer/graphics/Typeface;->tag:Ljava/lang/Object;

    .line 99
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
