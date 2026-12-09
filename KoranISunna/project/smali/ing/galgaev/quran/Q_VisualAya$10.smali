.class Ling/galgaev/quran/Q_VisualAya$10;
.super Ljava/lang/Object;
.source "Q_VisualAya.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_VisualAya;->ShowDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_VisualAya;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_VisualAya;)V
    .locals 0

    .line 1146
    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya$10;->this$0:Ling/galgaev/quran/Q_VisualAya;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1148
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
