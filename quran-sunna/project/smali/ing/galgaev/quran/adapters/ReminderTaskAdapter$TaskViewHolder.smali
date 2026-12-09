.class public Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "ReminderTaskAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/ReminderTaskAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "TaskViewHolder"
.end annotation


# instance fields
.field protected date:Landroid/widget/TextView;

.field protected priority:Landroid/widget/ImageView;

.field final synthetic this$0:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

.field protected title:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/adapters/ReminderTaskAdapter;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;)V
    .locals 0

    .line 150
    iput-object p1, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->this$0:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    .line 151
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 152
    iput-object p3, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->title:Landroid/widget/TextView;

    .line 153
    iput-object p4, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->date:Landroid/widget/TextView;

    .line 154
    iput-object p5, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->priority:Landroid/widget/ImageView;

    return-void
.end method
