.class public final Lm4/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(LP3/h8;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lm4/d;->a:Ljava/util/ArrayList;

    .line 2
    iget-object v1, p1, LP3/h8;->I:Ljava/lang/String;

    .line 3
    iput-object v1, p0, Lm4/d;->b:Ljava/lang/String;

    .line 4
    new-instance v1, Lg4/a;

    const/16 v2, 0xf

    .line 5
    invoke-direct {v1, v2}, Lg4/a;-><init>(I)V

    .line 6
    iget-object p1, p1, LP3/h8;->J:Ljava/util/ArrayList;

    invoke-static {p1, v1}, LO3/s3;->a(Ljava/util/List;LP3/S7;)Ljava/util/AbstractList;

    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;LP3/B;)V
    .locals 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lm4/d;->a:Ljava/util/ArrayList;

    .line 9
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iput-object p1, p0, Lm4/d;->b:Ljava/lang/String;

    return-void
.end method
