.class public abstract LK2/c;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/g0;

.field public static final b:Ljava/util/HashMap;

.field public static final c:Ljava/util/HashMap;

.field public static final d:LS4/i;

.field public static final e:LS4/i;

.field public static final f:LS4/i;

.field public static final g:LS4/i;

.field public static final h:LS4/i;

.field public static final i:LS4/i;

.field public static final j:LS4/i;

.field public static final k:LS4/i;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "en"

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    sput-object v0, LK2/c;->a:Lv0/g0;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, LK2/c;->b:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, LK2/c;->c:Ljava/util/HashMap;

    new-instance v0, LS4/i;

    const-string v1, "\\{(\\d+):([^}]*)\\}"

    invoke-direct {v0, v1}, LS4/i;-><init>(Ljava/lang/String;)V

    sput-object v0, LK2/c;->d:LS4/i;

    new-instance v0, LS4/i;

    const-string v1, "\\{(\\d+)~\\}"

    invoke-direct {v0, v1}, LS4/i;-><init>(Ljava/lang/String;)V

    sput-object v0, LK2/c;->e:LS4/i;

    new-instance v0, LS4/i;

    const-string v1, "\\{(\\d+)\\}"

    invoke-direct {v0, v1}, LS4/i;-><init>(Ljava/lang/String;)V

    sput-object v0, LK2/c;->f:LS4/i;

    new-instance v0, LS4/i;

    const-string v1, "(?<![A-Za-z])kg(?![A-Za-z])"

    invoke-direct {v0, v1}, LS4/i;-><init>(Ljava/lang/String;)V

    sput-object v0, LK2/c;->g:LS4/i;

    new-instance v0, LS4/i;

    const-string v1, "(?<![A-Za-z])lb(?![A-Za-z])"

    invoke-direct {v0, v1}, LS4/i;-><init>(Ljava/lang/String;)V

    sput-object v0, LK2/c;->h:LS4/i;

    new-instance v0, LS4/i;

    const-string v1, "(?<=\\d)(?=(?:kg|lb)(?![A-Za-z]))"

    invoke-direct {v0, v1}, LS4/i;-><init>(Ljava/lang/String;)V

    sput-object v0, LK2/c;->i:LS4/i;

    new-instance v0, LS4/i;

    const-string v1, "\\bpts\\b"

    invoke-direct {v0, v1}, LS4/i;-><init>(Ljava/lang/String;)V

    sput-object v0, LK2/c;->j:LS4/i;

    new-instance v0, LS4/i;

    const-string v1, "(?<=\\d)\\s?t\\b"

    invoke-direct {v0, v1}, LS4/i;-><init>(Ljava/lang/String;)V

    sput-object v0, LK2/c;->k:LS4/i;

    return-void
.end method

