// android/app/build.gradle.kts (App-Level - Kotlin DSL)

plugins {
    id("com.android.application")
    id("dev.flutter.flutter-gradle-plugin")
    
    // ➡️ ✅ การแก้ไข: เพิ่ม Kotlin Plugin เพื่อแก้ Unresolved reference
    id("org.jetbrains.kotlin.android") 
    
    // ถูกต้อง: Apply Google Services โดยไม่ใส่ version
    id("com.google.gms.google-services") 
}

android {
    namespace = "com.example.w12" 
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    // ➡️ ส่วนนี้จะใช้งานได้ทันทีหลังเพิ่ม Kotlin Plugin
    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.example.w12" 
        minSdk = flutter.minSdkVersion 
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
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

dependencies {
    // Import the Firebase BoM
    implementation(platform("com.google.firebase:firebase-bom:34.4.0"))

    // Dependencies สำหรับ Firebase Core และ Analytics
    implementation("com.google.firebase:firebase-analytics")
}
