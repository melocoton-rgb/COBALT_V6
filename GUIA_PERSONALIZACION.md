# GUÍA DE PERSONALIZACIÓN — COBALT V2
> Documentación técnica para modificar, personalizar y compilar el proyecto.
> Basada en análisis directo del código fuente real. No se inventó información.

---

## ESTRUCTURA REAL DEL PROYECTO

```
3105_v2/
├── .github/workflows/build-ipa.yml     ← Pipeline CI/CD (compila y genera IPA)
├── CHANGELOG.md
├── LICENSE / README.md / README.vi.md
├── THIRD_PARTY_NOTICES.md
├── docs/
│   ├── images/ (app-icon, cleaner, home, patches .png)
│   ├── PATCH_GUIDE.md / PATCH_GUIDE.vi.md
│   └── releases/
├── ThreeOneOSFive.xcodeproj/
│   └── project.pbxproj                 ← Configuración de compilación (CRÍTICO)
└── ThreeOneOSFive/
    ├── App.swift                        ← Punto de entrada
    ├── ContentView.swift               ← Navegación principal
    ├── Info.plist                      ← Metadatos del bundle iOS
    ├── ThreeOneOSFive-Bridging-Header.h
    ├── Assets.xcassets/
    │   ├── AppIcon.appiconset/AppIcon-1024.png   ← Ícono 1024×1024
    │   ├── CobaltLogo.imageset/CobaltLogo.png    ← Logo del panel
    │   ├── FFNormal.imageset/FFNormal.png         ← Imagen FREE FIRE TH
    │   └── FFMax.imageset/FFMax.png               ← Imagen FREE FIRE MAX
    ├── en.lproj/Localizable.strings    ← TODOS los textos de la interfaz
    ├── vi.lproj/Localizable.strings    ← Textos en vietnamita
    ├── zh-Hans.lproj/Localizable.strings ← Textos en chino
    ├── exploit/                         ← Código C del exploit (NO TOCAR)
    ├── kexploit/                        ← Kernel exploit ObjC (NO TOCAR)
    ├── helpers/
    │   ├── KeyAuthConfiguration.swift  ← Credenciales Supabase (⚠️ sensible)
    │   ├── Utils.swift                 ← Info dispositivo + Update checker
    │   ├── SupportPolicy.swift         ← Versiones iOS soportadas
    │   ├── PatchProjectModels.swift    ← Modelos de datos de patches
    │   ├── DevicePatchService.swift    ← Aplica patches al dispositivo
    │   ├── PackageRepositoryModels.swift ← URL del catálogo por defecto
    │   ├── DisplayIdentity.m           ← Identidad interna (NO TOCAR)
    │   └── ... (otros helpers)
    └── views/
        ├── MoonPlaceView.swift         ← Panel de control + definición de patches
        ├── OnboardingView.swift        ← Pantalla de bienvenida
        ├── SettingsView.swift          ← Ajustes + créditos
        ├── DesignSystem.swift          ← Colores y tema de la app
        └── MoonPlaceTheme.swift        ← Tema visual del panel
```

---

## SECCIÓN 2 — CAMBIAR EL NOMBRE / IDENTIDAD

> ⚠️ Hay **5 lugares obligatorios**. Deben cambiarse TODOS para que el firmador muestre el nombre correcto.

### 2.1 — INFOPLIST_KEY_CFBundleDisplayName (CRÍTICO — lo que eSign/GBox leen)
```
Archivo:  ThreeOneOSFive.xcodeproj/project.pbxproj
Líneas:   ~501 (Debug) y ~535 (Release)
Valor actual: "COBALT V2"
Nota: Aparece DOS veces. Cambiar ambas.
Impacto: MÁXIMO — sobreescribe Info.plist en compilación. El firmador lo lee del binario.
```

### 2.2 — CFBundleDisplayName y CFBundleName
```
Archivo:  ThreeOneOSFive/Info.plist
Líneas:   8 y 16
Claves:   CFBundleDisplayName y CFBundleName
Valor actual: COBALT V2
```

### 2.3 — PRODUCT_NAME
```
Archivo:  ThreeOneOSFive.xcodeproj/project.pbxproj
Líneas:   ~515 (Debug) y ~549 (Release)
Valor actual: "COBALT V2"
Efecto: Nombre de la carpeta .app generada
```

