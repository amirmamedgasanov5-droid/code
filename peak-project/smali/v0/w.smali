.class public final Lv0/w;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lv0/t;


# direct methods
.method public constructor <init>(Lv0/t;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv0/w;->a:Lv0/t;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    instance-of v0, p1, Lv0/w;

    if-eqz v0, :cond_0

    check-cast p1, Lv0/w;

    iget-object p1, p1, Lv0/w;->a:Lv0/t;

    iget-object v0, p0, Lv0/w;->a:Lv0/t;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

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

    iget-object v0, p0, Lv0/w;->a:Lv0/t;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    return v0
.end method
