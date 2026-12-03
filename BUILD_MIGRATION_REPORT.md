# Android Build Migration Report

## Summary

Updated the Android build configuration and Flutter dependencies to address Gradle migration errors, removed Android v1 embedding references, NDK requirements, and the release R8 missing-class error.

## Android build configuration

- Migrated Flutter Gradle integration to the declarative plugin DSL.
- Updated Android Gradle Plugin to 8.9.1, Gradle wrapper to 8.11.1, and Kotlin Gradle Plugin to 2.2.0.
- Set the app namespace to `com.example.pregancy`, compile SDK to 36, and NDK to 27.0.12077973.
- Added compatibility configuration for `firebase_ml_model_downloader` BuildConfig generation.
- Added namespaces for `flutter_phone_direct_caller` and `open_file`.
- Aligned `flutter_phone_direct_caller` Java compilation with JVM 17.
- Increased Gradle heap to 4 GB and disabled Kotlin incremental compilation to address the reported memory and cross-drive cache errors.

## Flutter and Android dependencies

- Raised the project Dart SDK constraint to `>=3.9.0 <4.0.0`.
- Updated `tflite_flutter` to 0.11.0 and constrained `win32` to 5.5.1 or newer to remove references to `UnmodifiableUint8ListView`.
- Updated geocoding to 4.0.0; the lockfile resolves `geocoding_android` 4.0.1.
- Updated Google Maps to 2.14.2 and pinned `google_maps_flutter_android` to 2.18.4.
- Updated image picker to 1.2.2; the lockfile resolves `image_picker_android` 0.8.13+17.
- Updated path provider to 2.1.5; the lockfile resolves `path_provider_android` 2.2.23.
- Updated shared preferences to 2.5.5; the lockfile resolves `shared_preferences_android` 2.4.23.
- Updated URL launcher to 6.3.2 and pinned `url_launcher_android` to 6.3.29.
- Pinned `flutter_plugin_android_lifecycle` to 2.0.32 for the Flutter 3.35 / Dart 3.9 toolchain.
- Added `tensorflow-lite-gpu-api` 2.11.0 to resolve R8's missing `GpuDelegateFactory.Options` class.

## Verification status

The dependency lockfile contains the versions listed above. Debug and release builds have not completed successfully after all changes, so a final APK build remains to be verified. The latest reported issue was the R8 missing GPU API class; the matching API dependency has since been added.

Two modified Dart files were present in the workspace during this work and were not changed as part of the Android build fixes: `lib/patient/cubit/ProfilePatient/patientprofile_cubit.dart` and `lib/shared_screen/change_profile_screen.dart`.
