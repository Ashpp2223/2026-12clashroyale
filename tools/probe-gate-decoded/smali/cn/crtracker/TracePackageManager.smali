.class public Lcn/crtracker/TracePackageManager;
.super Landroid/content/pm/PackageManager;
.field private final delegate:Landroid/content/pm/PackageManager;

.method public constructor <init>(Landroid/content/pm/PackageManager;)V
    .locals 0
    invoke-direct {p0}, Landroid/content/pm/PackageManager;-><init>()V
    iput-object p1, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    return-void
.end method

.method public getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "getPackageInfo"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v3
    const-string v4, "TrackerPM flags"
    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object v0
    new-instance v1, Landroid/content/pm/Signature;
    const-string v2, "308203f830820260a003020102020900eb3d66ac3fba7393300d06092a864886f70d01010b05003029312730250603550403131e4352547261636b657220496d477569204c6f63616c2032303236313131323020170d3236313131323132313530345a180f32303534303333303132313530345a3029312730250603550403131e4352547261636b657220496d477569204c6f63616c203230323631313132308201a2300d06092a864886f70d01010105000382018f003082018a0282018100b608afad137312c9b9d6441c13efd9546ce23b3814c2becd721fc65c1baa07fc7ba0e9f974a42a07bf0c5da7d578b519159ad95424d007805f912caf5c181e2be7acb5cb1ce310cd5e4e8eaa8af9d0b103b870a76353dd94696261c234dafd54235ab0dce354352c57053f532f8c3a35a4f1608a90014e5d9b78ad00b9288c9952319abc2620582ed8eac17a6965add02fb111235137b531f09d4c5bf73fd2c0b3af5909f7de1aaf3486adf459d43769709daf8923c8dfc8d58367598488c0b3c67904d24d04c312a339d683f6dc72230be872f9c2e1e0315a16cd8d73daf44f770002fdbdeb0e111ac0f0f44e38e319c459b7ea5eff88a914ef59cb57e8aa8fd1f94f33a59f1d2bb79d1842aa6fd79a5c08c58f9c86ca224a9b9b6ec71c3a60c9c83b7bc31035ffd9a887dcef6bb7ea7b27023a4abb68442aa2e111f6ffcab6f1acbfab169a4cdee8f0b1dc5f1c5b479ccd51932ab2a802b4aca4e0bd6e6cd194d8092908d1354b27bf56288df653653e522f385c0f5d84d3d22ddd97924ca10203010001a321301f301d0603551d0e04160414bc0c5f9c49d04c5c498084d29060438634f719f3300d06092a864886f70d01010b05000382018100715ffd3fb7db3d352b6df0684b87da5b48211f6abc4064b1ae301c4aa34e461aee9f505d29e32a76c285e579a98db95004cd294f761a49454c62d896aecd8f7ab22c9d9e02a4715c4bde9f87dabc3c31e3d9ec8552804d9fe05c5c78690ebfbd342811240f1505ef114acceb2aa0283bb37a3dc8bdec4eea3eff96b9cc8bb7dc096ebcc5a50e41e21be8d825ecc191b478a2a71a0705e227be6dc10cbbdc16e89a7a6e392b5e6d7f10eddba6493fbbb87c03e687883407c6979e1b26351e9f74b2b24b4be08914486a95127cee2ab75aa2ae22d1f078d63ee9dfd208ebf3187432b6f843a58ce9b3583dcc74a13664ce45f14aa4538c65ee3d6131b29b8d887cd42899dd3966a8ed7dd5b410a66d8b601ca253440c8969af450bb69a0910ce56fb7c5efcef2eb4088426b82bdd235469e896f7c6d36a0fa531241a1be0914adcab374e86d8db80dae42737fa9eb5df09febf8c7ed71eaebf38a4241c34910d8646578cb1e984d2131a4b787885e8e6c5c2d6a0dac9f73db65a93c5fc16965613"
    invoke-direct {v1, v2}, Landroid/content/pm/Signature;-><init>(Ljava/lang/String;)V
    const/4 v2, 0x1
    new-array v2, v2, [Landroid/content/pm/Signature;
    const/4 v3, 0x0
    aput-object v1, v2, v3
    iput-object v2, v0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;
    return-object v0
.end method

.method public getPackageInfo(Landroid/content/pm/VersionedPackage;I)Landroid/content/pm/PackageInfo;
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "getPackageInfo"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Landroid/content/pm/VersionedPackage;I)Landroid/content/pm/PackageInfo;
    move-result-object v0
    return-object v0
