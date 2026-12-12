# HTC One M8 — Google apps built into the ROM (optional variant).
#
# Used only when the build is started with `export M8_WITH_GAPPS=true`
# (see device/htc/m8/lineage_m8.mk). Without it nothing here is read and the
# ROM is the vanilla build.
#
# Needs the official MindTheGapps tree at vendor/gapps, commit
# 68db0aa20f6f5304f1c0689f447a9f76842f9f5d (= MindTheGapps-17.0.0-arm-20261127_104200):
#   git clone https://github.com/MindTheGapps/vendor_gapps vendor/gapps
#   git -C vendor/gapps checkout 68db0aa20f6f5304f1c0689f447a9f76842f9f5d
# No Google file is stored in this directory.
#
# This list is vendor/gapps/arm/arm-vendor.mk + common/common-vendor.mk of
# that commit, with two entries replaced:
#   - com.google.android.gmssystem.prodvic            (EROFS APEX; kernel 3.4 cannot mount it)
#   - allowed_apex_com.google.android.gmssystem.xml   (lets Play update that APEX; no APEX here)
#   + PrebuiltGmsCore and its two XML files, taken out of the same APEX at
#     build time (vendor/m8-gapps/Android.bp).
# It is written out instead of inheriting arm-vendor.mk because inherited
# PRODUCT_PACKAGES cannot be filtered reliably.

ifeq ($(wildcard vendor/gapps/arm/arm-vendor.mk),)
$(error M8_WITH_GAPPS=true needs vendor/gapps (MindTheGapps vendor_gapps, commit 68db0aa2); see vendor/m8-gapps/m8-gapps.mk)
endif

PRODUCT_SOONG_NAMESPACES += \
    vendor/m8-gapps \
    vendor/gapps/arm \
    vendor/gapps/common \
    vendor/gapps/overlay

# vendor/gapps/arm/arm-vendor.mk (without the APEX)
PRODUCT_PACKAGES += \
    FamilyLinkParentalControls \
    Phonesky \
    libjni_latinimegoogle \
    SetupWizard \
    SpeechServicesByGoogle \
    Velvet \
    talkback

# Google Play Services as a plain privileged app (replaces the APEX)
PRODUCT_PACKAGES += \
    PrebuiltGmsCore \
    m8_privapp_allowlist_com.google.android.gmssystem.xml \
    m8_preinstalled_packages_com.google.android.gmssystem.xml

# vendor/gapps/common/common-vendor.mk (without allowed_apex_…xml)
PRODUCT_PACKAGES += \
    AndroidAutoStub \
    GoogleCalendarSyncAdapter \
    GoogleContactsSyncAdapter \
    GoogleFeedback \
    GooglePartnerSetup \
    GoogleServicesFramework \
    PrebuiltExchange3Google \
    com.google.android.dialer.support \
    com.google.android.dialer.support.xml \
    d2d_cable_migration_feature.xml \
    default-permissions-google.xml \
    gms_fsverity_cert.der \
    google-hiddenapi-package-allowlist.xml \
    google.xml \
    privapp-permissions-google-product.xml \
    privapp-permissions-google-system_ext.xml \
    default-permissions-mtg.xml \
    gapps.rc \
    privapp-permissions-mtg.xml \
    sysconfig-mtg.xml \
    GoogleRestore \
    Wellbeing \
    wellbeing.xml \
    GmsOverlay \
    GmsSettingsOverlay \
    GmsSettingsProviderOverlay \
    GmsSetupWizardOverlay
