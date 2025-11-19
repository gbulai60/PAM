plugins {
    id("com.android.application")
    id("kotlin-android")
    // Flutter plugin trebuie pus după Android + Kotlin
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.laboratorul_unu"

    // Forcează valorile ca să nu mai dea eroare Flutter / Gradle
    compileSdk = 34
    buildToolsVersion = "34.0.0"

    ndkVersion = flutter.ndkVersion

    defaultConfig {
        applicationId = "com.example.laboratorul_unu"
        minSdk = flutter.minSdkVersion
        targetSdk = 34

        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    compileOptions {
        // IMPORTANT: Flutter 3.35 folosește încă Java 17 ca default
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = "17"
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
