.class public final synthetic LV2/W;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Ljava/lang/String;

.field public final synthetic J:Z

.field public final synthetic K:LK4/a;

.field public final synthetic L:LV2/L;

.field public final synthetic M:LD0/g;

.field public final synthetic N:I

.field public final synthetic O:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;ZLK4/a;LV2/L;LD0/g;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/W;->I:Ljava/lang/String;

    iput-boolean p2, p0, LV2/W;->J:Z

    iput-object p3, p0, LV2/W;->K:LK4/a;

    iput-object p4, p0, LV2/W;->L:LV2/L;

    iput-object p5, p0, LV2/W;->M:LD0/g;

    iput p6, p0, LV2/W;->N:I

    iput p7, p0, LV2/W;->O:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    move-object v5, p1

    check-cast v5, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LV2/W;->N:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v6

    iget-object v0, p0, LV2/W;->I:Ljava/lang/String;

    iget-object v2, p0, LV2/W;->K:LK4/a;

    iget-object v4, p0, LV2/W;->M:LD0/g;

    iget v7, p0, LV2/W;->O:I

    iget-boolean v1, p0, LV2/W;->J:Z

    iget-object v3, p0, LV2/W;->L:LV2/L;

    invoke-static/range {v0 .. v7}, LV2/g0;->e(Ljava/lang/String;ZLK4/a;LV2/L;LD0/g;Lv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