### 2.4 — Nombre del target en PBXNativeTarget
```
Archivo:  ThreeOneOSFive.xcodeproj/project.pbxproj
Bloque:   3105A500 (PBXNativeTarget)
Variables: name y productName
Valor actual: "COBALT V2"
```

### 2.5 — Scheme en GitHub Actions
```
Archivo:  .github/workflows/build-ipa.yml
Línea:    24
Variable: -scheme "COBALT V2"
Nota: DEBE coincidir exactamente con el nombre del target de Xcode.
```

### 2.6 — Textos de bienvenida (onboarding)
```
Archivo:  ThreeOneOSFive/en.lproj/Localizable.strings
Claves:
  "onboarding.welcome_title"   = "Welcome to COBALT"       ← línea 34
  "onboarding.welcome_message" = "Developed by ENYELL TOOLS" ← línea 35
  "onboarding.welcome_badge"   = "Official COBALT identity" ← línea 36
Repetir cambio en vi.lproj y zh-Hans.lproj.
```

### 2.7 — Nombre hardcodeado en Settings
```
Archivo:  ThreeOneOSFive/views/SettingsView.swift
Línea:    20
Código:   Text("3105")
⚠️ Este texto todavía dice "3105". Cambiar a "COBALT V2".
```

### 2.8 — Nombre del IPA de salida
```
Archivo:  .github/workflows/build-ipa.yml
Líneas:   40 y 45-46
Cambiar:  COBALT_V2.ipa → NUEVO_NOMBRE.ipa (solo el nombre del archivo)
```

### 2.9 — URLs del update checker
```
Archivo:  ThreeOneOSFive/helpers/Utils.swift
Líneas:   133-134
Claves:   AppUpdateChecker.apiURL y fallbackURL
Valor:    api.github.com/repos/EnyellValdez/COBALT_v2/...
```

### ⚠️ NO CAMBIAR — Bundle Identifier
```
Archivo:  ThreeOneOSFive/Info.plist
Línea:    12
Clave:    CFBundleIdentifier
Valor:    com.apple.mobile.MobileHouseArrest
RAZÓN:    Este bundle ID es necesario para el exploit. Cambiarlo rompe la app.
```

### ⚠️ Credenciales sensibles detectadas
```
Ubicación: ThreeOneOSFive/helpers/KeyAuthConfiguration.swift — líneas 9-13
Contenido: URL del proyecto Supabase + anon key JWT (backend de autenticación)
Recomendación: No compartir este archivo públicamente.
```

---

## SECCIÓN 3 — PATCHES DEL PANEL DE CONTROL

### Cómo funciona

El panel tiene 2 perfiles: **FREE FIRE TH** y **FREE FIRE MAX**.
Cada perfil tiene patches de tipo **DOLORES** y **HACHES**.
Los patches NO son archivos .3105 en el código fuente — son botones que **buscan**
archivos .3105 instalados en el dispositivo por nombre/alias.

### Dónde están definidos
```
Archivo:  ThreeOneOSFive/views/MoonPlaceView.swift
Líneas:   28–47
Enum:     MoonPlaceCatalog
```

### Tabla de patches actuales

| ID interno | Nombre visible | Modo | Aliases (busca en nombre del .3105) |
|-----------|---------------|------|-------------------------------------|
| v1f-dolor-cabeza | Dolor cabeza | FREE FIRE TH | CABEZA ANTENA FFTH, CABEZA SN |
| v1f-dolor-cuello | Dolor cuello | FREE FIRE TH | CUELLO DUMMY V1 |
| v1f-dolor-pecho  | Dolor pecho  | FREE FIRE TH | PECHO DUMMY V1 |
| v2fx-dolor-cabeza| Dolor cabeza | FREE FIRE MAX | AIMBOT MOON CABEZA, CABEZA SN |
| v2fx-dolor-cuello| Dolor cuello | FREE FIRE MAX | CUELLO DUMMY V2 |
| v2fx-dolor-pecho | Dolor pecho  | FREE FIRE MAX | PECHO DUMMY V2 |
| v1f-h-verde | H verde | FREE FIRE TH | H VERDE DUMMY V1 |
| v1f-h-rojo  | H rojo  | FREE FIRE TH | H ROJO DUMMY V1 |
| v1f-h-pj    | H Pj    | FREE FIRE TH | H PJ DUMMY V1 |
| v2fx-h-verde| H verde | FREE FIRE MAX | H VERDE DUMMY V2 |
| v2fx-h-rojo | H rojo  | FREE FIRE MAX | H ROJO DUMMY V2 |
| v2fx-h-pj   | H Pj    | FREE FIRE MAX | H PJ DUMMY V2 |

