.class Ldev/android/dynamicisland/island/source/OutputSource$2;
.super Landroid/media/MediaRouter2$RouteCallback;
.source "OutputSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/android/dynamicisland/island/source/OutputSource;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/android/dynamicisland/island/source/OutputSource;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/source/OutputSource;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 87
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/OutputSource$2;->this$0:Ldev/android/dynamicisland/island/source/OutputSource;

    invoke-direct {p0}, Landroid/media/MediaRouter2$RouteCallback;-><init>()V

    return-void
.end method
