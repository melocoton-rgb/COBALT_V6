# Migración a COBALT 2.0 (3105 v2.0)

El objetivo es portar todas las modificaciones exclusivas de "COBALT" (anteriormente Moon Place) desde el proyecto anterior a la nueva versión base 2.0 que has descargado, para obtener un proyecto actualizado y funcional con tus características premium y sistema de autenticación de Firebase.

## User Review Required

> [!WARNING]
> Dado que la versión base `3105` ha cambiado su estructura interna en esta v2.0 (añadiendo nuevas características y refactorizando vistas), la integración requerirá fusionar los flujos de navegación cuidadosamente. Concretamente, haremos que el arranque muestre el `CobaltSplashView` seguido del `MoonPlaceView` (Login). 

## Open Questions

1. **Flujo post-login**: En el proyecto original COBALT, tras iniciar sesión, solo veías el selector de parches V1F y V2FX, ocultando la interfaz original de la app 3105 (el navegador de archivos, cleaner, etc.). ¿Quieres mantenerlo así o prefieres que tras hacer login el usuario tenga acceso a las nuevas funciones de la v2.0 de 3105 combinadas con tus parches?
2. **Archivos Base de Firebase**: ¿Deberíamos copiar los archivos de configuración de Firebase/Supabase (ej. la carpeta `admin-panel/`) tal cual al nuevo directorio, o solo centrarnos en el código de iOS?
3. **Nombre del Proyecto**: Para mantener organizado tu escritorio, he copiado los archivos de la v2.0 a `c:\Users\Enyell\Desktop\Cobalt Source\3105_v2`. ¿Te parece bien usar esa carpeta para trabajar la nueva versión y así conservar la antigua intacta como respaldo?

## Proposed Changes

La migración se realizará volcando los archivos personalizados desde `Cobalt Source1` hacia `3105_v2`. 

---

### UI & Branding Components
Migrar y adaptar las vistas que construyen la identidad Cobalt.

#### [NEW] [MoonLogoView.swift](file:///c:/Users/Enyell/Desktop/Cobalt%20Source/3105_v2/ThreeOneOSFive/views/MoonLogoView.swift)
#### [NEW] [CobaltSplashView.swift](file:///c:/Users/Enyell/Desktop/Cobalt%20Source/3105_v2/ThreeOneOSFive/views/CobaltSplashView.swift)
#### [NEW] [MoonParticleField.swift](file:///c:/Users/Enyell/Desktop/Cobalt%20Source/3105_v2/ThreeOneOSFive/views/MoonParticleField.swift)
#### [NEW] [MoonPlaceTheme.swift](file:///c:/Users/Enyell/Desktop/Cobalt%20Source/3105_v2/ThreeOneOSFive/views/MoonPlaceTheme.swift)
#### [NEW] [MoonPlaceWelcomeView.swift](file:///c:/Users/Enyell/Desktop/Cobalt%20Source/3105_v2/ThreeOneOSFive/views/MoonPlaceWelcomeView.swift)
#### [NEW] [MoonPlaceView.swift](file:///c:/Users/Enyell/Desktop/Cobalt%20Source/3105_v2/ThreeOneOSFive/views/MoonPlaceView.swift)
#### [NEW] `Assets.xcassets/MoonLogo.imageset`

---

### Authentication & Firebase Logic
Copiar la lógica de validación de llaves.

#### [NEW] [FirebaseAuthenticationClient.swift](file:///c:/Users/Enyell/Desktop/Cobalt%20Source/3105_v2/ThreeOneOSFive/helpers/FirebaseAuthenticationClient.swift)
#### [NEW] [KeyAuthConfiguration.swift](file:///c:/Users/Enyell/Desktop/Cobalt%20Source/3105_v2/ThreeOneOSFive/helpers/KeyAuthConfiguration.swift)
#### [NEW] [MoonKeyValidator.swift](file:///c:/Users/Enyell/Desktop/Cobalt%20Source/3105_v2/ThreeOneOSFive/helpers/MoonKeyValidator.swift)

---

### Core App Navigation & Settings
Adaptar los puntos de entrada para forzar el login y el tema visual, y agregar las configuraciones personalizadas de Enyell Dev.

#### [MODIFY] [ContentView.swift](file:///c:/Users/Enyell/Desktop/Cobalt%20Source/3105_v2/ThreeOneOSFive/ContentView.swift)
#### [MODIFY] [SettingsView.swift](file:///c:/Users/Enyell/Desktop/Cobalt%20Source/3105_v2/ThreeOneOSFive/views/SettingsView.swift)
#### [MODIFY] [App.swift](file:///c:/Users/Enyell/Desktop/Cobalt%20Source/3105_v2/ThreeOneOSFive/App.swift)

---

### App Configuration (Info.plist & Xcode Project)
Actualizar el ID, nombre y añadir referencias al proyecto para que compile correctamente.

#### [MODIFY] [Info.plist](file:///c:/Users/Enyell/Desktop/Cobalt%20Source/3105_v2/ThreeOneOSFive/Info.plist)
#### [MODIFY] [project.pbxproj](file:///c:/Users/Enyell/Desktop/Cobalt%20Source/3105_v2/ThreeOneOSFive.xcodeproj/project.pbxproj)

## Verification Plan

### Automated Tests
- Validaremos la estructura del proyecto y los imports verificando que las referencias en el `.pbxproj` apunten correctamente a los nuevos archivos.

### Manual Verification
1. Verificaremos que el flujo inicial comience con la animación `CobaltSplashView`.
2. Verificaremos que se requiera la clave y que la conexión (simulada o real) a `MoonKeyValidator` funcione.
3. Se confirmará que tras autenticarse, la UI respete el modo seleccionado por ti.
