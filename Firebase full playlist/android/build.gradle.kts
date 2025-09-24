buildscript {
    // Use Kotlin version directly in dependencies block
    dependencies {
        classpath("com.android.tools.build:gradle:8.2.2")  // Android Gradle Plugin
        classpath("com.google.gms:google-services:4.4.1")  // Firebase Google Services Plugin
    }

    repositories {
        google()
        mavenCentral()
    }
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// Optional: Change where build artifacts are stored
val newBuildDir = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.set(newBuildDir)

subprojects {
    val newSubprojectBuildDir = newBuildDir.dir(project.name)
    project.layout.buildDirectory.set(newSubprojectBuildDir)
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
