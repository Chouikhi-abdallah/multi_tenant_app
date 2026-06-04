plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.multi_tenant_app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.monetic.app"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    flavorDimensions += listOf("client", "env")

    productFlavors {
        create("clientA") {
            dimension = "client"
            applicationIdSuffix = ".clienta"
        }
        create("clientB") {
            dimension = "client"
            applicationIdSuffix = ".clientb"
        }
        create("dev") {
            dimension = "env"
            applicationIdSuffix = ".dev"
            resValue("string", "app_name", "App Dev")
        }
        create("preprod") {
            dimension = "env"
            applicationIdSuffix = ".preprod"
            resValue("string", "app_name", "App Preprod")
        }
        create("prod") {
            dimension = "env"
            // No suffix for prod if desired, or .prod. Let's use .prod to match the requirement exactly if it expects com.app.client.prod, but usually prod is base.
            applicationIdSuffix = ".prod"
            resValue("string", "app_name", "App")
        }
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
