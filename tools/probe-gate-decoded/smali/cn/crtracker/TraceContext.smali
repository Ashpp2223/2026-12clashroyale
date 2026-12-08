.class public Lcn/crtracker/TraceContext;
.super Landroid/content/ContextWrapper;

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    invoke-direct {p0, p1}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V
    return-void
.end method

.method public getApplicationContext()Landroid/content/Context;
    .locals 2
    const-string v0, "TrackerCtx"
    const-string v1, "getApplicationContext"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-object p0
.end method

.method public getPackageManager()Landroid/content/pm/PackageManager;
    .locals 3
    const-string v0, "TrackerCtx"
    const-string v1, "getPackageManager"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    invoke-super {p0}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    new-instance v1, Lcn/crtracker/TracePackageManager;
    invoke-direct {v1, v0}, Lcn/crtracker/TracePackageManager;-><init>(Landroid/content/pm/PackageManager;)V
    return-object v1
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 2
    const-string v0, "TrackerCtx"
    const-string v1, "getPackageName"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    invoke-super {p0}, Landroid/content/ContextWrapper;->getPackageName()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getPackageCodePath()Ljava/lang/String;
    .locals 2
    const-string v0, "TrackerCtx"
    const-string v1, "getPackageCodePath"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    invoke-super {p0}, Landroid/content/ContextWrapper;->getPackageCodePath()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getPackageResourcePath()Ljava/lang/String;
    .locals 2
    const-string v0, "TrackerCtx"
    const-string v1, "getPackageResourcePath"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    invoke-super {p0}, Landroid/content/ContextWrapper;->getPackageResourcePath()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getApplicationInfo()Landroid/content/pm/ApplicationInfo;
    .locals 2
    const-string v0, "TrackerCtx"
    const-string v1, "getApplicationInfo"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    invoke-super {p0}, Landroid/content/ContextWrapper;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;
    move-result-object v0
    return-object v0
.end method
