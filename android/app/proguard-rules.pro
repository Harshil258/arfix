# Flutter Proguard Rules
# Custom rules can be added here.
# Flutter's own AOT compiler and plugins provide their own Proguard rules automatically.

# ── Firebase Component Discovery (used by ML Kit under R8 full mode) ──────
# firebase-components:16.1.0 ships `-keep class * implements ...ComponentRegistrar`
# without `{ <init>(); }`, so R8 full mode strips the no-arg constructors of
# BarcodeRegistrar, VisionCommonRegistrar, and CommonComponentRegistrar.
# Without those registrars, BarcodeScanning.getClient() crashes with NPE on
# com.google.mlkit.vision.barcode.internal.zzg.zzb(BarcodeScannerOptions).
-keep class * implements com.google.firebase.components.ComponentRegistrar {
    <init>();
    public java.util.List getComponents();
}
-keep class com.google.firebase.components.** { *; }

# ── mobile_scanner & ML Kit Barcode Scanning ──────────────────────────────
# mobile_scanner 7.2.0's consumer proguard file uses single-star
# `com.google.mlkit.*` / `com.google.photos.*`, missing nested subpackages.
-keep class dev.steenbakker.mobile_scanner.** { *; }
-dontwarn dev.steenbakker.mobile_scanner.**

-keep class com.google.mlkit.** { *; }
-dontwarn com.google.mlkit.**

-keep class com.google.android.gms.internal.mlkit_vision_barcode.** { *; }
-keep class com.google.android.gms.internal.mlkit_vision_barcode_bundled.** { *; }
-keep class com.google.android.gms.internal.mlkit_vision_common.** { *; }
-keep class com.google.android.gms.internal.mlkit_common.** { *; }
-keep class com.google.android.gms.internal.mlkit_code_scanner.** { *; }
-keep class com.google.android.gms.vision.** { *; }
-keep class com.google.android.libraries.barhopper.** { *; }
-keep class com.google.android.odml.** { *; }
-keep class com.google.photos.** { *; }

# ── CameraX & DataTransport Reflective Entry Points ───────────────────────
-keep public class androidx.camera.camera2.Camera2Config$DefaultProvider { *; }
-keep class com.google.android.datatransport.cct.CctBackendFactory {
    <init>();
}

# ── Native methods, Enums & Reflection Attributes ─────────────────────────
-keepclassmembers class * {
    native <methods>;
}
-keepclassmembers class * extends java.lang.Enum {
    <fields>;
    public static **[] values();
    public static ** valueOf(java.lang.String);
}
-keepattributes *Annotation*,Signature,InnerClasses,EnclosingMethod
