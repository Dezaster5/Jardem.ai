plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val releaseKeystore = providers.environmentVariable("JARDEM_ANDROID_KEYSTORE").orNull

android {
    namespace = "ai.jardem.jardem_citizen"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "ai.jardem.jardem_citizen"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    if (releaseKeystore != null) {
        signingConfigs.create("release") {
            storeFile = file(releaseKeystore)
            storePassword = providers.environmentVariable("JARDEM_ANDROID_STORE_PASSWORD").get()
            keyAlias = providers.environmentVariable("JARDEM_ANDROID_KEY_ALIAS").get()
            keyPassword = providers.environmentVariable("JARDEM_ANDROID_KEY_PASSWORD").get()
        }
    }

    buildTypes {
        debug {
            manifestPlaceholders["jardemCleartext"] = "true"
        }
        getByName("profile") {
            manifestPlaceholders["jardemCleartext"] = "true"
        }
        release {
            manifestPlaceholders["jardemCleartext"] = "false"
            signingConfig = signingConfigs.findByName("release")
        }
    }
}

flutter {
    source = "../.."
}
