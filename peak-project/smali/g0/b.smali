.class public abstract Lg0/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lf0/i0;

.field public static final b:Lg0/a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lf0/i0;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lf0/i0;-><init>(I)V

    sput-object v0, Lg0/b;->a:Lf0/i0;

    new-instance v0, Lg0/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lg0/b;->b:Lg0/a;

    return-void
.end method

.method public static final a(Lh0/a;Landroid/content/Context;ZLjava/lang/String;J)V
    .locals 18

    move-object/from16 v0, p0

    invoke-static/range {p4 .. p5}, Lr1/M;->c(J)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    sget-object v2, Lg0/b;->a:Lf0/i0;

    move-object/from16 v10, p1

    invoke-virtual {v2, v10}, Lf0/i0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    return-void

    :cond_1
    sget-object v11, Li0/f;->b:Li0/f;

    iget-object v3, v0, Lh0/a;->a:LO/H;

    invoke-virtual {v3, v11}, LO/H;->a(Ljava/lang/Object;)V

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v12

    const/4 v13, 0x0

    move v14, v13

    :goto_0
    iget-object v15, v0, Lh0/a;->a:LO/H;

    if-ge v14, v12, :cond_2

    invoke-interface {v2, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Landroid/content/pm/ResolveInfo;

    new-instance v8, Li0/a;

    invoke-direct {v8, v14}, Li0/a;-><init>(I)V

    invoke-virtual {v5, v1}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v7, Lg0/c;

    move-object v3, v7

    move-object/from16 v4, p1

    move/from16 v6, p2

    move-object v0, v7

    move-object/from16 v7, p3

    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move-object v1, v8

    move-object v2, v9

    move-wide/from16 v8, p4

    invoke-direct/range {v3 .. v9}, Lg0/c;-><init>(Landroid/content/Context;Landroid/content/pm/ResolveInfo;ZLjava/lang/String;J)V

    new-instance v3, Li0/d;

    invoke-direct {v3, v1, v2, v13, v0}, Li0/d;-><init>(Ljava/lang/Object;Ljava/lang/String;ILK4/c;)V

    invoke-virtual {v15, v3}, LO/H;->a(Ljava/lang/Object;)V

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v16

    move-object/from16 v2, v17

    goto :goto_0

    :cond_2
    invoke-virtual {v15, v11}, LO/H;->a(Ljava/lang/Object;)V

    :cond_3
    :goto_1
    return-void
.end method
