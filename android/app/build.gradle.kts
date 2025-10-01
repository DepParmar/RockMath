plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.rockmath"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "27.0.12077973"  // Updated to fix plugin compatibility

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.example.rockmath"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        
        // Developer and app metadata
        manifestPlaceholders["developerName"] = "Deep A Parmar"
        manifestPlaceholders["developerEmail"] = "daptechsol@gmail.com"
        manifestPlaceholders["companyName"] = "DAP Tech Solutions"
    }

    signingConfigs {
        create("release") {
            // Add your release signing configuration here if needed
            // For now, using debug config
        }
    }

    buildTypes {
        release {
            isMinifyEnabled = false
            isShrinkResources = false  // Disable resource shrinking to fix the build error
            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")
            // Use debug signing for now - replace with your release config when ready
            signingConfig = signingConfigs.getByName("debug")
        }
    }

    // Custom APK naming with app name and version
    applicationVariants.all {
        outputs.all {
            val appName = "RockMath"
            val buildType = buildType.name
            val versionName = versionName
            val versionCode = versionCode
            
            // Format: AppName-v1.0.0(1)-release.apk
            (this as com.android.build.gradle.internal.api.BaseVariantOutputImpl)
                .outputFileName = "${appName}-v${versionName}(${versionCode})-${buildType}.apk"
        }
    }
}

flutter {
    source = "../.."
}