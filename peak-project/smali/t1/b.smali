.class public final Lt1/b;
.super LP3/z0;
.source "SourceFile"


# instance fields
.field public final I:Ljava/lang/CharSequence;

.field public final J:Landroid/text/TextPaint;


# direct methods
.method public constructor <init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt1/b;->I:Ljava/lang/CharSequence;

    iput-object p2, p0, Lt1/b;->J:Landroid/text/TextPaint;

    return-void
.end method


# virtual methods
.method public final a(I)I
    .locals 3

    iget-object v0, p0, Lt1/b;->I:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    iget-object v2, p0, Lt1/b;->J:Landroid/text/TextPaint;

    invoke-static {v2, v0, v1, p1}, LW1/c;->u(Landroid/text/TextPaint;Ljava/lang/CharSequence;II)I

    move-result p1

    return p1
.end method

.method public final b(I)I
    .locals 3

    iget-object v0, p0, Lt1/b;->I:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    iget-object v2, p0, Lt1/b;->J:Landroid/text/TextPaint;

    invoke-static {v2, v0, v1, p1}, LW1/c;->b(Landroid/text/TextPaint;Ljava/lang/CharSequence;II)I

    move-result p1

    return p1
.end method
