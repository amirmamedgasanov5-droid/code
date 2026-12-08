plugins {
    id("com.android.application")
}

android {
    namespace = "com.varreferee.app"
    compileSdk = 34

    defaultConfig {
        applicationId = "com.varreferee.app"
        minSdk = 29
        targetSdk = 34
        versionCode = 1
        versionName = "1.0"
    }

    buildTypes {
        release {
            isMinifyEnabled = false
            // Подпись отладочным ключом, чтобы APK сразу устанавливался на телефон
            signingConfig = signingConfigs.getByName("debug")
        }
    }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
}
