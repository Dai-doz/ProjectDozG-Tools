.class final Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;
.super Ljava/lang/Object;
.source "SpoofAppsPickerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AppEntry"
.end annotation


# instance fields
.field final label:Ljava/lang/String;

.field final packageName:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;->label:Ljava/lang/String;

    iput-object p2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;->packageName:Ljava/lang/String;

    return-void
.end method
