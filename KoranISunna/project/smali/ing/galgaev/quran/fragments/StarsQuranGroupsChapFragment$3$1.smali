.class Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$3$1;
.super Ljava/lang/Object;
.source "StarsQuranGroupsChapFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$3;


# direct methods
.method constructor <init>(Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$3;)V
    .locals 0

    .line 259
    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$3$1;->this$1:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 262
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$3$1;->this$1:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$3;

    iget-object v0, v0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$3;->val$progress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 263
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$3$1;->this$1:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$3;

    iget-object v0, v0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$3;->this$0:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    invoke-static {v0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->access$000(Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;)V

    .line 264
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$3$1;->this$1:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$3;

    iget-object v0, v0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$3;->this$0:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    invoke-static {v0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->access$100(Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;)V

    return-void
.end method
