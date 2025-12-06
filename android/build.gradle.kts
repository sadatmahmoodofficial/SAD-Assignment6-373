allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

if (System.getenv("ANDROID_HOME") != null || rootProject.file("local.properties").exists()) {
    // Configure subprojects' buildDir only when an SDK location is available to avoid forcing evaluation of :app.
    subprojects {
        val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
        project.layout.buildDirectory.value(newSubprojectBuildDir)
    }
} else {
    // Skip configuring subprojects to avoid evaluating Android projects before the SDK is configured.
    // Avoid forcing evaluation of the :app project during root configuration because
    // that causes the Android Gradle plugin to require the SDK location (ANDROID_HOME or local.properties).
    // If you need to evaluate :app later, call evaluationDependsOn(":app") after the SDK is configured.
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
