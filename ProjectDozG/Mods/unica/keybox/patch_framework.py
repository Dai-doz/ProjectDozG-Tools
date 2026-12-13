#!/usr/bin/env python3
import pathlib
import re
import sys

from smali_patcher import SmaliFile, find_smali, install_new_smali_tree


def _prepend_early_return(sf: SmaliFile, sig: str, hook_call: str, ret_type: str, label: str) -> None:
    if hook_call.split("(")[0] in sf.get_method(sig):
        return
    sf.ensure_locals(sig, 1)
    if ret_type == "V":
        ret_block = f"""    {hook_call}

    move-result v0

    if-eqz v0, :{label}

    return-void

    :{label}"""
    elif ret_type == "I":
        ret_block = f"""    {hook_call}

    move-result-object v0

    if-eqz v0, :{label}

    invoke-virtual {{v0}}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :{label}"""
    else:
        ret_block = f"""    {hook_call}

    move-result-object v0

    if-eqz v0, :{label}

    return-object v0

    :{label}"""

    sf.regex_in_method(
        sig,
        r"(invoke-virtual \{p0\}, Landroid/system/keystore2/[^\s]+->asBinder\(\)Landroid/os/IBinder;)",
        ret_block + "\n    \\1",
        label=sig,
    )


def main() -> int:
    framework_dir = sys.argv[1]
    mod_dir = pathlib.Path(__file__).resolve().parent
    install_new_smali_tree(mod_dir / "files/framework.jar", framework_dir)

    # 1. KeyStore2.lambda$getSecurityLevel$6
    ks2 = SmaliFile(find_smali(framework_dir, "android/security/KeyStore2.smali"))
    ks2_sig = "lambda$getSecurityLevel$6(ILandroid/system/keystore2/IKeystoreService;)Landroid/security/KeyStoreSecurityLevel;"
    if "KeyboxImitationHooks;->setSecurityLevel" not in ks2.get_method(ks2_sig):
        ks2.ensure_locals(ks2_sig, 2)
        ks2.regex_in_method(
            ks2_sig,
            r"(invoke-interface \{p1, p0\}, Landroid/system/keystore2/IKeystoreService;->getSecurityLevel\(I\)Landroid/system/keystore2/IKeystoreSecurityLevel;\s+)"
            r"move-result-object p0\s+"
            r"invoke-direct \{v0, p0\}, Landroid/security/KeyStoreSecurityLevel;-><init>\(Landroid/system/keystore2/IKeystoreSecurityLevel;\)V",
            r"""\1move-result-object v1

    invoke-direct {v0, v1}, Landroid/security/KeyStoreSecurityLevel;-><init>(Landroid/system/keystore2/IKeystoreSecurityLevel;)V

    invoke-static {v1, p0}, Lio/mesalabs/unica/KeyboxImitationHooks;->setSecurityLevel(Landroid/system/keystore2/IKeystoreSecurityLevel;I)V""",
            label="KeyStore2.lambda$getSecurityLevel$6",
        )
    ks2.write()

    # 2. IKeystoreSecurityLevel$Stub$Proxy
    sl_proxy = SmaliFile(find_smali(framework_dir, "android/system/keystore2/IKeystoreSecurityLevel$Stub$Proxy.smali"))
    _prepend_early_return(
        sl_proxy,
        "createOperation(Landroid/system/keystore2/KeyDescriptor;[Landroid/hardware/security/keymint/KeyParameter;Z)Landroid/system/keystore2/CreateOperationResponse;",
        "invoke-static {p1, p2}, Lio/mesalabs/unica/KeyboxImitationHooks;->onCreateOperation(Landroid/system/keystore2/KeyDescriptor;[Landroid/hardware/security/keymint/KeyParameter;)Landroid/system/keystore2/CreateOperationResponse;",
        "obj",
        "cond_unica_kb_co",
    )
    _prepend_early_return(
        sl_proxy,
        "deleteKey(Landroid/system/keystore2/KeyDescriptor;)V",
        "invoke-static {p1}, Lio/mesalabs/unica/KeyboxImitationHooks;->onDeleteKey(Landroid/system/keystore2/KeyDescriptor;)Z",
        "V",
        "cond_unica_kb_dk",
    )
    _prepend_early_return(
        sl_proxy,
        "generateKey(Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;[Landroid/hardware/security/keymint/KeyParameter;I[B)Landroid/system/keystore2/KeyMetadata;",
        "invoke-static {p1, p2, p3}, Lio/mesalabs/unica/KeyboxImitationHooks;->onGenerateKey(Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;[Landroid/hardware/security/keymint/KeyParameter;)Landroid/system/keystore2/KeyMetadata;",
        "obj",
        "cond_unica_kb_gk",
    )
    _prepend_early_return(
        sl_proxy,
        "importKey(Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;[Landroid/hardware/security/keymint/KeyParameter;I[B)Landroid/system/keystore2/KeyMetadata;",
        "invoke-static {p1, p3, p5}, Lio/mesalabs/unica/KeyboxImitationHooks;->onImportKey(Landroid/system/keystore2/KeyDescriptor;[Landroid/hardware/security/keymint/KeyParameter;[B)Landroid/system/keystore2/KeyMetadata;",
        "obj",
        "cond_unica_kb_ik",
    )
    sl_proxy.write()

    # 3. IKeystoreService$Stub$Proxy
    ks_proxy = SmaliFile(find_smali(framework_dir, "android/system/keystore2/IKeystoreService$Stub$Proxy.smali"))
    _prepend_early_return(
        ks_proxy,
        "deleteKey(Landroid/system/keystore2/KeyDescriptor;)V",
        "invoke-static {p1}, Lio/mesalabs/unica/KeyboxImitationHooks;->onDeleteKey(Landroid/system/keystore2/KeyDescriptor;)Z",
        "V",
        "cond_unica_kb_dk2",
    )
    _prepend_early_return(
        ks_proxy,
        "getKeyEntry(Landroid/system/keystore2/KeyDescriptor;)Landroid/system/keystore2/KeyEntryResponse;",
        "invoke-static {p1}, Lio/mesalabs/unica/KeyboxImitationHooks;->onGetKeyEntry(Landroid/system/keystore2/KeyDescriptor;)Landroid/system/keystore2/KeyEntryResponse;",
        "obj",
        "cond_unica_kb_gke",
    )
    _prepend_early_return(
        ks_proxy,
        "getNumberOfEntries(IJ)I",
        "invoke-static {p1}, Lio/mesalabs/unica/KeyboxImitationHooks;->onGetNumberOfEntries(I)Ljava/lang/Integer;",
        "I",
        "cond_unica_kb_gnoe",
    )
    _prepend_early_return(
        ks_proxy,
        "listEntries(IJ)[Landroid/system/keystore2/KeyDescriptor;",
        "invoke-static {p1}, Lio/mesalabs/unica/KeyboxImitationHooks;->onListEntries(I)[Landroid/system/keystore2/KeyDescriptor;",
        "obj",
        "cond_unica_kb_le",
    )
    _prepend_early_return(
        ks_proxy,
        "listEntriesBatched(IJLjava/lang/String;)[Landroid/system/keystore2/KeyDescriptor;",
        "invoke-static {p1, p4}, Lio/mesalabs/unica/KeyboxImitationHooks;->onListEntriesBatched(ILjava/lang/String;)[Landroid/system/keystore2/KeyDescriptor;",
        "obj",
        "cond_unica_kb_leb",
    )
    _prepend_early_return(
        ks_proxy,
        "updateSubcomponent(Landroid/system/keystore2/KeyDescriptor;[B[B)V",
        "invoke-static {p1, p2, p3}, Lio/mesalabs/unica/KeyboxImitationHooks;->onUpdateSubcomponent(Landroid/system/keystore2/KeyDescriptor;[B[B)Z",
        "V",
        "cond_unica_kb_us",
    )
    ks_proxy.write()

    # 4. EC$Mappings
    ec = SmaliFile(find_smali(framework_dir, "com/android/internal/org/bouncycastle/jcajce/provider/asymmetric/EC$Mappings.smali"))
    ec.replace_method_body(
        "configure(Lcom/android/internal/org/bouncycastle/jcajce/provider/config/ConfigurableProvider;)V",
        """    .locals 2

    const-string v0, "KeyPairGenerator.EC"

    const-string v1, "com.android.internal.org.bouncycastle.jcajce.provider.asymmetric.ec.KeyPairGeneratorSpi$EC"

    invoke-interface {p1, v0, v1}, Lcom/android/internal/org/bouncycastle/jcajce/provider/config/ConfigurableProvider;->addAlgorithm(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "KeyPairGenerator.ECDSA"

    const-string v1, "com.android.internal.org.bouncycastle.jcajce.provider.asymmetric.ec.KeyPairGeneratorSpi$ECDSA"

    invoke-interface {p1, v0, v1}, Lcom/android/internal/org/bouncycastle/jcajce/provider/config/ConfigurableProvider;->addAlgorithm(Ljava/lang/String;Ljava/lang/String;)V

    return-void""",
    )
    ec.write()

    # 5. KeymasterUtils.isKeyMintDevice(I)Z
    km_path = find_smali(framework_dir, "android/security/keystore2/KeymasterUtils.smali", required=False)
    if km_path is not None:
        km = SmaliFile(km_path)
        km_sig = "isKeyMintDevice(I)Z"
        if km.has_method(km_sig) and "persist.sys.unica.keybox" not in km.get_method(km_sig):
            km.ensure_locals(km_sig, 2)
            km.regex_in_method(
                km_sig,
                r"(\.locals \d+\s+)",
                """\\1const-string v0, "persist.sys.unica.keybox"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SemSystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_unica_kb_km

    const/4 v0, 0x1

    return v0

    :cond_unica_kb_km
""",
                label="KeymasterUtils.isKeyMintDevice",
            )
            km.write()

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
