.class public Lio/apptik/widget/MultiSlider$Thumb;
.super Ljava/lang/Object;
.source "MultiSlider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/apptik/widget/MultiSlider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Thumb"
.end annotation


# instance fields
.field private isEnabled:Z

.field private isInvisible:Z

.field max:I

.field min:I

.field range:Landroid/graphics/drawable/Drawable;

.field tag:Ljava/lang/String;

.field final synthetic this$0:Lio/apptik/widget/MultiSlider;

.field thumb:Landroid/graphics/drawable/Drawable;

.field thumbOffset:I

.field value:I


# direct methods
.method public constructor <init>(Lio/apptik/widget/MultiSlider;)V
    .locals 1

    .line 179
    iput-object p1, p0, Lio/apptik/widget/MultiSlider$Thumb;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "thumb"

    .line 165
    iput-object v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->tag:Ljava/lang/String;

    const/4 v0, 0x0

    .line 174
    iput-boolean v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->isInvisible:Z

    const/4 v0, 0x1

    .line 177
    iput-boolean v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->isEnabled:Z

    .line 180
    invoke-static {p1}, Lio/apptik/widget/MultiSlider;->access$000(Lio/apptik/widget/MultiSlider;)I

    move-result v0

    iput v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->min:I

    .line 181
    invoke-static {p1}, Lio/apptik/widget/MultiSlider;->access$100(Lio/apptik/widget/MultiSlider;)I

    move-result p1

    iput p1, p0, Lio/apptik/widget/MultiSlider$Thumb;->max:I

    .line 182
    iget p1, p0, Lio/apptik/widget/MultiSlider$Thumb;->max:I

    iput p1, p0, Lio/apptik/widget/MultiSlider$Thumb;->value:I

    return-void
.end method


# virtual methods
.method public getMax()I
    .locals 1

    .line 285
    iget v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->max:I

    return v0
.end method

.method public getMin()I
    .locals 1

    .line 257
    iget v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->min:I

    return v0
.end method

.method public getPossibleMax()I
    .locals 3

    .line 248
    iget v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->max:I

    .line 249
    iget-object v1, p0, Lio/apptik/widget/MultiSlider$Thumb;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-static {v1}, Lio/apptik/widget/MultiSlider;->access$200(Lio/apptik/widget/MultiSlider;)Ljava/util/LinkedList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Lio/apptik/widget/MultiSlider$Thumb;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-static {v2}, Lio/apptik/widget/MultiSlider;->access$200(Lio/apptik/widget/MultiSlider;)Ljava/util/LinkedList;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/util/LinkedList;->indexOf(Ljava/lang/Object;)I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lio/apptik/widget/MultiSlider$Thumb;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-static {v2}, Lio/apptik/widget/MultiSlider;->access$300(Lio/apptik/widget/MultiSlider;)I

    move-result v2

    mul-int v1, v1, v2

    sub-int/2addr v0, v1

    return v0
.end method

.method public getPossibleMin()I
    .locals 3

    .line 239
    iget v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->min:I

    .line 240
    iget-object v1, p0, Lio/apptik/widget/MultiSlider$Thumb;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-static {v1}, Lio/apptik/widget/MultiSlider;->access$200(Lio/apptik/widget/MultiSlider;)Ljava/util/LinkedList;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/LinkedList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    iget-object v2, p0, Lio/apptik/widget/MultiSlider$Thumb;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-static {v2}, Lio/apptik/widget/MultiSlider;->access$300(Lio/apptik/widget/MultiSlider;)I

    move-result v2

    mul-int v1, v1, v2

    add-int/2addr v0, v1

    return v0
.end method

.method public getRange()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 189
    iget-object v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->range:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getTag()Ljava/lang/String;
    .locals 1

    .line 332
    iget-object v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->tag:Ljava/lang/String;

    return-object v0
.end method

.method public getThumb()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 344
    iget-object v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->thumb:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getThumbOffset()I
    .locals 1

    .line 360
    iget v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->thumbOffset:I

    return v0
.end method

.method public getValue()I
    .locals 1

    .line 313
    iget v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->value:I

    return v0
.end method

.method public isEnabled()Z
    .locals 1

    .line 204
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider$Thumb;->isInvisibleThumb()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->isEnabled:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isInvisibleThumb()Z
    .locals 1

    .line 223
    iget-boolean v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->isInvisible:Z

    return v0
.end method

