plugins {
    id("com.android.application")
}

android {
    testOptions { unitTests { isIncludeAndroidResources = true } }
    lint { abortOnError = false; checkReleaseBuilds = false }
    signingConfigs {
        create("release") {
            storeFile = file("sakina-release.jks")
            storePassword = "sakina2026"
            keyAlias = "sakina"
            keyPassword = "sakina2026"
        }
    }
    buildTypes {
        release {
            isMinifyEnabled = true
            isShrinkResources = false
            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")
            signingConfig = signingConfigs.getByName("release")
        }
    }
    namespace = "app.sakina.reader"
    compileSdk = 34
    defaultConfig {
        applicationId = "app.sakina.reader"
        minSdk = 21
        targetSdk = 28
        versionCode = 1
        versionName = "1.0"
        multiDexEnabled = true
    }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    lint { abortOnError = false }
}

dependencies {
    testImplementation("junit:junit:4.13.2")
    testImplementation("org.robolectric:robolectric:4.13")
    implementation(platform("org.jetbrains.kotlin:kotlin-bom:1.8.22"))
    implementation("androidx.appcompat:appcompat:1.6.1")
    implementation("com.google.android.material:material:1.9.0")
    implementation("androidx.recyclerview:recyclerview:1.3.2")
    implementation("androidx.viewpager:viewpager:1.0.0")
    implementation("androidx.fragment:fragment:1.6.2")
    implementation("androidx.media:media:1.6.0")
    implementation("androidx.cursoradapter:cursoradapter:1.0.0")
    implementation("androidx.drawerlayout:drawerlayout:1.2.0")
    implementation("androidx.coordinatorlayout:coordinatorlayout:1.2.0")
    implementation("androidx.multidex:multidex:2.0.1")
    implementation("com.squareup.okhttp3:okhttp:3.14.9")
    implementation("com.google.android.gms:play-services-base:18.2.0")
    implementation("com.google.android.gms:play-services-auth:20.7.0")
    implementation("com.nex3z:flow-layout:1.3.4-beta01")
    implementation("io.apptik.widget:multislider:1.3")
    implementation("com.github.msarhan:ummalqura-calendar:2.0.2")
    implementation("com.ToxicBakery.viewpager.transforms:view-pager-transforms:2.0.24")
}

tasks.withType<JavaCompile>().configureEach { options.compilerArgs.addAll(listOf("-Xmaxerrs", "5000", "-Xlint:none")) }
