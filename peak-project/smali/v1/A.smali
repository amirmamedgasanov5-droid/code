.class public final Lv1/A;
.super Lv1/G;
.source "SourceFile"


# instance fields
.field public final L:Ljava/lang/String;

.field public final M:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv1/A;->L:Ljava/lang/String;

    iput-object p2, p0, Lv1/A;->M:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lv1/A;->M:Ljava/lang/String;

    return-object v0
.end method