### Nombre visible vs ID interno
- **title** (nombre visible) → Se puede cambiar libremente.
- **id** (ID interno) → NO cambiar si hay usuarios con el patch activo.
- **aliases** → NO cambiar a menos que también renombres los archivos .3105.

### Cómo renombrar un patch
```
Archivo:  ThreeOneOSFive/views/MoonPlaceView.swift
Buscar:   .init(id: "v1f-dolor-cabeza", title: "Dolor cabeza", ...
Cambiar:  Solo el campo title → title: "Nuevo Nombre"
NO tocar: id, aliases, excludedAliases, mode
```

### Cómo cambiar nombre de perfil (FREE FIRE TH / MAX)
```
Archivo:  ThreeOneOSFive/views/MoonPlaceView.swift
Líneas:   3–11 (enum MoonPlaceMode)
case v1f = "FREE FIRE TH"   ← cambiar el texto
case v2fx = "FREE FIRE MAX" ← cambiar el texto
```

---

## SECCIÓN 4 — DÓNDE SE COLOCAN LOS PATCHES

Los archivos .3105 **no van en el código fuente**. Son instalados por el usuario en el dispositivo:

```
On My iPhone/
└── COBALT V2/        ← Nombre = PRODUCT_NAME de la app
    └── *.3105        ← Archivos de patch instalados
```

El panel los detecta automáticamente comparando el nombre del .3105
con los aliases de MoonPlaceCatalog (búsqueda parcial, sin distinción mayúsculas).

**Extensión:** `.3105`
**URL scheme para importar:** `threeoneosfive://import?url=https://...`
**Lógica de carga:** `helpers/PatchProjectLibrary.swift`
**Lógica de ejecución:** `helpers/DevicePatchService.swift`

---

## SECCIÓN 5 — CÓMO CREAR UN NUEVO PATCH

### Desde la app instalada:
1. Tab "Patches" → botón "+" → "New Patch"
2. Configurar: Nombre, Autor, Target Bundle (ej: com.dts.freefireth)
3. Agregar reglas: Bundle ID + Ruta relativa + Archivo de reemplazo
   - ✅ Correcto: `Documents/config.json`
   - ❌ Incorrecto: `/var/mobile/Containers/Data/Application/UUID/Documents/config.json`
4. Exportar: "Export .3105"

### Para que aparezca en el panel de control:
El nombre del archivo .3105 debe contener algún alias definido en `MoonPlaceCatalog`.

### Para agregar un botón nuevo al panel (editar código):
```swift
// En ThreeOneOSFive/views/MoonPlaceView.swift, dentro de MoonPlaceCatalog:
.init(
    id: "mi-id-unico",           // ID único — no repetir IDs existentes
    title: "Mi Patch",           // Nombre que verá el usuario
    aliases: ["MI ALIAS"],       // Palabras buscadas en el nombre del .3105
    excludedAliases: [],         // Palabras que excluyen el archivo
    mode: .v1f                   // .v1f = FREE FIRE TH, .v2fx = FREE FIRE MAX
),
```

---

## SECCIÓN 6 — ARCHIVOS: QUÉ PUEDO Y NO PUEDO TOCAR

### 🟢 SEGURO DE MODIFICAR
| Archivo | Qué puedo cambiar |
|---------|-------------------|
| `en.lproj/Localizable.strings` | Cualquier texto de la interfaz |
| `vi.lproj/Localizable.strings` | Textos en vietnamita |
| `zh-Hans.lproj/Localizable.strings` | Textos en chino |
| `Assets.xcassets/AppIcon.appiconset/AppIcon-1024.png` | Ícono (1024×1024 PNG) |
| `Assets.xcassets/CobaltLogo.imageset/CobaltLogo.png` | Logo del panel |
| `Assets.xcassets/FFNormal.imageset/FFNormal.png` | Imagen perfil FF TH |
| `Assets.xcassets/FFMax.imageset/FFMax.png` | Imagen perfil FF MAX |
| `README.md`, `CHANGELOG.md`, `docs/` | Documentación |

