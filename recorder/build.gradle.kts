plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    id("org.jetbrains.kotlin.plugin.compose")
}

android {
    namespace = "app.sakina.recorder"
    compileSdk = 34
    defaultConfig {
        applicationId = "app.sakina.recorder"
        minSdk = 26
        targetSdk = 34
        versionCode = 2
        versionName = "1.1.0"
    }
    // Пароль ключа не хранится в репозитории: задаётся через gradle.properties или переменные окружения.
    signingConfigs {
        create("release") {
            val pw = (project.findProperty("RECORDER_KEY_PASSWORD") as String?) ?: System.getenv("RECORDER_KEY_PASSWORD")
            if (pw != null) {
                storeFile = file("../app/sakina-release.jks")
                storePassword = pw; keyAlias = "sakina"; keyPassword = pw
            }
        }
    }
    buildTypes {
        release {
            isMinifyEnabled = false
            signingConfig = if (signingConfigs.getByName("release").storeFile != null) signingConfigs.getByName("release") else signingConfigs.getByName("debug")
        }
    }
    compileOptions { sourceCompatibility = JavaVersion.VERSION_17; targetCompatibility = JavaVersion.VERSION_17 }
    kotlinOptions { jvmTarget = "17" }
    buildFeatures { compose = true }
    lint { abortOnError = false; checkReleaseBuilds = false }
}

dependencies {
    implementation(platform("androidx.compose:compose-bom:2024.06.00"))
    implementation("androidx.core:core-ktx:1.13.1")
    implementation("androidx.activity:activity-compose:1.9.0")
    implementation("androidx.compose.ui:ui")
    implementation("androidx.compose.foundation:foundation")
    implementation("androidx.compose.material3:material3")
    implementation("androidx.compose.material:material-icons-extended")
}
