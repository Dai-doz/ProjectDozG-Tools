#!/usr/bin/env python3
import pathlib
import sys

PM_DIR = pathlib.Path("smali_classes2/com/android/server/pm")


class Smali:
    def __init__(self, path):
        self.path = pathlib.Path(path)
        self.text = self.path.read_text()

    def replace(self, old, new, label=""):
        found = self.text.count(old)
        if found != 1:
            raise RuntimeError(
                f"{self.path.name}: {label or old.splitlines()[0]}: expected 1 match, found {found}"
            )
        self.text = self.text.replace(old, new, 1)

    def replace_in_method(self, header, old, new, label=""):
        start = self.text.find(header)
        if start < 0:
            raise RuntimeError(f"{self.path.name}: method not found: {header}")
        end = self.text.find("\n.end method", start)
        if end < 0:
            raise RuntimeError(f"{self.path.name}: method end not found: {header}")
        segment = self.text[start:end]
        found = segment.count(old)
        if found != 1:
            raise RuntimeError(
                f"{self.path.name}: {label or old.splitlines()[0]}: expected 1 match in method, found {found}"
            )
        self.text = self.text[:start] + segment.replace(old, new, 1) + self.text[end:]

    def append_method(self, method):
        self.text = self.text.rstrip() + "\n\n" + method.strip("\n") + "\n"

    def write(self):
        self.path.write_text(self.text)


def patch_apply_policy(scan):
    old_header = ".method public static applyPolicy(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;ILcom/android/server/pm/pkg/AndroidPackage;Z)V"
    new_header = ".method public static applyPolicy(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;ILcom/android/server/pm/pkg/AndroidPackage;Z[Landroid/content/pm/Signature;)V"
    scan.replace(old_header, new_header)

    scan.replace_in_method(
        new_header,
        """    if-nez p1, :cond_b

    if-eqz p2, :cond_c""",
        """    if-nez p1, :cond_c

    if-eqz p2, :cond_b""",
        label="applyPolicy platform signature check",
    )

    scan.replace_in_method(
        new_header,
        """    if-nez p1, :cond_c

    :cond_b
    move v1, v2

    :cond_c
    invoke-interface {p0, v1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setSignedWithPlatformKey(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;""",
        """    if-eqz p1, :cond_c

    :cond_b
    invoke-interface {p0}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/pm/SigningDetails;->getSignatures()[Landroid/content/pm/Signature;

    move-result-object p1

    invoke-static {p4, p1}, Lcom/android/server/pm/ScanPackageUtils;->signedWithCustomSignatures([Landroid/content/pm/Signature;[Landroid/content/pm/Signature;)Z

    move-result p1

    if-eqz p1, :cond_d

    :cond_c
    move v1, v2

    :cond_d
    invoke-interface {p0, v1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setSignedWithPlatformKey(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;""",
        label="applyPolicy custom signature check",
    )

    scan.replace_in_method(
        new_header,
        "    if-nez v0, :cond_d",
        "    if-nez v0, :cond_e",
        label="applyPolicy clearOriginalPackages branch",
    )
    scan.replace_in_method(
        new_header,
        """    :cond_d
    invoke-static {p0, v0, p3}, Lcom/android/server/pm/parsing/library/PackageBackwardCompatibility;->modifySharedLibraries(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;ZZ)V""",
        """    :cond_e
    invoke-static {p0, v0, p3}, Lcom/android/server/pm/parsing/library/PackageBackwardCompatibility;->modifySharedLibraries(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;ZZ)V""",
        label="applyPolicy modifySharedLibraries branch",
    )


def add_apply_policy_helpers(scan, with_platform_key):
    scan.append_method(
        """.method public static signedWithCustomSignatures([Landroid/content/pm/Signature;[Landroid/content/pm/Signature;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerServiceUtils;->compareSignaturesActual([Landroid/content/pm/Signature;[Landroid/content/pm/Signature;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method"""
    )

    platform_key = ""
    if with_platform_key:
        platform_key = """
    const/4 p1, 0x1

    invoke-interface {p0, p1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setSignedWithPlatformKey(Z)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
"""

    scan.append_method(
        """.method public static setCustomSignatures(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;Lcom/android/server/pm/pkg/AndroidPackage;[Landroid/content/pm/Signature;[Landroid/content/pm/Signature;)V
    .locals 0

    invoke-static {p2, p3}, Lcom/android/server/pm/ScanPackageUtils;->signedWithCustomSignatures([Landroid/content/pm/Signature;[Landroid/content/pm/Signature;)Z

    move-result p2

    if-eqz p2, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setSigningDetails(Landroid/content/pm/SigningDetails;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
"""
        + platform_key
        + """
    :cond_1
    :goto_0
    return-void
.end method"""
    )


def add_compare_signatures_actual(pm):
    pm.append_method(
        """.method public static compareSignaturesActual([Landroid/content/pm/Signature;[Landroid/content/pm/Signature;)I
    .locals 0

    invoke-static {p0, p1}, Lcom/android/server/pm/PackageManagerServiceUtils;->compareSignatureArrays([Landroid/content/pm/Signature;[Landroid/content/pm/Signature;)I

    move-result p0

    return p0
.end method"""
    )