### 🟡 MODIFICAR CON PRECAUCIÓN
| Archivo | Qué puedo modificar | Riesgo |
|---------|---------------------|--------|
| `Info.plist` | CFBundleDisplayName, CFBundleName, versiones | Medio — NO tocar CFBundleIdentifier |
| `project.pbxproj` | PRODUCT_NAME, INFOPLIST_KEY, versiones | Medio — errores de sintaxis rompen el build |
| `build-ipa.yml` | scheme, nombre IPA | Medio — mantener coherencia con pbxproj |
| `views/MoonPlaceView.swift` | Títulos de patches, nombres de perfiles | Bajo-Medio — no tocar IDs |
| `views/SettingsView.swift` | Créditos, URLs | Bajo |
| `helpers/Utils.swift` | URLs del update checker | Bajo |
| `helpers/KeyAuthConfiguration.swift` | Supabase URL, anonKey | ALTO — cambiarlo rompe el login |
| `views/DesignSystem.swift` | Colores (AppTheme.accent) | Bajo |

### 🔴 NO MODIFICAR
| Archivo | Razón |
|---------|-------|
| `helpers/DisplayIdentity.m` y `.h` | Sistema de verificación de identidad interna |
| `helpers/DisplayIdentityAttribution.swift` | Vinculado a DisplayIdentity |
| `helpers/AntiDetection.m` | Anti-detección del exploit |
| `exploit/` — todos los archivos | Exploit del sistema |
| `kexploit/` — todos los archivos | Kernel exploit |
| `Info.plist → CFBundleIdentifier` | Necesario para el exploit (`com.apple.mobile.MobileHouseArrest`) |

---

## SECCIÓN 7 — PERSONALIZACIÓN DE LA INTERFAZ

Todos los textos de la UI están en `ThreeOneOSFive/en.lproj/Localizable.strings`.

| Elemento UI | Clave | Línea |
|-------------|-------|-------|
| Título bienvenida | `onboarding.welcome_title` | 34 |
| Mensaje bienvenida | `onboarding.welcome_message` | 35 |
| Badge de identidad | `onboarding.welcome_badge` | 36 |
| Subtítulo de la app | `app.subtitle` | 1 |
| Nombre de tabs | `tab.home`, `tab.patches`, etc. | 79-83 |
| Crédito desarrollador | `credit.yangjiii` | 284 |
| Rol del GitHub | `social.github_role` | 282 |
| Textos de patches | `patch.*` | 115-236 |
| Textos de errores | `patch.error.*` | 213-236 |

**Para cambiar un texto:**
1. Abrir el archivo `Localizable.strings` del idioma que necesitas
2. Buscar la clave entre `""`
3. Cambiar el valor a la derecha del `=`
4. Guardar y compilar

**Colores:**
- Color de acento: `views/DesignSystem.swift` → `AppTheme.accent` (naranja)
- Colores del panel: `views/MoonPlaceTheme.swift`

---

## SECCIÓN 8 — LOGOS, ICONOS E IMÁGENES

### Ícono de la app
```
Ruta:      ThreeOneOSFive/Assets.xcassets/AppIcon.appiconset/AppIcon-1024.png
Formato:   PNG, 1024×1024 px, sin transparencia, sin bordes redondeados
Referencia: Contents.json en la misma carpeta
Cómo reemplazar: Sustituir el archivo PNG manteniendo el mismo nombre.
```

### Logo del panel y onboarding
```
Ruta:      ThreeOneOSFive/Assets.xcassets/CobaltLogo.imageset/CobaltLogo.png
Formato:   PNG (recomendado con transparencia)
En código: Image("CobaltLogo") — usado en MoonPlaceView.swift y OnboardingView.swift
Cómo reemplazar: Sustituir manteniendo el nombre exacto "CobaltLogo.png"
```

### Imágenes de perfiles del panel
```
FREE FIRE TH:  Assets.xcassets/FFNormal.imageset/FFNormal.png
FREE FIRE MAX: Assets.xcassets/FFMax.imageset/FFMax.png
En código: Image("FFNormal") / Image("FFMax") — MoonPlaceView.swift línea 10
Cómo reemplazar: Sustituir manteniendo el nombre exacto
```

---

## SECCIÓN 9 — COMPILACIÓN Y FIRMA

### Sistema de build
- Plataforma: Xcode en macOS, ejecutado remotamente en GitHub Actions
- Trigger: push a `main` o `master`, o disparo manual desde GitHub

