pluginManagement { repositories { google(); mavenCentral(); gradlePluginPortal() } }
dependencyResolutionManagement { repositories { google(); mavenCentral(); maven("https://jitpack.io") { content { includeGroup("com.github.k2-fsa") } } } }
rootProject.name = "Quran"
include(":app")
include(":recorder")
