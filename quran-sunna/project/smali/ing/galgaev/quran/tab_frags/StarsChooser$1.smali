.class Ling/galgaev/quran/tab_frags/StarsChooser$1;
.super Ljava/lang/Object;
.source "StarsChooser.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/tab_frags/StarsChooser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/tab_frags/StarsChooser;


# direct methods
.method constructor <init>(Ling/galgaev/quran/tab_frags/StarsChooser;)V
    .locals 0

    .line 146
    iput-object p1, p0, Ling/galgaev/quran/tab_frags/StarsChooser$1;->this$0:Ling/galgaev/quran/tab_frags/StarsChooser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 150
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser$1;->this$0:Ling/galgaev/quran/tab_frags/StarsChooser;

    invoke-virtual {v0}, Ling/galgaev/quran/tab_frags/StarsChooser;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/tab_frags/StarsChooser;->access$002(Ling/galgaev/quran/tab_frags/StarsChooser;Landroidx/fragment/app/FragmentTransaction;)Landroidx/fragment/app/FragmentTransaction;

    .line 151
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/StarsChooser$1;->this$0:Ling/galgaev/quran/tab_frags/StarsChooser;

    invoke-static {v0}, Ling/galgaev/quran/tab_frags/StarsChooser;->access$100(Ling/galgaev/quran/tab_frags/StarsChooser;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 153
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const-string v1, "starsLastMenuInBox"

    const v2, 0x7f0900f5

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 157
    :pswitch_0
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/StarsChooser$1;->this$0:Ling/galgaev/quran/tab_frags/StarsChooser;

    invoke-static {p1}, Ling/galgaev/quran/tab_frags/StarsChooser;->access$200(Ling/galgaev/quran/tab_frags/StarsChooser;)V

    .line 162
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/StarsChooser$1;->this$0:Ling/galgaev/quran/tab_frags/StarsChooser;

    invoke-static {p1}, Ling/galgaev/quran/tab_frags/StarsChooser;->access$000(Ling/galgaev/quran/tab_frags/StarsChooser;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    iget-object v3, p0, Ling/galgaev/quran/tab_frags/StarsChooser$1;->this$0:Ling/galgaev/quran/tab_frags/StarsChooser;

    iget-object v3, v3, Ling/galgaev/quran/tab_frags/StarsChooser;->fragStarsQGroups:Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    invoke-virtual {p1, v2, v3}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    const/4 p1, 0x1

    .line 163
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 168
    :pswitch_1
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/StarsChooser$1;->this$0:Ling/galgaev/quran/tab_frags/StarsChooser;

    invoke-static {p1}, Ling/galgaev/quran/tab_frags/StarsChooser;->access$300(Ling/galgaev/quran/tab_frags/StarsChooser;)V

    .line 170
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/StarsChooser$1;->this$0:Ling/galgaev/quran/tab_frags/StarsChooser;

    invoke-static {p1}, Ling/galgaev/quran/tab_frags/StarsChooser;->access$000(Ling/galgaev/quran/tab_frags/StarsChooser;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    iget-object v3, p0, Ling/galgaev/quran/tab_frags/StarsChooser$1;->this$0:Ling/galgaev/quran/tab_frags/StarsChooser;

    invoke-static {v3}, Ling/galgaev/quran/tab_frags/StarsChooser;->access$400(Ling/galgaev/quran/tab_frags/StarsChooser;)Ling/galgaev/quran/fragments/StarsKrepostFragment;

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    const/4 p1, 0x2

    .line 171
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 176
    :pswitch_2
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/StarsChooser$1;->this$0:Ling/galgaev/quran/tab_frags/StarsChooser;

    invoke-static {p1}, Ling/galgaev/quran/tab_frags/StarsChooser;->access$500(Ling/galgaev/quran/tab_frags/StarsChooser;)V

    .line 178
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/StarsChooser$1;->this$0:Ling/galgaev/quran/tab_frags/StarsChooser;

    invoke-static {p1}, Ling/galgaev/quran/tab_frags/StarsChooser;->access$000(Ling/galgaev/quran/tab_frags/StarsChooser;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    iget-object v3, p0, Ling/galgaev/quran/tab_frags/StarsChooser$1;->this$0:Ling/galgaev/quran/tab_frags/StarsChooser;

    invoke-static {v3}, Ling/galgaev/quran/tab_frags/StarsChooser;->access$600(Ling/galgaev/quran/tab_frags/StarsChooser;)Ling/galgaev/quran/fragments/StarsNamesFragment;

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    const/4 p1, 0x3

    .line 179
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 184
    :pswitch_3
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/StarsChooser$1;->this$0:Ling/galgaev/quran/tab_frags/StarsChooser;

    invoke-static {p1}, Ling/galgaev/quran/tab_frags/StarsChooser;->access$700(Ling/galgaev/quran/tab_frags/StarsChooser;)V

    .line 186
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/StarsChooser$1;->this$0:Ling/galgaev/quran/tab_frags/StarsChooser;

    invoke-static {p1}, Ling/galgaev/quran/tab_frags/StarsChooser;->access$000(Ling/galgaev/quran/tab_frags/StarsChooser;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    iget-object v3, p0, Ling/galgaev/quran/tab_frags/StarsChooser$1;->this$0:Ling/galgaev/quran/tab_frags/StarsChooser;

    invoke-static {v3}, Ling/galgaev/quran/tab_frags/StarsChooser;->access$800(Ling/galgaev/quran/tab_frags/StarsChooser;)Ling/galgaev/quran/fragments/StarsHadisiFragment;

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    const/4 p1, 0x4

    .line 187
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 206
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/StarsChooser$1;->this$0:Ling/galgaev/quran/tab_frags/StarsChooser;

    invoke-static {p1}, Ling/galgaev/quran/tab_frags/StarsChooser;->access$000(Ling/galgaev/quran/tab_frags/StarsChooser;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    .line 207
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void

    :pswitch_data_0
    .packed-switch 0x7f09007b
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
