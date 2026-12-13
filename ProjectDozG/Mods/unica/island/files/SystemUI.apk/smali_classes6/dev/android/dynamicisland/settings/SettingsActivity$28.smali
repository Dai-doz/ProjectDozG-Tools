.class public final synthetic Ldev/android/dynamicisland/settings/SettingsActivity$28;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/SettingsActivity;"
    method = "lambda$chooseApps$20"
    proto = "([Ljava/lang/String;[ZLjava/util/List;Ljava/util/Set;Ljava/lang/Runnable;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

.field public final synthetic f$1:[Ljava/lang/String;

.field public final synthetic f$2:[Z

.field public final synthetic f$3:Ljava/util/List;

.field public final synthetic f$4:Ljava/util/Set;

.field public final synthetic f$5:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/SettingsActivity;[Ljava/lang/String;[ZLjava/util/List;Ljava/util/Set;Ljava/lang/Runnable;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity$28;->f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/SettingsActivity$28;->f$1:[Ljava/lang/String;

    iput-object p3, p0, Ldev/android/dynamicisland/settings/SettingsActivity$28;->f$2:[Z

    iput-object p4, p0, Ldev/android/dynamicisland/settings/SettingsActivity$28;->f$3:Ljava/util/List;

    iput-object p5, p0, Ldev/android/dynamicisland/settings/SettingsActivity$28;->f$4:Ljava/util/Set;

    iput-object p6, p0, Ldev/android/dynamicisland/settings/SettingsActivity$28;->f$5:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity$28;->f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity$28;->f$1:[Ljava/lang/String;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/SettingsActivity$28;->f$2:[Z

    iget-object v3, p0, Ldev/android/dynamicisland/settings/SettingsActivity$28;->f$3:Ljava/util/List;

    iget-object v4, p0, Ldev/android/dynamicisland/settings/SettingsActivity$28;->f$4:Ljava/util/Set;

    iget-object v5, p0, Ldev/android/dynamicisland/settings/SettingsActivity$28;->f$5:Ljava/lang/Runnable;

    invoke-static/range {v0 .. v5}, Ldev/android/dynamicisland/settings/SettingsActivity;->$r8$lambda$eZH1KqMNpTmFf-FsZpBXzYn_bxc(Ldev/android/dynamicisland/settings/SettingsActivity;[Ljava/lang/String;[ZLjava/util/List;Ljava/util/Set;Ljava/lang/Runnable;)V

    return-void
.end method
