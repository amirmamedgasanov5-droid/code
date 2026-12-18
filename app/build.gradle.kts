import java.util.Properties

plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    id("org.jetbrains.kotlin.plugin.compose")
}

if (file("google-services.json").exists()) apply(plugin = "com.google.gms.google-services")

android {
    namespace = "app.sakina.reader"
    compileSdk = 34

    defaultConfig {
        applicationId = "app.sakina.learn"
        minSdk = 26
        targetSdk = 34
        versionCode = 4
        versionName = "0.1.0-beta4"
        ndk { abiFilters += ((project.findProperty("abiOnly") as String?)?.let { listOf(it) } ?: listOf("arm64-v8a", "armeabi-v7a")) }
    }

    signingConfigs {
        create("release") {
            // Ключ и пароли лежат только у владельца: app/sakina-release.jks и app/keystore.properties, в репозиторий не попадают.
            val kp = Properties().also { p -> file("keystore.properties").takeIf { it.exists() }?.inputStream()?.use { p.load(it) } }
            storeFile = file(kp.getProperty("storeFile", "sakina-release.jks"))
            storePassword = kp.getProperty("storePassword")
            keyAlias = kp.getProperty("keyAlias", "sakina")
            keyPassword = kp.getProperty("keyPassword")
        }
    }

    buildTypes {
        release {
            isMinifyEnabled = false
            isShrinkResources = false
            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")
            signingConfig = signingConfigs.getByName("release")
        }
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions { jvmTarget = "17" }
    buildFeatures { compose = true }
    packaging {
        resources.excludes += "/META-INF/{AL2.0,LGPL2.1}"
        resources.excludes += "org/bouncycastle/pqc/**/*.properties"
        jniLibs.useLegacyPackaging = true
    }
    testOptions { unitTests { isIncludeAndroidResources = true; isReturnDefaultValues = true } }
    lint { abortOnError = false; checkReleaseBuilds = false }
}

dependencies {
    val composeBom = platform("androidx.compose:compose-bom:2024.06.00")
    implementation("com.github.k2-fsa:sherpa-onnx:v1.12.21")
    implementation("com.tom-roush:pdfbox-android:2.0.27.0")
    implementation(composeBom)
    implementation(platform("com.google.firebase:firebase-bom:33.5.1"))
    implementation("com.google.firebase:firebase-auth")
    implementation("com.google.firebase:firebase-firestore")
    implementation("androidx.core:core-ktx:1.13.1")
    implementation("androidx.activity:activity-compose:1.9.0")
    implementation("androidx.lifecycle:lifecycle-runtime-compose:2.8.3")
    implementation("androidx.lifecycle:lifecycle-viewmodel-compose:2.8.3")
    implementation("androidx.navigation:navigation-compose:2.7.7")
    implementation("androidx.compose.ui:ui")
    implementation("androidx.compose.foundation:foundation")
    implementation("androidx.compose.material3:material3")
    implementation("androidx.compose.material:material-icons-extended")
    implementation("androidx.media3:media3-exoplayer:1.3.1")
    implementation("androidx.media3:media3-session:1.3.1")
    implementation("androidx.media3:media3-datasource-okhttp:1.3.1")
    testImplementation("junit:junit:4.13.2")
    testImplementation("org.robolectric:robolectric:4.13")
    testImplementation("androidx.test:core:1.5.0")
    testImplementation("androidx.test.ext:junit:1.1.5")
    testImplementation("androidx.compose.ui:ui-test-junit4")
    debugImplementation("androidx.compose.ui:ui-test-manifest")
}