### Comando de compilación (del workflow)
```bash
xcodebuild archive \
  -project ThreeOneOSFive.xcodeproj \
  -scheme "COBALT V2" \
  -configuration Release \
  -sdk iphoneos \
  -archivePath "$RUNNER_TEMP/3105.xcarchive" \
  CODE_SIGNING_ALLOWED=NO \
  CODE_SIGNING_REQUIRED=NO \
  CODE_SIGN_IDENTITY=""
```

### El IPA NO está firmado
El build es intencionalmente sin firma. El usuario lo firma con herramienta externa.

**Métodos soportados para firmar:**
- ✅ eSign, GBox, herramientas con certificado enterprise

**Métodos NO soportados (el exploit no funciona):**
- ❌ AltStore, SideStore, 3uTools, LiveContainer

### Versioning
```
Info.plist:
  CFBundleShortVersionString = "2.0"     ← Versión visible
  CFBundleVersion = "8"                  ← Número de build
  AppReleaseDisplayVersion = "2.0"       ← Versión alternativa display

project.pbxproj:
  MARKETING_VERSION = 2.0
  CURRENT_PROJECT_VERSION = 8
```

### IPA generado
```
Nombre: COBALT_V2.ipa
Ruta en CI: dist/COBALT_V2.ipa
Artifact: COBALT_V2-ipa (descargable en GitHub Actions → Artifacts)
```

### ⚠️ Información sensible detectada
```
Ubicación: ThreeOneOSFive/helpers/KeyAuthConfiguration.swift — líneas 9-13
Contenido: URL del proyecto Supabase + anon key (token JWT de autenticación)
Recomendación: NO compartir este archivo públicamente ni en repos públicos.
```

---

## SECCIÓN 10 — PROCEDIMIENTO PARA CAMBIAR EL NOMBRE

Orden correcto para cambiar el nombre sin romper el proyecto:

### Paso 1 — project.pbxproj (fuente de verdad para firmadores)
```
Cambiar AMBAS ocurrencias de:
  INFOPLIST_KEY_CFBundleDisplayName = "COBALT V2";  → "NUEVO NOMBRE"
  PRODUCT_NAME = "COBALT V2";                       → "NUEVO NOMBRE"
Cambiar en PBXNativeTarget:
  name = "COBALT V2";        → "NUEVO NOMBRE"
  productName = "COBALT V2"; → "NUEVO NOMBRE"
```

### Paso 2 — Info.plist
```
CFBundleDisplayName → "NUEVO NOMBRE"
CFBundleName        → "NUEVO NOMBRE"
Actualizar permisos si mencionan el nombre:
  NSPhotoLibraryUsageDescription
  NSDocumentsFolderUsageDescription
```

### Paso 3 — build-ipa.yml
```
-scheme "COBALT V2"   → -scheme "NUEVO NOMBRE"
dist/COBALT_V2.ipa    → dist/NUEVO_NOMBRE.ipa
name: COBALT_V2-ipa   → name: NUEVO_NOMBRE-ipa
```

### Paso 4 — Textos de interfaz
```
en.lproj/Localizable.strings:
  - Buscar todas las referencias a "COBALT V2" en los valores
  - Actualizar onboarding.welcome_title, welcome_message, welcome_badge
Repetir en vi.lproj y zh-Hans.lproj
```

### Paso 5 — SettingsView.swift
```
Línea 20: Text("3105") → Text("NUEVO NOMBRE")
```

### Paso 6 — Push y build
```
git add .
git commit -m "rebrand: NUEVO NOMBRE"
git push
→ Esperar que GitHub Actions complete el build
→ Descargar dist/NUEVO_NOMBRE.ipa desde Artifacts
→ Firmar con eSign/GBox
→ Verificar que el nombre aparece correcto
```

---

## SECCIÓN 11 — TABLA MAESTRA DE PERSONALIZACIÓN