def patch_install_helper(install, cert, variant):
    install.replace(
        ".field public final mContext:Landroid/content/Context;\n",
        """.field public final mContext:Landroid/content/Context;

.field public final mCustomPlatformSignatures:[Landroid/content/pm/Signature;
""",
        label="mCustomPlatformSignatures field",
    )

    install.replace(
        "    sget-boolean p1, Lcom/samsung/android/rune/PMRune;->PM_BADGE_ON_MONETIZED_APP_SUPPORTED:Z",
        f"""    const-string p1, "{cert}"

    filled-new-array {{p1}}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {{p1}}, Lcom/android/server/pm/InstallPackageHelper;->createSignatures([Ljava/lang/String;)[Landroid/content/pm/Signature;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/pm/InstallPackageHelper;->mCustomPlatformSignatures:[Landroid/content/pm/Signature;

    sget-boolean p1, Lcom/samsung/android/rune/PMRune;->PM_BADGE_ON_MONETIZED_APP_SUPPORTED:Z""",
        label="mCustomPlatformSignatures initialization",
    )

    install.append_method(
        """.method public static createSignatures([Ljava/lang/String;)[Landroid/content/pm/Signature;
    .locals 5

    array-length v0, p0

    new-array v1, v0, [Landroid/content/pm/Signature;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    new-instance v3, Landroid/content/pm/Signature;

    aget-object v4, p0, v2

    invoke-direct {v3, v4}, Landroid/content/pm/Signature;-><init>(Ljava/lang/String;)V

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method"""
    )

    def patch_call(registers, replacement):
        install.replace(
            f"    invoke-static {registers}, Lcom/android/server/pm/ScanPackageUtils;->applyPolicy(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;ILcom/android/server/pm/pkg/AndroidPackage;Z)V",
            replacement,
            label="applyPolicy call",
        )

    if variant == "qpr":
        patch_call(
            "{v1, v10, v2, v9}",
            """    iget-object v3, v15, Lcom/android/server/pm/InstallPackageHelper;->mCustomPlatformSignatures:[Landroid/content/pm/Signature;

    invoke-static {v1, v10, v2, v9, v3}, Lcom/android/server/pm/ScanPackageUtils;->applyPolicy(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;ILcom/android/server/pm/pkg/AndroidPackage;Z[Landroid/content/pm/Signature;)V""",
        )
        patch_call(
            "{v1, v10, v2, v5}",
            """    iget-object v3, v15, Lcom/android/server/pm/InstallPackageHelper;->mCustomPlatformSignatures:[Landroid/content/pm/Signature;

    invoke-static {v1, v10, v2, v5, v3}, Lcom/android/server/pm/ScanPackageUtils;->applyPolicy(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;ILcom/android/server/pm/pkg/AndroidPackage;Z[Landroid/content/pm/Signature;)V""",
        )
        install.replace(
            "    invoke-static/range {v0 .. v5}, Lcom/android/server/pm/ScanPackageUtils;->collectCertificatesLI(Lcom/android/server/pm/PackageSetting;Lcom/android/internal/pm/parsing/pkg/ParsedPackage;Lcom/android/server/pm/Settings$VersionInfo;ZZZ)V",
            """    invoke-static/range {v0 .. v5}, Lcom/android/server/pm/ScanPackageUtils;->collectCertificatesLI(Lcom/android/server/pm/PackageSetting;Lcom/android/internal/pm/parsing/pkg/ParsedPackage;Lcom/android/server/pm/Settings$VersionInfo;ZZZ)V

    iget-object v2, v15, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mPlatformPackage:Lcom/android/server/pm/pkg/AndroidPackage;

    iget-object v5, v15, Lcom/android/server/pm/InstallPackageHelper;->mCustomPlatformSignatures:[Landroid/content/pm/Signature;

    invoke-interface {v1}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v14

    invoke-virtual {v14}, Landroid/content/pm/SigningDetails;->getSignatures()[Landroid/content/pm/Signature;

    move-result-object v14

    invoke-static {v1, v2, v5, v14}, Lcom/android/server/pm/ScanPackageUtils;->setCustomSignatures(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;Lcom/android/server/pm/pkg/AndroidPackage;[Landroid/content/pm/Signature;[Landroid/content/pm/Signature;)V""",
            label="collectCertificatesLI setCustomSignatures call",
        )
        return

    patch_call(
        "{v1, v3, v2, v15}",
        """    iget-object v5, v14, Lcom/android/server/pm/InstallPackageHelper;->mCustomPlatformSignatures:[Landroid/content/pm/Signature;

    invoke-static {v1, v3, v2, v15, v5}, Lcom/android/server/pm/ScanPackageUtils;->applyPolicy(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;ILcom/android/server/pm/pkg/AndroidPackage;Z[Landroid/content/pm/Signature;)V""",
    )
    patch_call(
        "{v1, v10, v2, v5}",
        """    iget-object v3, v14, Lcom/android/server/pm/InstallPackageHelper;->mCustomPlatformSignatures:[Landroid/content/pm/Signature;

    invoke-static {v1, v10, v2, v5, v3}, Lcom/android/server/pm/ScanPackageUtils;->applyPolicy(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;ILcom/android/server/pm/pkg/AndroidPackage;Z[Landroid/content/pm/Signature;)V""",
    )
    install.replace(
        """    invoke-interface {v1, v4}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setSigningDetails(Landroid/content/pm/SigningDetails;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    goto :goto_16""",
        """    invoke-interface {v1, v4}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setSigningDetails(Landroid/content/pm/SigningDetails;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    iget-object v4, v14, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mPlatformPackage:Lcom/android/server/pm/pkg/AndroidPackage;

    iget-object v5, v14, Lcom/android/server/pm/InstallPackageHelper;->mCustomPlatformSignatures:[Landroid/content/pm/Signature;

    iget-object v7, v2, Lcom/android/server/pm/PackageSetting;->signatures:Lcom/android/server/pm/PackageSignatures;

    iget-object v7, v7, Lcom/android/server/pm/PackageSignatures;->mSigningDetails:Landroid/content/pm/SigningDetails;

    invoke-virtual {v7}, Landroid/content/pm/SigningDetails;->getSignatures()[Landroid/content/pm/Signature;

    move-result-object v7

    invoke-static {v1, v4, v5, v7}, Lcom/android/server/pm/ScanPackageUtils;->setCustomSignatures(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;Lcom/android/server/pm/pkg/AndroidPackage;[Landroid/content/pm/Signature;[Landroid/content/pm/Signature;)V

    goto :goto_16""",
        label="install setCustomSignatures call",
    )
    install.replace(
        """    invoke-interface {v1, v4}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setSigningDetails(Landroid/content/pm/SigningDetails;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;
    :try_end_5""",
        """    invoke-interface {v1, v4}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->setSigningDetails(Landroid/content/pm/SigningDetails;)Lcom/android/internal/pm/parsing/pkg/ParsedPackage;

    iget-object v5, v14, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v5, v5, Lcom/android/server/pm/PackageManagerService;->mPlatformPackage:Lcom/android/server/pm/pkg/AndroidPackage;

    iget-object v10, v14, Lcom/android/server/pm/InstallPackageHelper;->mCustomPlatformSignatures:[Landroid/content/pm/Signature;

    invoke-virtual {v4}, Landroid/content/pm/SigningDetails;->getSignatures()[Landroid/content/pm/Signature;

    move-result-object v4

    invoke-static {v1, v5, v10, v4}, Lcom/android/server/pm/ScanPackageUtils;->setCustomSignatures(Lcom/android/internal/pm/parsing/pkg/ParsedPackage;Lcom/android/server/pm/pkg/AndroidPackage;[Landroid/content/pm/Signature;[Landroid/content/pm/Signature;)V
    :try_end_5""",
        label="scan setCustomSignatures call",
    )