.end method

.method public currentToCanonicalPackageNames([Ljava/lang/String;)[Ljava/lang/String;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "currentToCanonicalPackageNames"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->currentToCanonicalPackageNames([Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public canonicalToCurrentPackageNames([Ljava/lang/String;)[Ljava/lang/String;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "canonicalToCurrentPackageNames"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->canonicalToCurrentPackageNames([Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getLaunchIntentForPackage"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
    return-object v0
.end method

.method public getLeanbackLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getLeanbackLaunchIntentForPackage"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getLeanbackLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
    return-object v0
.end method

.method public getPackageGids(Ljava/lang/String;)[I
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getPackageGids"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getPackageGids(Ljava/lang/String;)[I
    move-result-object v0
    return-object v0
.end method

.method public getPackageGids(Ljava/lang/String;I)[I
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "getPackageGids"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->getPackageGids(Ljava/lang/String;I)[I
    move-result-object v0
    return-object v0
.end method

.method public getPackageUid(Ljava/lang/String;I)I
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "getPackageUid"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I
    move-result v0
    return v0
.end method

.method public getPermissionInfo(Ljava/lang/String;I)Landroid/content/pm/PermissionInfo;
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "getPermissionInfo"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->getPermissionInfo(Ljava/lang/String;I)Landroid/content/pm/PermissionInfo;
    move-result-object v0
    return-object v0
.end method

.method public queryPermissionsByGroup(Ljava/lang/String;I)Ljava/util/List;
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "queryPermissionsByGroup"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->queryPermissionsByGroup(Ljava/lang/String;I)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public getPermissionGroupInfo(Ljava/lang/String;I)Landroid/content/pm/PermissionGroupInfo;
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "getPermissionGroupInfo"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->getPermissionGroupInfo(Ljava/lang/String;I)Landroid/content/pm/PermissionGroupInfo;
    move-result-object v0
    return-object v0
.end method

.method public getAllPermissionGroups(I)Ljava/util/List;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getAllPermissionGroups"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getAllPermissionGroups(I)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "getApplicationInfo"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    move-result-object v0
    return-object v0
.end method

.method public getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "getActivityInfo"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;
    move-result-object v0
    return-object v0
.end method

.method public getReceiverInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "getReceiverInfo"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->getReceiverInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;
    move-result-object v0
    return-object v0
.end method

.method public getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "getServiceInfo"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;
    move-result-object v0
    return-object v0
.end method

.method public getProviderInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ProviderInfo;
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "getProviderInfo"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->getProviderInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ProviderInfo;
    move-result-object v0
    return-object v0
.end method

.method public getInstalledPackages(I)Ljava/util/List;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getInstalledPackages"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public getPackagesHoldingPermissions([Ljava/lang/String;I)Ljava/util/List;
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "getPackagesHoldingPermissions"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->getPackagesHoldingPermissions([Ljava/lang/String;I)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public checkPermission(Ljava/lang/String;Ljava/lang/String;)I
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "checkPermission"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method public isPermissionRevokedByPolicy(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "isPermissionRevokedByPolicy"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->isPermissionRevokedByPolicy(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v0
    return v0
.end method

.method public addPermission(Landroid/content/pm/PermissionInfo;)Z
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "addPermission"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->addPermission(Landroid/content/pm/PermissionInfo;)Z
    move-result v0
    return v0
.end method

.method public addPermissionAsync(Landroid/content/pm/PermissionInfo;)Z
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "addPermissionAsync"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->addPermissionAsync(Landroid/content/pm/PermissionInfo;)Z
    move-result v0
    return v0
.end method

.method public removePermission(Ljava/lang/String;)V
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "removePermission"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->removePermission(Ljava/lang/String;)V
    return-void
.end method

.method public checkSignatures(Ljava/lang/String;Ljava/lang/String;)I
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "checkSignatures"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->checkSignatures(Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method public checkSignatures(II)I
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "checkSignatures"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->checkSignatures(II)I
    move-result v0
    return v0
.end method

.method public getPackagesForUid(I)[Ljava/lang/String;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getPackagesForUid"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getNameForUid(I)Ljava/lang/String;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getNameForUid"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getInstalledApplications(I)Ljava/util/List;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getInstalledApplications"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public isInstantApp()Z
    .locals 4
    const-string v0, "TrackerPM"
    const-string v1, "isInstantApp"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    invoke-virtual/range {v0 .. v0}, Landroid/content/pm/PackageManager;->isInstantApp()Z
    move-result v0
    return v0
.end method

.method public isInstantApp(Ljava/lang/String;)Z
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "isInstantApp"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->isInstantApp(Ljava/lang/String;)Z
    move-result v0
    return v0
.end method

.method public getInstantAppCookieMaxBytes()I
    .locals 4
    const-string v0, "TrackerPM"
    const-string v1, "getInstantAppCookieMaxBytes"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    invoke-virtual/range {v0 .. v0}, Landroid/content/pm/PackageManager;->getInstantAppCookieMaxBytes()I
    move-result v0
    return v0
.end method

.method public getInstantAppCookie()[B
    .locals 4
    const-string v0, "TrackerPM"
    const-string v1, "getInstantAppCookie"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    invoke-virtual/range {v0 .. v0}, Landroid/content/pm/PackageManager;->getInstantAppCookie()[B
    move-result-object v0
    return-object v0
.end method

.method public clearInstantAppCookie()V
    .locals 4
    const-string v0, "TrackerPM"
    const-string v1, "clearInstantAppCookie"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    invoke-virtual/range {v0 .. v0}, Landroid/content/pm/PackageManager;->clearInstantAppCookie()V
    return-void
.end method

.method public updateInstantAppCookie([B)V
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "updateInstantAppCookie"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->updateInstantAppCookie([B)V
    return-void
.end method

.method public getSystemSharedLibraryNames()[Ljava/lang/String;
    .locals 4
    const-string v0, "TrackerPM"
    const-string v1, "getSystemSharedLibraryNames"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    invoke-virtual/range {v0 .. v0}, Landroid/content/pm/PackageManager;->getSystemSharedLibraryNames()[Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getSharedLibraries(I)Ljava/util/List;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getSharedLibraries"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getSharedLibraries(I)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public getChangedPackages(I)Landroid/content/pm/ChangedPackages;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getChangedPackages"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getChangedPackages(I)Landroid/content/pm/ChangedPackages;
    move-result-object v0
    return-object v0
.end method

.method public getSystemAvailableFeatures()[Landroid/content/pm/FeatureInfo;
    .locals 4
    const-string v0, "TrackerPM"
    const-string v1, "getSystemAvailableFeatures"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    invoke-virtual/range {v0 .. v0}, Landroid/content/pm/PackageManager;->getSystemAvailableFeatures()[Landroid/content/pm/FeatureInfo;
    move-result-object v0
    return-object v0
.end method

.method public hasSystemFeature(Ljava/lang/String;)Z
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "hasSystemFeature"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z
    move-result v0
    return v0
.end method

.method public hasSystemFeature(Ljava/lang/String;I)Z
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "hasSystemFeature"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;I)Z
    move-result v0
    return v0
.end method

.method public resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "resolveActivity"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;
    move-result-object v0
    return-object v0
.end method

.method public queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "queryIntentActivities"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public queryIntentActivityOptions(Landroid/content/ComponentName;[Landroid/content/Intent;Landroid/content/Intent;I)Ljava/util/List;
    .locals 8
    const-string v0, "TrackerPM"
    const-string v1, "queryIntentActivityOptions"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    move-object/from16 v3, p3
    move/from16 v4, p4
    invoke-virtual/range {v0 .. v4}, Landroid/content/pm/PackageManager;->queryIntentActivityOptions(Landroid/content/ComponentName;[Landroid/content/Intent;Landroid/content/Intent;I)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public queryBroadcastReceivers(Landroid/content/Intent;I)Ljava/util/List;
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "queryBroadcastReceivers"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->queryBroadcastReceivers(Landroid/content/Intent;I)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public resolveService(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "resolveService"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->resolveService(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;
    move-result-object v0
    return-object v0
.end method

.method public queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "queryIntentServices"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public queryIntentContentProviders(Landroid/content/Intent;I)Ljava/util/List;
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "queryIntentContentProviders"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->queryIntentContentProviders(Landroid/content/Intent;I)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public resolveContentProvider(Ljava/lang/String;I)Landroid/content/pm/ProviderInfo;
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "resolveContentProvider"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->resolveContentProvider(Ljava/lang/String;I)Landroid/content/pm/ProviderInfo;
    move-result-object v0
    return-object v0
.end method

.method public queryContentProviders(Ljava/lang/String;II)Ljava/util/List;
    .locals 7
    const-string v0, "TrackerPM"
    const-string v1, "queryContentProviders"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    move/from16 v3, p3
    invoke-virtual/range {v0 .. v3}, Landroid/content/pm/PackageManager;->queryContentProviders(Ljava/lang/String;II)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public getInstrumentationInfo(Landroid/content/ComponentName;I)Landroid/content/pm/InstrumentationInfo;
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "getInstrumentationInfo"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->getInstrumentationInfo(Landroid/content/ComponentName;I)Landroid/content/pm/InstrumentationInfo;
    move-result-object v0
    return-object v0
.end method

.method public queryInstrumentation(Ljava/lang/String;I)Ljava/util/List;
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "queryInstrumentation"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->queryInstrumentation(Ljava/lang/String;I)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public getDrawable(Ljava/lang/String;ILandroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;
    .locals 7
    const-string v0, "TrackerPM"
    const-string v1, "getDrawable"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    move-object/from16 v3, p3
    invoke-virtual/range {v0 .. v3}, Landroid/content/pm/PackageManager;->getDrawable(Ljava/lang/String;ILandroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getActivityIcon(Landroid/content/ComponentName;)Landroid/graphics/drawable/Drawable;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getActivityIcon"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getActivityIcon(Landroid/content/ComponentName;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getActivityIcon(Landroid/content/Intent;)Landroid/graphics/drawable/Drawable;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getActivityIcon"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getActivityIcon(Landroid/content/Intent;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getActivityBanner(Landroid/content/ComponentName;)Landroid/graphics/drawable/Drawable;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getActivityBanner"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getActivityBanner(Landroid/content/ComponentName;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getActivityBanner(Landroid/content/Intent;)Landroid/graphics/drawable/Drawable;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getActivityBanner"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getActivityBanner(Landroid/content/Intent;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getDefaultActivityIcon()Landroid/graphics/drawable/Drawable;
    .locals 4
    const-string v0, "TrackerPM"
    const-string v1, "getDefaultActivityIcon"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    invoke-virtual/range {v0 .. v0}, Landroid/content/pm/PackageManager;->getDefaultActivityIcon()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getApplicationIcon(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getApplicationIcon"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getApplicationIcon"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getApplicationBanner(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getApplicationBanner"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getApplicationBanner(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getApplicationBanner(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getApplicationBanner"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getApplicationBanner(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getActivityLogo(Landroid/content/ComponentName;)Landroid/graphics/drawable/Drawable;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getActivityLogo"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getActivityLogo(Landroid/content/ComponentName;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getActivityLogo(Landroid/content/Intent;)Landroid/graphics/drawable/Drawable;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getActivityLogo"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getActivityLogo(Landroid/content/Intent;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getApplicationLogo(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getApplicationLogo"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getApplicationLogo(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getApplicationLogo(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getApplicationLogo"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getApplicationLogo(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getUserBadgedIcon(Landroid/graphics/drawable/Drawable;Landroid/os/UserHandle;)Landroid/graphics/drawable/Drawable;
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "getUserBadgedIcon"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->getUserBadgedIcon(Landroid/graphics/drawable/Drawable;Landroid/os/UserHandle;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getUserBadgedDrawableForDensity(Landroid/graphics/drawable/Drawable;Landroid/os/UserHandle;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;
    .locals 8
    const-string v0, "TrackerPM"
    const-string v1, "getUserBadgedDrawableForDensity"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    move-object/from16 v3, p3
    move/from16 v4, p4
    invoke-virtual/range {v0 .. v4}, Landroid/content/pm/PackageManager;->getUserBadgedDrawableForDensity(Landroid/graphics/drawable/Drawable;Landroid/os/UserHandle;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getUserBadgedLabel(Ljava/lang/CharSequence;Landroid/os/UserHandle;)Ljava/lang/CharSequence;
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "getUserBadgedLabel"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->getUserBadgedLabel(Ljava/lang/CharSequence;Landroid/os/UserHandle;)Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method public getText(Ljava/lang/String;ILandroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;
    .locals 7
    const-string v0, "TrackerPM"
    const-string v1, "getText"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    move-object/from16 v3, p3
    invoke-virtual/range {v0 .. v3}, Landroid/content/pm/PackageManager;->getText(Ljava/lang/String;ILandroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method public getXml(Ljava/lang/String;ILandroid/content/pm/ApplicationInfo;)Landroid/content/res/XmlResourceParser;
    .locals 7
    const-string v0, "TrackerPM"
    const-string v1, "getXml"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    move-object/from16 v3, p3
    invoke-virtual/range {v0 .. v3}, Landroid/content/pm/PackageManager;->getXml(Ljava/lang/String;ILandroid/content/pm/ApplicationInfo;)Landroid/content/res/XmlResourceParser;
    move-result-object v0
    return-object v0
.end method

.method public getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getApplicationLabel"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method public getResourcesForActivity(Landroid/content/ComponentName;)Landroid/content/res/Resources;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getResourcesForActivity"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getResourcesForActivity(Landroid/content/ComponentName;)Landroid/content/res/Resources;
    move-result-object v0
    return-object v0
.end method

.method public getResourcesForApplication(Landroid/content/pm/ApplicationInfo;)Landroid/content/res/Resources;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getResourcesForApplication"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Landroid/content/pm/ApplicationInfo;)Landroid/content/res/Resources;
    move-result-object v0
    return-object v0
.end method

.method public getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getResourcesForApplication"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;
    move-result-object v0
    return-object v0
.end method

.method public verifyPendingInstall(II)V
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "verifyPendingInstall"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->verifyPendingInstall(II)V
    return-void
.end method

.method public extendVerificationTimeout(IIJ)V
    .locals 8
    const-string v0, "TrackerPM"
    const-string v1, "extendVerificationTimeout"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move/from16 v1, p1
    move/from16 v2, p2
    move-wide/from16 v3, p3
    invoke-virtual/range {v0 .. v4}, Landroid/content/pm/PackageManager;->extendVerificationTimeout(IIJ)V
    return-void
.end method

.method public setInstallerPackageName(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "setInstallerPackageName"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->setInstallerPackageName(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method public getInstallerPackageName(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getInstallerPackageName"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getInstallerPackageName(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public addPackageToPreferred(Ljava/lang/String;)V
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "addPackageToPreferred"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->addPackageToPreferred(Ljava/lang/String;)V
    return-void
.end method

.method public removePackageFromPreferred(Ljava/lang/String;)V
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "removePackageFromPreferred"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->removePackageFromPreferred(Ljava/lang/String;)V
    return-void
.end method

.method public getPreferredPackages(I)Ljava/util/List;
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getPreferredPackages"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getPreferredPackages(I)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public addPreferredActivity(Landroid/content/IntentFilter;I[Landroid/content/ComponentName;Landroid/content/ComponentName;)V
    .locals 8
    const-string v0, "TrackerPM"
    const-string v1, "addPreferredActivity"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    move-object/from16 v3, p3
    move-object/from16 v4, p4
    invoke-virtual/range {v0 .. v4}, Landroid/content/pm/PackageManager;->addPreferredActivity(Landroid/content/IntentFilter;I[Landroid/content/ComponentName;Landroid/content/ComponentName;)V
    return-void
.end method

.method public clearPackagePreferredActivities(Ljava/lang/String;)V
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "clearPackagePreferredActivities"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->clearPackagePreferredActivities(Ljava/lang/String;)V
    return-void
.end method

.method public getPreferredActivities(Ljava/util/List;Ljava/util/List;Ljava/lang/String;)I
    .locals 7
    const-string v0, "TrackerPM"
    const-string v1, "getPreferredActivities"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    move-object/from16 v3, p3
    invoke-virtual/range {v0 .. v3}, Landroid/content/pm/PackageManager;->getPreferredActivities(Ljava/util/List;Ljava/util/List;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method public setComponentEnabledSetting(Landroid/content/ComponentName;II)V
    .locals 7
    const-string v0, "TrackerPM"
    const-string v1, "setComponentEnabledSetting"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    move/from16 v3, p3
    invoke-virtual/range {v0 .. v3}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V
    return-void
.end method

.method public getComponentEnabledSetting(Landroid/content/ComponentName;)I
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getComponentEnabledSetting"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I
    move-result v0
    return v0
.end method

.method public setApplicationEnabledSetting(Ljava/lang/String;II)V
    .locals 7
    const-string v0, "TrackerPM"
    const-string v1, "setApplicationEnabledSetting"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    move/from16 v3, p3
    invoke-virtual/range {v0 .. v3}, Landroid/content/pm/PackageManager;->setApplicationEnabledSetting(Ljava/lang/String;II)V
    return-void
.end method

.method public getApplicationEnabledSetting(Ljava/lang/String;)I
    .locals 5
    const-string v0, "TrackerPM"
    const-string v1, "getApplicationEnabledSetting"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    invoke-virtual/range {v0 .. v1}, Landroid/content/pm/PackageManager;->getApplicationEnabledSetting(Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method public isSafeMode()Z
    .locals 4
    const-string v0, "TrackerPM"
    const-string v1, "isSafeMode"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    invoke-virtual/range {v0 .. v0}, Landroid/content/pm/PackageManager;->isSafeMode()Z
    move-result v0
    return v0
.end method

.method public setApplicationCategoryHint(Ljava/lang/String;I)V
    .locals 6
    const-string v0, "TrackerPM"
    const-string v1, "setApplicationCategoryHint"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    move-object/from16 v1, p1
    move/from16 v2, p2
    invoke-virtual/range {v0 .. v2}, Landroid/content/pm/PackageManager;->setApplicationCategoryHint(Ljava/lang/String;I)V
    return-void
.end method

.method public getPackageInstaller()Landroid/content/pm/PackageInstaller;
    .locals 4
    const-string v0, "TrackerPM"
    const-string v1, "getPackageInstaller"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    invoke-virtual/range {v0 .. v0}, Landroid/content/pm/PackageManager;->getPackageInstaller()Landroid/content/pm/PackageInstaller;
    move-result-object v0
    return-object v0
.end method

.method public canRequestPackageInstalls()Z
    .locals 4
    const-string v0, "TrackerPM"
    const-string v1, "canRequestPackageInstalls"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    invoke-virtual/range {v0 .. v0}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z
    move-result v0
    return v0
.end method

.method public getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    .locals 3
    const-string v0, "TrackerPM"
    const-string v1, "getPackageArchiveInfo"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, Lcn/crtracker/TracePackageManager;->delegate:Landroid/content/pm/PackageManager;
    invoke-virtual {v0, p1, p2}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object v0
    return-object v0
.end method
