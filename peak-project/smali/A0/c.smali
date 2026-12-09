.class public LA0/c;
.super Ly4/e;
.source "SourceFile"


# static fields
.field public static final K:LA0/c;


# instance fields
.field public final I:LA0/n;

.field public final J:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, LA0/c;

    sget-object v1, LA0/n;->e:LA0/n;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, LA0/c;-><init>(LA0/n;I)V

    sput-object v0, LA0/c;->K:LA0/c;

    return-void
.end method

.method public constructor <init>(LA0/n;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LA0/c;->I:LA0/n;

    iput p2, p0, LA0/c;->J:I

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;LB0/a;)LA0/c;
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    iget-object v2, p0, LA0/c;->I:LA0/n;

    invoke-virtual {v2, p1, v1, p2, v0}, LA0/n;->u(Ljava/lang/Object;ILjava/lang/Object;I)LA0/m;

    move-result-object p1

    if-nez p1, :cond_1

    return-object p0

    :cond_1
    new-instance p2, LA0/c;

    iget-object v0, p1, LA0/m;->b:Ljava/lang/Object;

    check-cast v0, LA0/n;

    iget v1, p0, LA0/c;->J:I

    iget p1, p1, LA0/m;->a:I

    add-int/2addr v1, p1

    invoke-direct {p2, v0, v1}, LA0/c;-><init>(LA0/n;I)V

    return-object p2
.end method

.method public containsKey(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    iget-object v2, p0, LA0/c;->I:LA0/n;

    invoke-virtual {v2, v1, v0, p1}, LA0/n;->d(IILjava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    iget-object v2, p0, LA0/c;->I:LA0/n;

    invoke-virtual {v2, v1, v0, p1}, LA0/n;->g(IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
