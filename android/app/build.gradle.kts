plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
}

// Número da versão: o do build no GitHub Actions (GITHUB_RUN_NUMBER); localmente, 1
val runNo = (System.getenv("GITHUB_RUN_NUMBER") ?: "1").toInt()

android {
    namespace = "com.madcataudiolab.madcateq"
    compileSdk = 35

    defaultConfig {
        applicationId = "com.madcataudiolab.madcateq"
        minSdk = 26
        targetSdk = 35
        versionCode = runNo
        versionName = "1.0.$runNo"
    }

    // Assinatura fixa (secrets do repositório): sem ela, cada APK sai com uma chave diferente e o Android
    // não aceita instalar uma versão nova por cima (teria de desinstalar e perder Customs e FR).
    val ks = System.getenv("MC_KEYSTORE_FILE")
    signingConfigs {
        if (ks != null && file(ks).exists()) {
            create("madcat") {
                storeFile = file(ks)
                storePassword = System.getenv("MC_KEYSTORE_PASS")
                keyAlias = System.getenv("MC_KEY_ALIAS") ?: "madcateq"
                keyPassword = System.getenv("MC_KEYSTORE_PASS")
            }
        }
    }

    buildTypes {
        release {
            isMinifyEnabled = false
            signingConfig = signingConfigs.findByName("madcat") ?: signingConfigs.getByName("debug")
        }
    }
    buildFeatures { buildConfig = true }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions { jvmTarget = "17" }
}

// O app embute o index.html da raiz do repositório (o mesmo do site): editar o HTML e fazer push gera o APK novo.
abstract class CopyHtml : DefaultTask() {
    @get:InputFile abstract val html: RegularFileProperty
    @get:OutputDirectory abstract val outDir: DirectoryProperty
    @TaskAction fun run() {
        val d = outDir.get().asFile
        d.mkdirs()
        html.get().asFile.copyTo(File(d, "index.html"), overwrite = true)
    }
}
val copyHtml = tasks.register<CopyHtml>("copyMadCatHtml") {
    html.set(rootProject.layout.projectDirectory.file("../index.html"))
}
androidComponents {
    onVariants { v -> v.sources.assets?.addGeneratedSourceDirectory(copyHtml, CopyHtml::outDir) }
}

dependencies {
    implementation("androidx.appcompat:appcompat:1.7.0")
    implementation("androidx.core:core-ktx:1.15.0")
    implementation("androidx.activity:activity-ktx:1.9.3")
    implementation("androidx.webkit:webkit:1.12.1")
}
