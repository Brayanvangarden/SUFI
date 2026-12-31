# Entorno de desarrollo

## Requisitos observados

- Flutter instalado y disponible en PATH. La sesión de IDE aportada reportó Flutter 3.50.4 y Dart 3.14.4; `pubspec.yaml` requiere Dart `^3.13.2`.
- Android Studio/SDK y JDK 17 compatibles con configuración del proyecto. Android usa AGP 9.1.1, Kotlin plugin 2.4.0, Gradle wrapper 9.3.1 y targets JVM 17.
- El proyecto también incluye scaffolding iOS, Windows, Linux, macOS y Web; Android es la plataforma declarada inicial. La disponibilidad/build de cada plataforma no se verificó.

## Preparar

```powershell
flutter doctor
flutter pub get
flutter devices
```

Configura el Android SDK/emulador en Flutter/Android Studio. Android Gradle lee `android/local.properties` para `flutter.sdk`; es configuración local ignorada, no agregarla al repositorio ni documentar rutas personales.

## Correr y validar

```powershell
flutter run -d <device-id>
flutter analyze
flutter test
```

Para cambios Drift, revisar migración/schema y luego, si corresponde:

```powershell
dart run build_runner build --delete-conflicting-outputs
```

Antes de usar build_runner, inspecciona estado y diff porque puede sobrescribir archivos generados. No actualices dependencias masivamente. La persistencia local usa DB `sufi_database`; no eliminar datos del dispositivo para resolver un problema sin respaldo/permiso explícito.

## Identidad visual Android

Los recursos de launcher y splash se generan desde la configuración de `pubspec.yaml`:

```powershell
flutter pub get
dart run flutter_launcher_icons
dart run flutter_native_splash:create
flutter run -d <device-id>
```

El icono temporal usa un wordmark tipográfico SUFI, con verde `#2E7D32` y foreground adaptable blanco. Cuando esté disponible el logotipo oficial, reemplazar las fuentes `assets/images/logo/sufi.png`, `sufi_launcher.png` y `sufi_wordmark_white.png`, y regenerar ambos recursos.

El flujo de movimientos se validó con `flutter test --no-pub` y `flutter analyze --no-pub`; un build local `flutter build apk --debug --no-pub` terminó correctamente. Flutter mostró avisos de que su soporte futuro para Gradle 9.3.1, AGP 9.1.1 y la versión efectiva de Kotlin 2.4.10 se retirará; no se modificó el toolchain en esta feature.

## Fuentes de configuración

Restricciones: `pubspec.yaml`; versiones resueltas: `pubspec.lock`; reglas analyzer: `analysis_options.yaml`; AGP/Kotlin: `android/settings.gradle.kts`; wrapper: `android/gradle/wrapper/gradle-wrapper.properties`; opciones de compilación Android: `android/app/build.gradle.kts`.
