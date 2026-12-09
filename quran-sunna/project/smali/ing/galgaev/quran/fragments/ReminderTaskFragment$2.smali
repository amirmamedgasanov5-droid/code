.class Ling/galgaev/quran/fragments/ReminderTaskFragment$2;
.super Ljava/lang/Object;
.source "ReminderTaskFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/fragments/ReminderTaskFragment;->removeTaskDialog(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/fragments/ReminderTaskFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/fragments/ReminderTaskFragment;)V
    .locals 0

    .line 112
    iput-object p1, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment$2;->this$0:Ling/galgaev/quran/fragments/ReminderTaskFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 115
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    return-void
.end method