| Qué cambiar | Archivo | Clave/Variable | Valor actual | Riesgo |
|-------------|---------|----------------|-------------|--------|
| Nombre (firmador) | project.pbxproj | INFOPLIST_KEY_CFBundleDisplayName | "COBALT V2" | **Bajo** |
| Nombre (sistema) | Info.plist | CFBundleDisplayName | COBALT V2 | Bajo |
| Nombre (bundle) | Info.plist | CFBundleName | COBALT V2 | Bajo |
| Nombre (build) | project.pbxproj | PRODUCT_NAME | "COBALT V2" | Bajo |
| Nombre target Xcode | project.pbxproj | name en PBXNativeTarget | "COBALT V2" | Medio |
| Scheme CI | build-ipa.yml | -scheme | "COBALT V2" | Medio |
| Nombre IPA | build-ipa.yml | dist/COBALT_V2.ipa | COBALT_V2.ipa | Bajo |
| Versión display | Info.plist | AppReleaseDisplayVersion | 2.0 | Bajo |
| Versión build | Info.plist | CFBundleVersion | 8 | Bajo |
| Bienvenida título | en.lproj/Localizable.strings | onboarding.welcome_title | Welcome to COBALT | Bajo |
| Bienvenida autor | en.lproj/Localizable.strings | onboarding.welcome_message | Developed by ENYELL TOOLS | Bajo |
| Header Settings | views/SettingsView.swift | Text("3105") línea 20 | "3105" | Bajo |
| GitHub URL | views/SettingsView.swift | url: línea 109 | github.com/EnyellValdez/COBALT_v2 | Bajo |
| Nombre developer | views/SettingsView.swift | name: línea 120 | "Enyell Dev" | Bajo |
| Update API URL | helpers/Utils.swift | AppUpdateChecker.apiURL | api.github.com/.../COBALT_v2 | Medio |
| Ícono app | AppIcon.appiconset/AppIcon-1024.png | Archivo PNG | AppIcon-1024.png | Bajo |
| Logo panel | CobaltLogo.imageset/CobaltLogo.png | Archivo PNG | CobaltLogo.png | Bajo |
| Imagen FF TH | FFNormal.imageset/FFNormal.png | Archivo PNG | FFNormal.png | Bajo |
| Imagen FF MAX | FFMax.imageset/FFMax.png | Archivo PNG | FFMax.png | Bajo |
| Patch title | views/MoonPlaceView.swift | title: en MoonPlaceCatalog | varios | Bajo |
| Perfil 1 nombre | views/MoonPlaceView.swift | case v1f = "..." | "FREE FIRE TH" | Bajo |
| Perfil 2 nombre | views/MoonPlaceView.swift | case v2fx = "..." | "FREE FIRE MAX" | Bajo |
| Color de acento | views/DesignSystem.swift | AppTheme.accent | Naranja | Bajo |
| Backend auth URL | helpers/KeyAuthConfiguration.swift | projectURL / anonKey | Supabase | **ALTO** |
| Bundle ID | Info.plist | CFBundleIdentifier | com.apple.mobile.MobileHouseArrest | **NO TOCAR** |

---

## SECCIÓN 12 — GUÍA RÁPIDA

### Cambiar nombre de la aplicación
```
1. Abrir:   ThreeOneOSFive.xcodeproj/project.pbxproj
2. Buscar:  INFOPLIST_KEY_CFBundleDisplayName
3. Cambiar: Ambas ocurrencias a "NUEVO NOMBRE"
4. Buscar:  PRODUCT_NAME → cambiar ambas ocurrencias
5. Abrir:   ThreeOneOSFive/Info.plist
6. Cambiar: CFBundleDisplayName y CFBundleName
7. Abrir:   .github/workflows/build-ipa.yml
8. Cambiar: -scheme "COBALT V2" → "NUEVO NOMBRE"
9. Compilar: git add . && git commit -m "rename" && git push
```

### Cambiar nombre de un patch
```
1. Abrir:       ThreeOneOSFive/views/MoonPlaceView.swift
2. Buscar:      MoonPlaceCatalog (línea ~28)
3. Localizar:   El patch por su title actual
4. Cambiar:     Solo el campo title: "Nuevo nombre"
5. NO modificar: id, aliases, excludedAliases, mode
6. Compilar:    git push
```

### Agregar un patch nuevo al panel
```
1. Abrir:    ThreeOneOSFive/views/MoonPlaceView.swift
2. Ir a:     MoonPlaceCatalog → doloresOptions o hachesOptions
3. Agregar:  .init(id: "id-unico", title: "Nombre", aliases: ["ALIAS"],
                   excludedAliases: [], mode: .v1f),
4. Asegurar: El .3105 del dispositivo contiene "ALIAS" en su nombre
5. Compilar: git push
```

### Cambiar logo
```
1. Ir a:      ThreeOneOSFive/Assets.xcassets/CobaltLogo.imageset/
2. Reemplazar: CobaltLogo.png con tu imagen PNG
3. Mantener:  El nombre exacto "CobaltLogo.png"
4. Compilar:  git push
```

