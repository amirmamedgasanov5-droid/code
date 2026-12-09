.class public final LA0/q;
.super LA0/o;
.source "SourceFile"


# instance fields
.field public final L:LA0/g;


# direct methods
.method public constructor <init>(LA0/g;)V
    .locals 0

    invoke-direct {p0}, LA0/o;-><init>()V

    iput-object p1, p0, LA0/q;->L:LA0/g;

    return-void
.end method


# virtual methods
.method public final next()Ljava/lang/Object;
    .locals 4

    iget v0, p0, LA0/o;->K:I

    add-int/lit8 v1, v0, 0x2

    iput v1, p0, LA0/o;->K:I

    new-instance v1, LA0/b;

    iget-object v2, p0, LA0/o;->I:[Ljava/lang/Object;

    aget-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    aget-object v0, v2, v0

    iget-object v2, p0, LA0/q;->L:LA0/g;

    invoke-direct {v1, v2, v3, v0}, LA0/b;-><init>(LA0/g;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1
.end method
