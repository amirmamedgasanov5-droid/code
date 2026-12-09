.class public final synthetic LS4/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:LS4/i;

.field public final synthetic J:Ljava/lang/String;

.field public final synthetic K:I


# direct methods
.method public synthetic constructor <init>(LS4/i;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LS4/g;->I:LS4/i;

    iput-object p2, p0, LS4/g;->J:Ljava/lang/String;

    iput p3, p0, LS4/g;->K:I

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, LS4/g;->I:LS4/i;

    iget-object v1, p0, LS4/g;->J:Ljava/lang/String;

    iget-object v0, v0, LS4/i;->I:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    const-string v2, "matcher(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iget v2, p0, LS4/g;->K:I

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->find(I)Z

    move-result v2

    if-nez v2, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    new-instance v2, LS4/f;

    invoke-direct {v2, v0, v1}, LS4/f;-><init>(Ljava/util/regex/Matcher;Ljava/lang/String;)V

    move-object v0, v2

    :goto_0
    return-object v0
.end method
