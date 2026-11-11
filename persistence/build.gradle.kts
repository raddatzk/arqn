import org.jetbrains.kotlin.gradle.dsl.JvmTarget
import org.jetbrains.kotlin.gradle.dsl.KotlinVersion

plugins {
    kotlin("jvm") version "2.3.20"
}

group = "arqn"
version = "0.1.0-SNAPSHOT"

val mpsHome: String by project
val mpsLib = file("$mpsHome/lib")

repositories {
    mavenCentral()
}

dependencies {
    // Everything comes from the MPS installation at runtime: MPS API, IntelliJ platform,
    // snakeyaml-engine and the Kotlin stdlib. Nothing is bundled into the plugin.
    compileOnly(fileTree(mpsLib) { include("*.jar") })

    testImplementation(fileTree(mpsLib) { include("*.jar") })
    testImplementation(platform("org.junit:junit-bom:6.0.3"))
    testImplementation("org.junit.jupiter:junit-jupiter")
    testRuntimeOnly("org.junit.platform:junit-platform-launcher")
}

java {
    toolchain { languageVersion = JavaLanguageVersion.of(21) }
}

kotlin {
    jvmToolchain(21)
    compilerOptions {
        jvmTarget = JvmTarget.JVM_21
        // Stay at or below the Kotlin stdlib shipped with MPS.
        apiVersion = KotlinVersion.KOTLIN_2_2
        languageVersion = KotlinVersion.KOTLIN_2_2
    }
}

tasks.test {
    useJUnitPlatform()
}

tasks.jar {
    archiveFileName = "arqn-persistence.jar"
}

// MPS/IntelliJ plugin layout: arqn-persistence/lib/arqn-persistence.jar (plugin.xml inside the jar).
val buildPlugin by tasks.registering(Zip::class) {
    group = "build"
    description = "Packages the MPS plugin zip for 'Install Plugin from Disk'."
    archiveFileName = "arqn-persistence.zip"
    destinationDirectory = layout.buildDirectory.dir("distributions")
    from(tasks.jar) { into("arqn-persistence/lib") }
}

// ---------------------------------------------------------------- command line (arqn.cli)
// Reports, system diagrams and attack trees from the YAML files, without MPS: for scripts and CI.
// The CLI needs only the Kotlin stdlib, snakeyaml-engine and the Markdown parser, which MPS ships for the plugin.
val cliRuntime by configurations.creating

dependencies {
    cliRuntime("org.jetbrains.kotlin:kotlin-stdlib:2.3.20")
    cliRuntime("org.snakeyaml:snakeyaml-engine:2.9")
    // Markdown descriptions in reports
    cliRuntime("org.jetbrains:markdown-jvm:0.7.3")
}

val cliScripts by tasks.registering {
    val dir = layout.buildDirectory.dir("cli-scripts")
    outputs.dir(dir)
    doLast {
        val bin = dir.get().asFile.resolve("bin").apply { mkdirs() }
        bin.resolve("arqn").apply {
            writeText(
                """
                |#!/bin/sh
                |# arqn command line: reports, system diagrams and attack trees of an arqn model.
                |DIR="${'$'}(cd "${'$'}(dirname "${'$'}0")/.." && pwd)"
                |exec "${'$'}{JAVA:-java}" -cp "${'$'}DIR/lib/*" arqn.cli.ArqnCliKt "${'$'}@"
                |""".trimMargin()
            )
            setExecutable(true)
        }
        bin.resolve("arqn.bat").writeText(
            "@echo off\r\nset DIR=%~dp0..\r\nif \"%JAVA%\"==\"\" set JAVA=java\r\n\"%JAVA%\" -cp \"%DIR%\\lib\\*\" arqn.cli.ArqnCliKt %*\r\n"
        )
    }
}

val cliDist by tasks.registering(Zip::class) {
    group = "distribution"
    description = "Packages the arqn command line: bin/arqn and its jars."
    archiveFileName = "arqn-cli.zip"
    destinationDirectory = layout.buildDirectory.dir("distributions")
    into("arqn-cli") {
        from(cliScripts)
        from(tasks.jar) { into("lib") }
        from(cliRuntime) { into("lib") }
    }
}

val installCli by tasks.registering(Sync::class) {
    group = "distribution"
    description = "Installs the arqn command line into build/cli (run build/cli/bin/arqn)."
    into(layout.buildDirectory.dir("cli"))
    from(cliScripts)
    from(tasks.jar) { into("lib") }
    from(cliRuntime) { into("lib") }
}

// ---------------------------------------------------------------- shipped models
// Models arqn ships (language design §5f): ISO 26262 is fixed by the standard, so it comes with the
// plugin, read-only, together with the common risk scale it places its ASILs on. The source is
// docs/examples; the jar carries a copy under arqn/builtin/ with an index of its files.
val builtinModels = listOf("Methods.ISO-26262", "Catalogs.CommonRiskScale")

val builtinResources by tasks.registering {
    val examples = layout.projectDirectory.dir("../docs/examples")
    val out = layout.buildDirectory.dir("builtin")
    val models = builtinModels.toList()
    inputs.files(models.map { examples.dir(it) })
    outputs.dir(out)
    doLast {
        val target = out.get().asFile.resolve("arqn/builtin").apply { deleteRecursively(); mkdirs() }
        val index = StringBuilder()
        for (model in models) {
            val source = examples.dir(model).asFile
            source.walkTopDown().filter { it.isFile && !it.name.startsWith(".") }.sortedBy { it.path }.forEach { f ->
                val relative = f.relativeTo(source).invariantSeparatorsPath
                f.copyTo(target.resolve("$model/$relative"), overwrite = true)
                index.append("$model/$relative\n")
            }
        }
        target.resolve("index.txt").writeText(index.toString())
    }
}

sourceSets.main { resources.srcDir(builtinResources) }
