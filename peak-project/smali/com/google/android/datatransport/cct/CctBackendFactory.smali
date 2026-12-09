.class public Lcom/google/android/datatransport/cct/CctBackendFactory;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public create(Le3/c;)Le3/g;
    .locals 3

    new-instance v0, Lb3/d;

    check-cast p1, Le3/b;

    iget-object v1, p1, Le3/b;->a:Landroid/content/Context;

    iget-object v2, p1, Le3/b;->b:Ll3/a;

    iget-object p1, p1, Le3/b;->c:Ll3/a;

    invoke-direct {v0, v1, v2, p1}, Lb3/d;-><init>(Landroid/content/Context;Ll3/a;Ll3/a;)V

    return-object v0
.end method