.method public setEnabled(Z)Lio/apptik/widget/MultiSlider$Thumb;
    .locals 3

    .line 208
    iput-boolean p1, p0, Lio/apptik/widget/MultiSlider$Thumb;->isEnabled:Z

    .line 209
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 210
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider$Thumb;->isEnabled()Z

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    .line 211
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    new-array v1, v1, [I

    const v2, 0x101009e

    aput v2, v1, v0

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    goto :goto_0

    .line 213
    :cond_0
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    new-array v1, v1, [I

    const v2, -0x101009e

    aput v2, v1, v0

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :cond_1
    :goto_0
    return-object p0
.end method

.method public setInvisibleThumb(Z)V
    .locals 0

    .line 232
    iput-boolean p1, p0, Lio/apptik/widget/MultiSlider$Thumb;->isInvisible:Z

    return-void
.end method

.method public setMax(I)Lio/apptik/widget/MultiSlider$Thumb;
    .locals 1

    .line 293
    iget v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->min:I

    if-ge p1, v0, :cond_0

    move p1, v0

    .line 296
    :cond_0
    iget-object v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-static {v0}, Lio/apptik/widget/MultiSlider;->access$100(Lio/apptik/widget/MultiSlider;)I

    move-result v0

    if-le p1, v0, :cond_1

    .line 297
    iget-object p1, p0, Lio/apptik/widget/MultiSlider$Thumb;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-static {p1}, Lio/apptik/widget/MultiSlider;->access$100(Lio/apptik/widget/MultiSlider;)I

    move-result p1

    .line 299
    :cond_1
    iget v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->max:I

    if-eq v0, p1, :cond_2

    .line 300
    iput p1, p0, Lio/apptik/widget/MultiSlider$Thumb;->max:I

    .line 301
    iget p1, p0, Lio/apptik/widget/MultiSlider$Thumb;->value:I

    iget v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->max:I

    if-le p1, v0, :cond_2

    .line 302
    iput v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->value:I

    .line 303
    iget-object p1, p0, Lio/apptik/widget/MultiSlider$Thumb;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider;->invalidate()V

    :cond_2
    return-object p0
.end method

.method public setMin(I)Lio/apptik/widget/MultiSlider$Thumb;
    .locals 1

    .line 265
    iget v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->max:I

    if-le p1, v0, :cond_0

    move p1, v0

    .line 268
    :cond_0
    iget-object v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-static {v0}, Lio/apptik/widget/MultiSlider;->access$000(Lio/apptik/widget/MultiSlider;)I

    move-result v0

    if-ge p1, v0, :cond_1

    .line 269
    iget-object p1, p0, Lio/apptik/widget/MultiSlider$Thumb;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-static {p1}, Lio/apptik/widget/MultiSlider;->access$000(Lio/apptik/widget/MultiSlider;)I

    move-result p1

    .line 271
    :cond_1
    iget v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->min:I

    if-eq v0, p1, :cond_2

    .line 272
    iput p1, p0, Lio/apptik/widget/MultiSlider$Thumb;->min:I

    .line 273
    iget p1, p0, Lio/apptik/widget/MultiSlider$Thumb;->value:I

    iget v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->min:I

    if-ge p1, v0, :cond_2

    .line 274
    iput v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->value:I

    .line 275
    iget-object p1, p0, Lio/apptik/widget/MultiSlider$Thumb;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider;->invalidate()V

    :cond_2
    return-object p0
.end method

.method public final setRange(Landroid/graphics/drawable/Drawable;)Lio/apptik/widget/MultiSlider$Thumb;
    .locals 0

    .line 199
    iput-object p1, p0, Lio/apptik/widget/MultiSlider$Thumb;->range:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public setTag(Ljava/lang/String;)Lio/apptik/widget/MultiSlider$Thumb;
    .locals 0

    .line 336
    iput-object p1, p0, Lio/apptik/widget/MultiSlider$Thumb;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public setThumb(Landroid/graphics/drawable/Drawable;)Lio/apptik/widget/MultiSlider$Thumb;
    .locals 0

    .line 352
    iput-object p1, p0, Lio/apptik/widget/MultiSlider$Thumb;->thumb:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public setThumbOffset(I)Lio/apptik/widget/MultiSlider$Thumb;
    .locals 0

    .line 368
    iput p1, p0, Lio/apptik/widget/MultiSlider$Thumb;->thumbOffset:I

    return-object p0
.end method

.method public setValue(I)Lio/apptik/widget/MultiSlider$Thumb;
    .locals 2

    .line 323
    iget-object v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->this$0:Lio/apptik/widget/MultiSlider;

    invoke-static {v0}, Lio/apptik/widget/MultiSlider;->access$200(Lio/apptik/widget/MultiSlider;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 324
    iget-object v0, p0, Lio/apptik/widget/MultiSlider$Thumb;->this$0:Lio/apptik/widget/MultiSlider;

    const/4 v1, 0x0

    invoke-static {v0, p0, p1, v1}, Lio/apptik/widget/MultiSlider;->access$400(Lio/apptik/widget/MultiSlider;Lio/apptik/widget/MultiSlider$Thumb;IZ)V

    goto :goto_0

    .line 326
    :cond_0
    iput p1, p0, Lio/apptik/widget/MultiSlider$Thumb;->value:I

    :goto_0
    return-object p0
.end method