### Cambiar ícono de la app
```
1. Ir a:      ThreeOneOSFive/Assets.xcassets/AppIcon.appiconset/
2. Reemplazar: AppIcon-1024.png con tu imagen PNG 1024×1024
3. Sin transparencia, sin bordes redondeados (iOS los aplica)
4. Compilar:  git push
```

### Cambiar textos de la interfaz
```
1. Abrir:   ThreeOneOSFive/en.lproj/Localizable.strings
2. Buscar:  La clave del texto entre comillas dobles
3. Cambiar: El valor a la derecha del = 
4. Repetir: En vi.lproj y zh-Hans.lproj si aplica
5. Compilar: git push
```

---

## SECCIÓN 13 — SOLUCIÓN DE PROBLEMAS

### El patch no aparece / no se activa
**Síntoma:** El botón existe pero siempre muestra "sin archivo" o no detecta el .3105
**Causa:** El nombre del archivo .3105 no contiene ningún alias de MoonPlaceCatalog
**Solución:** Revisar aliases en MoonPlaceView.swift (líneas 30-46) y renombrar el .3105

### La app firma con el nombre incorrecto (ej: "3105")
**Síntoma:** eSign/GBox muestra el nombre anterior al importar
**Causa:** INFOPLIST_KEY_CFBundleDisplayName no actualizado en project.pbxproj
**Solución:** Buscar esa clave en project.pbxproj, cambiar AMBAS ocurrencias, hacer push

### El build falla con "scheme not found"
**Síntoma:** GitHub Actions falla en "Build unsigned archive"
**Causa:** El -scheme en build-ipa.yml no coincide con el nombre del target en pbxproj
**Solución:** Copiar exactamente el name del PBXNativeTarget y usarlo en -scheme

### El IPA no se genera (falla el empaquetado)
**Síntoma:** Paso "Package unsigned IPA" falla
**Causa:** El .app no fue generado en el paso anterior
**Solución:** Revisar logs del Build step en GitHub Actions

### El logo no cambia
**Síntoma:** Sigue mostrando el logo anterior
**Causa:** El archivo PNG nuevo tiene un nombre diferente al registrado
**Solución:** Verificar que se llama exactamente CobaltLogo.png

### El texto en Settings dice "3105"
**Síntoma:** Header de ajustes muestra "3105"
**Causa:** Texto hardcodeado en SettingsView.swift línea 20
**Solución:** Cambiar Text("3105") por Text("COBALT V2") en ese archivo

### El login de usuarios falla
**Síntoma:** Usuarios no pueden iniciar sesión en el panel
**Causa:** Credenciales Supabase incorrectas o proyecto inactivo
**Solución:** Verificar KeyAuthConfiguration.swift — projectURL y anonKey

### El exploit no funciona después de instalar
**Síntoma:** La app se instala pero no puede aplicar patches
**Causa 1:** CFBundleIdentifier fue cambiado en Info.plist
**Causa 2:** Dispositivo jailbroken (iOS 17-18.7.1)
**Causa 3:** Firmado con AltStore/SideStore (no soportado)
**Solución:** Verificar que CFBundleIdentifier = com.apple.mobile.MobileHouseArrest

---

## NOTAS IMPORTANTES ADICIONALES

### Info.plist no es el archivo final
Con `GENERATE_INFOPLIST_FILE = YES` en build settings, Xcode **genera** el
Info.plist final mezclando el archivo del proyecto con las `INFOPLIST_KEY_*`
de build settings. Las INFOPLIST_KEY_* tienen prioridad máxima.

### La carpeta del workspace en el dispositivo
Se llama igual que el PRODUCT_NAME. Si cambias el nombre del producto,
la carpeta en "En mi iPhone" también cambiará de nombre en nuevas instalaciones.

### UTI de extensión .3105
La declaración UTExportedTypeDeclarations en Info.plist todavía usa
el identificador `com.yangjiii.3105.patch-package`. Si se cambia, los archivos
.3105 existentes dejarán de asociarse automáticamente con la app.

### URL scheme threeoneosfive://
El URL scheme para importar patches desde enlace externo es `threeoneosfive://`.
No cambiarlo si quieres mantener compatibilidad con links existentes.

---
*Generado mediante análisis directo del código fuente real. Última revisión: 2026-09-14.*