def detect_variant(install):
    if "invoke-static {v1, v10, v2, v9}, Lcom/android/server/pm/ScanPackageUtils;->applyPolicy" in install.text:
        return "qpr"
    if "invoke-static {v1, v3, v2, v15}, Lcom/android/server/pm/ScanPackageUtils;->applyPolicy" in install.text:
        return "base"
    raise RuntimeError("no supported applyPolicy call site found")


def main():
    if len(sys.argv) < 3:
        print(f"Usage: {sys.argv[0]} <EXTRACTED_SERVICES_DIRECTORY> <CERT_SIGNATURE_HEX> [qpr|base]", file=sys.stderr)
        return 1

    services = pathlib.Path(sys.argv[1])
    cert = sys.argv[2]
    variant = sys.argv[3] if len(sys.argv) > 3 else "auto"

    try:
        if not cert or len(cert) % 2:
            raise RuntimeError("invalid certificate signature")

        scan = Smali(services / PM_DIR / "ScanPackageUtils.smali")
        pm = Smali(services / PM_DIR / "PackageManagerServiceUtils.smali")
        install = Smali(services / PM_DIR / "InstallPackageHelper.smali")

        if variant == "auto":
            variant = detect_variant(install)
        if variant not in ("qpr", "base"):
            raise RuntimeError(f"unknown variant: {variant}")

        patch_apply_policy(scan)
        add_apply_policy_helpers(scan, with_platform_key=(variant == "qpr"))
        add_compare_signatures_actual(pm)
        patch_install_helper(install, cert, variant)

        for editor in (scan, pm, install):
            editor.write()
    except (OSError, RuntimeError) as error:
        print(f"- Error: {error}", file=sys.stderr)
        return 1

    print(f"- Signature verification disabled ({variant} layout).")
    return 0


if __name__ == "__main__":
    sys.exit(main())