.method public static a(Ljava/lang/String;)Ljava/util/Map;
    .locals 6

    sget-object v0, LK2/c;->b:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_3

    const-string v1, "ru"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, LK2/e;->a:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    sget-object v1, LK2/d;->a:Ljava/lang/Object;

    :goto_0
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const/16 v5, 0x7b

    invoke-static {v4, v5}, LS4/j;->k(Ljava/lang/CharSequence;C)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    invoke-virtual {v0, p0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, v2

    :cond_3
    check-cast v1, Ljava/util/Map;

    return-object v1
.end method

.method public static b(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, LK2/c;->a:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "user"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "getSharedPreferences(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "lang"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static c(Ljava/lang/String;)Ljava/lang/String;
    .locals 16

    move-object/from16 v0, p0

    const-string v1, "s"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, LK2/c;->a:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "lang"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "en"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_13

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_9

    :cond_0
    invoke-static/range {p0 .. p0}, LS4/j;->r(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_9

    :cond_1
    invoke-static/range {p0 .. p0}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    const/4 v4, 0x0

    invoke-static {v3, v0, v2, v4}, LS4/j;->o(ILjava/lang/CharSequence;Ljava/lang/String;Z)I

    move-result v3

    invoke-virtual {v0, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const-string v5, "substring(...)"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    add-int/2addr v7, v6

    invoke-virtual {v0, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v5}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, LK2/c;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const-string v7, "ru"

    if-eqz v6, :cond_2

    move-object v2, v6

    goto/16 :goto_7

    :cond_2
    sget-object v6, LK2/c;->c:Ljava/util/HashMap;

    invoke-virtual {v6, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_a

    invoke-virtual {v1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    sget-object v8, LK2/e;->a:Ljava/lang/Object;

    goto :goto_0

    :cond_3
    sget-object v8, LK2/d;->a:Ljava/lang/Object;

    :goto_0
    new-instance v9, Ljava/util/LinkedHashMap;

    invoke-direct {v9}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {v8}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_4
    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    const/16 v12, 0x7b

    invoke-static {v11, v12}, LS4/j;->k(Ljava/lang/CharSequence;C)Z

    move-result v11

    if-eqz v11, :cond_4

    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9, v11, v10}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_5
    new-instance v8, Ljava/util/ArrayList;

    invoke-interface {v9}, Ljava/util/Map;->size()I

    move-result v10

    invoke-direct {v8, v10}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v9}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_9

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    new-instance v12, LK2/b;

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "^"

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move v14, v4

    :goto_3
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v15

    if-ge v14, v15, :cond_8

    const-string v15, "{#}"

    invoke-virtual {v11, v15, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v15

    if-eqz v15, :cond_6

    const-string v15, "(\\d+(?:[.,]\\d+)?)"

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v14, v14, 0x3

    goto :goto_3

    :cond_6
    const-string v15, "{}"

    invoke-virtual {v11, v15, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v15

    if-eqz v15, :cond_7

    const-string v15, "(.+)"

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v14, v14, 0x2

    goto :goto_3

    :cond_7
    invoke-virtual {v11, v14}, Ljava/lang/String;->charAt(I)C

    move-result v15

    invoke-static {v15}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v15

    const-string v4, "literal"

    invoke-static {v15, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v15}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v15, "quote(...)"

    invoke-static {v4, v15}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v14, v14, 0x1

    const/4 v4, 0x0

    goto :goto_3

    :cond_8
    new-instance v4, LS4/i;

    const-string v11, "$"

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v13, "toString(...)"

    invoke-static {v11, v13}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v4, v11}, LS4/i;-><init>(Ljava/lang/String;)V

    invoke-direct {v12, v4, v10}, LK2/b;-><init>(LS4/i;Ljava/lang/String;)V

    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x0

    goto :goto_2

    :cond_9
    new-instance v4, LJ2/f;

    const/4 v9, 0x1

    invoke-direct {v4, v9}, LJ2/f;-><init>(I)V

    invoke-static {v8, v4}, Ly4/l;->I(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v8

    invoke-virtual {v6, v1, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a
    check-cast v8, Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eqz v6, :cond_d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LK2/b;

    iget-object v10, v6, LK2/b;->a:LS4/i;

    iget-object v10, v10, LS4/i;->I:Ljava/util/regex/Pattern;

    invoke-virtual {v10, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    const-string v11, "matcher(...)"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/util/regex/Matcher;->matches()Z

    move-result v11

    if-nez v11, :cond_b

    goto :goto_5

    :cond_b
    new-instance v9, LS4/f;

    invoke-direct {v9, v10, v2}, LS4/f;-><init>(Ljava/util/regex/Matcher;Ljava/lang/String;)V

    :goto_5
    if-nez v9, :cond_c

    goto :goto_4

    :cond_c
    invoke-virtual {v9}, LS4/f;->a()Ljava/util/List;

    move-result-object v2

    invoke-static {v8, v2}, Ly4/l;->p(ILjava/util/List;)Ljava/util/List;

    move-result-object v2

    new-instance v4, LK2/a;

    const/4 v5, 0x0

    invoke-direct {v4, v2, v1, v5}, LK2/a;-><init>(Ljava/util/List;Ljava/lang/String;I)V

    sget-object v5, LK2/c;->d:LS4/i;

    iget-object v6, v6, LK2/b;->b:Ljava/lang/String;

    invoke-virtual {v5, v6, v4}, LS4/i;->b(Ljava/lang/String;LK4/c;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, LK2/a;

    const/4 v6, 0x1

    invoke-direct {v5, v2, v1, v6}, LK2/a;-><init>(Ljava/util/List;Ljava/lang/String;I)V

    sget-object v6, LK2/c;->e:LS4/i;

    invoke-virtual {v6, v4, v5}, LS4/i;->b(Ljava/lang/String;LK4/c;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, LE0/e;

    const/4 v6, 0x2

    invoke-direct {v5, v6, v2}, LE0/e;-><init>(ILjava/lang/Object;)V

    sget-object v2, LK2/c;->f:LS4/i;

    invoke-virtual {v2, v4, v5}, LS4/i;->b(Ljava/lang/String;LK4/c;)Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_7

    :cond_d
    invoke-virtual {v1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11

    sget-object v4, LY2/e;->b:Lx4/k;

    invoke-virtual {v4}, Lx4/k;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "toLowerCase(...)"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v4, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_10

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_e

    move-object v10, v9

    const/4 v9, 0x0

    goto :goto_6

    :cond_e
    const/4 v9, 0x0

    invoke-virtual {v2, v9}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-static {v10}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v10

    :goto_6
    if-eqz v10, :cond_f

    invoke-virtual {v10}, Ljava/lang/Character;->charValue()C

    move-result v10

    invoke-static {v10}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v10

    if-ne v10, v8, :cond_f

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_f

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v9

    const-string v12, "null cannot be cast to non-null type java.lang.String"

    invoke-static {v9, v12}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v11}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_f
    move-object v9, v4

    :cond_10
    if-eqz v9, :cond_11

    move-object v2, v9

    :cond_11
    :goto_7
    sget-object v4, LK2/c;->i:LS4/i;

    const-string v5, " "

    invoke-virtual {v4, v2, v5}, LS4/i;->c(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    sget-object v4, LK2/c;->k:LS4/i;

    sget-object v5, LK2/c;->j:LS4/i;

    sget-object v6, LK2/c;->h:LS4/i;

    sget-object v7, LK2/c;->g:LS4/i;

    if-eqz v1, :cond_12

    const-string v1, "\u043a\u0433"

    invoke-virtual {v7, v2, v1}, LS4/i;->c(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "lb"

    invoke-virtual {v6, v1, v2}, LS4/i;->c(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u043e\u0447\u043a."

    invoke-virtual {v5, v1, v2}, LS4/i;->c(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, " \u0442"

    invoke-virtual {v4, v1, v2}, LS4/i;->c(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_8

    :cond_12
    const-string v1, "kq"

    invoke-virtual {v7, v2, v1}, LS4/i;->c(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "funt"

    invoke-virtual {v6, v1, v2}, LS4/i;->c(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "xal"

    invoke-virtual {v5, v1, v2}, LS4/i;->c(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, " t"

    invoke-virtual {v4, v1, v2}, LS4/i;->c(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_8
    invoke-static {v3, v1, v0}, LA/f;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_13
    :goto_9
    return-object v0
.end method
