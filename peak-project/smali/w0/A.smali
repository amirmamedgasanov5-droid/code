.class public final Lw0/A;
.super Lw0/J;
.source "SourceFile"


# static fields
.field public static final c:Lw0/A;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lw0/A;

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-direct {v0, v1, v1, v2}, Lw0/J;-><init>(III)V

    sput-object v0, Lw0/A;->c:Lw0/A;

    return-void
.end method


# virtual methods
.method public final a(Lq0/t;Lv0/c;Lv0/F0;LD0/n;Lw0/K;)V
    .locals 0

    iget p1, p3, Lv0/F0;->n:I

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "Cannot reset when inserting"

    invoke-static {p1}, Lv0/s;->c(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {p3}, Lv0/F0;->F()V

    const/4 p1, 0x0

    iput p1, p3, Lv0/F0;->t:I

    invoke-virtual {p3}, Lv0/F0;->o()I

    move-result p2

    iget p4, p3, Lv0/F0;->h:I

    sub-int/2addr p2, p4

    iput p2, p3, Lv0/F0;->u:I

    iput p1, p3, Lv0/F0;->i:I

    iput p1, p3, Lv0/F0;->j:I

    iput p1, p3, Lv0/F0;->o:I

    return-void
.end method
