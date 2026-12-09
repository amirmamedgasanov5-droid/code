.class Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4$1;
.super Ljava/lang/Object;
.source "StarsQuranGroupsChapFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4;


# direct methods
.method constructor <init>(Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4;)V
    .locals 0

    .line 294
    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4$1;->this$1:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 297
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4$1;->this$1:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4;

    iget-object v0, v0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4;->val$progr:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 298
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4$1;->this$1:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4;

    iget-object v0, v0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4;->this$0:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    invoke-static {v0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->access$000(Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;)V

    .line 299
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4$1;->this$1:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4;

    iget-object v0, v0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4;->this$0:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    invoke-static {v0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->access$100(Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;)V

    return-void
.end method
