.class public final synthetic LV2/d1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Ljava/lang/String;

.field public final synthetic J:J

.field public final synthetic K:J

.field public final synthetic L:LK4/a;

.field public final synthetic M:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;JJLK4/a;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/d1;->I:Ljava/lang/String;

    iput-wide p2, p0, LV2/d1;->J:J

    iput-wide p4, p0, LV2/d1;->K:J

    iput-object p6, p0, LV2/d1;->L:LK4/a;

    iput p7, p0, LV2/d1;->M:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    move-object v6, p1

    check-cast v6, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p1, p0, LV2/d1;->M:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v7

    iget-object v0, p0, LV2/d1;->I:Ljava/lang/String;

    iget-wide v1, p0, LV2/d1;->J:J

    iget-wide v3, p0, LV2/d1;->K:J

    iget-object v5, p0, LV2/d1;->L:LK4/a;

    invoke-static/range {v0 .. v7}, LV2/s1;->a(Ljava/lang/String;JJLK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
