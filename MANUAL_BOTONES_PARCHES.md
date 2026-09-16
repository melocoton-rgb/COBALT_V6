# Guía: Cómo Vincular Parches con Botones en COBALT

Esta guía te explicará cómo conectar los archivos `.3105` que pones en la carpeta `Parches_Incluidos` con los botones que ves en el panel de control de la aplicación, para que puedas cambiarles el nombre libremente en el futuro.

## 1. El Concepto Clave: Los "Aliases" (Alias)

La aplicación no busca los parches por su nombre exacto, sino por **palabras clave** llamadas `aliases`. 

Si el nombre de tu archivo `.3105` contiene al menos **uno** de los alias definidos en el código, el botón lo detectará como válido y se conectará a él. Las mayúsculas y minúsculas no importan.

---

## 2. ¿Dónde se configuran los botones?

Todos los botones del panel están definidos en este único archivo:
`ThreeOneOSFive/views/MoonPlaceView.swift` (alrededor de la línea 28, en la sección `MoonPlaceCatalog`).

Allí verás listas que se ven así:

```swift
.init(id: "v1f-dolor-cabeza", title: "Dolor cabeza", aliases: ["DOLOR CABEZA - ANTENA FFTH", "CABEZA ANTENA FFTH"], excludedAliases: [], mode: .v1f),
```

---

## 3. Estructura de un Botón

Cada línea de código de un botón tiene partes específicas que debes conocer:

- **`id:`** (`"v1f-dolor-cabeza"`). Es el identificador interno para la memoria de la app. **NO LO CAMBIES NUNCA**, si lo haces, los usuarios que ya tenían el parche encendido podrían tener errores porque la app olvidará su estado.
- **`title:`** (`"Dolor cabeza"`). Es el texto que el usuario lee en la pantalla. **Cámbialo como quieras.**
- **`aliases:`** (`["ALIAS 1", "ALIAS 2"]`). Son las palabras clave que la app usará para buscar el archivo `.3105`. **Si cambias esto, asegúrate de que el nombre de tu archivo `.3105` coincida.**
- **`mode:`** (`.v1f` o `.v2fx`). Indica en qué pestaña aparece. `.v1f` es para FREE FIRE TH, y `.v2fx` es para FREE FIRE MAX.

---

## 4. Paso a Paso: Cómo renombrar y conectar un parche nuevo

Imagina que tienes un parche nuevo llamado `SUPER_AIMBOT_V3.3105` y quieres conectarlo a un botón que diga "Aimbot 100%".

### Paso 1: Poner el archivo en la carpeta
Coloca tu archivo `SUPER_AIMBOT_V3.3105` dentro de la carpeta `Parches_Incluidos`.

### Paso 2: Editar el código
Abre el archivo `ThreeOneOSFive/views/MoonPlaceView.swift` y busca el botón que quieres usar (por ejemplo, el de "Dolor cuello" que ya no vas a usar).

**Código original:**
```swift
.init(id: "v1f-dolor-cuello", title: "Dolor cuello", aliases: ["CUELLO DUMMY V1"], excludedAliases: [], mode: .v1f),
```

**Código modificado:**
1. Cambia el `title` a "Aimbot 100%".
2. Cambia los `aliases` a algo que exista dentro del nombre de tu archivo, por ejemplo `"SUPER_AIMBOT"`.
3. Deja el `id` intacto.

Quedaría así:
```swift
.init(id: "v1f-dolor-cuello", title: "Aimbot 100%", aliases: ["SUPER_AIMBOT"], excludedAliases: [], mode: .v1f),
```

### Paso 3: Compilar
Haz commit y push a GitHub. 

¡Listo! Cuando la app inicie, copiará `SUPER_AIMBOT_V3.3105`. Luego, el botón "Aimbot 100%" buscará un archivo que contenga la palabra `"SUPER_AIMBOT"`, lo encontrará, y se conectará automáticamente a él.

---

> [!TIP]
> **Recomendación:** Para evitar problemas, siempre pon el nombre exacto de tu archivo (sin el `.3105`) como tu alias principal. Por ejemplo, si tu archivo es `MI_PARCHE.3105`, asegúrate de que en la lista de `aliases` esté `"MI_PARCHE"`.
