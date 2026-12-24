.class Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$5;
.super Ljava/lang/Object;
.source "SpoofAppsPickerActivity.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->loadApplications()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

.field final synthetic val$collator:Ljava/text/Collator;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;Ljava/text/Collator;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$5;->val$collator:Ljava/text/Collator;

    iput-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$5;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;)I
    .locals 3

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$5;->val$collator:Ljava/text/Collator;

    iget-object v1, p1, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;->label:Ljava/lang/String;

    iget-object v2, p2, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_d

    return v0

    :cond_d
    iget-object p1, p1, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;->packageName:Ljava/lang/String;

    iget-object p2, p2, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    check-cast p1, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;

    check-cast p2, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;

    invoke-virtual {p0, p1, p2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$5;->compare(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;)I

    move-result p1

    return p1
.end method
