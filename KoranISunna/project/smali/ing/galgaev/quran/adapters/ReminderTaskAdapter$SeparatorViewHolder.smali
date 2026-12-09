.class public Ling/galgaev/quran/adapters/ReminderTaskAdapter$SeparatorViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "ReminderTaskAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/ReminderTaskAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "SeparatorViewHolder"
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

.field protected type:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/adapters/ReminderTaskAdapter;Landroid/view/View;Landroid/widget/TextView;)V
    .locals 0

    .line 162
    iput-object p1, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter$SeparatorViewHolder;->this$0:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    .line 163
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 164
    iput-object p3, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter$SeparatorViewHolder;->type:Landroid/widget/TextView;

    return-void
.end method
