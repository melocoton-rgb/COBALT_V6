# Guía: Implementar Cierre Forzado por Mantenimiento en la App

Como descubrimos, para que la aplicación expulse a los usuarios que **ya están adentro** en tiempo real, necesitamos que la app esté "escuchando" activamente los cambios de Firebase. 

Cuando estés listo para actualizar el código de tu aplicación cliente (HTML/JS), sigue estos pasos:

## 1. Escuchar el estado de Mantenimiento en Tiempo Real

En tu archivo principal de JavaScript de la app (donde manejas el inicio de sesión o la carga del panel principal del cliente), debes agregar una conexión en tiempo real (`onSnapshot`) al documento `appConfig`.

Este código debe ejecutarse **inmediatamente después** de que el usuario inicie sesión con éxito, o cuando cargue la página principal de tu app.

### Código para integrar (JavaScript Web / HTML):

```javascript
import { getFirestore, doc, onSnapshot } from "firebase/firestore"; 

// Asumiendo que ya tienes tu app de Firebase inicializada
const db = getFirestore(app);

function vigilarMantenimiento() {
  const configRef = doc(db, "settings", "appConfig");
  
  // onSnapshot escucha los cambios 24/7 en tiempo real
  const unsubscribe = onSnapshot(configRef, (docSnapshot) => {
    if (docSnapshot.exists()) {
      const isMaintenance = docSnapshot.data().isMaintenance;
      
      if (isMaintenance === true) {
        // EL MANTENIMIENTO FUE ACTIVADO
        ejecutarCierrePorMantenimiento();
      }
    }
  }, (error) => {
    console.error("Error escuchando el mantenimiento:", error);
    // Si las reglas de seguridad bloquean la lectura, también podemos cerrar la sesión
    ejecutarCierrePorMantenimiento();
  });
  
  // Guarda 'unsubscribe' si necesitas detener la escucha al cerrar sesión voluntariamente
}

function ejecutarCierrePorMantenimiento() {
  // 1. Limpiar datos locales del cliente
  localStorage.removeItem("user_key"); // Cambia esto por la variable que uses
  sessionStorage.clear();
  
  // 2. Mostrar aviso visual al usuario (puedes usar un div oculto o un alert)
  alert("⚠️ La aplicación ha entrado en mantenimiento. Vuelve más tarde.");
  
  // 3. Redirigir a la pantalla de Login
  window.location.href = "login.html"; // Cambia esto por tu ruta real
}
```

## 2. Bloquear nuevos Inicios de Sesión

Si un usuario intenta iniciar sesión justo cuando el mantenimiento está activo, las reglas de Firestore que implementamos antes ya le bloquearán el acceso (lanzando un error). 

Sin embargo, para dar una mejor experiencia al usuario, debes capturar ese error en tu función de Login y mostrarle un mensaje amigable:

```javascript
// En tu función de Login actual...
async function iniciarSesion(llaveIngresada) {
  try {
    // Tu código actual para leer la llave en Firebase...
    // const docSnap = await getDoc(doc(db, "keys", llaveIngresada));
    
  } catch (error) {
    // Capturamos si Firebase rechazó la petición por reglas de seguridad (Mantenimiento)
    if (error.code === 'permission-denied') {
       mostrarMensajeError("La aplicación está en mantenimiento. Inténtalo de nuevo más tarde.");
    } else {
       mostrarMensajeError("Error al verificar la licencia.");
    }
  }
}
```

## Resumen de su funcionamiento
Con estos dos bloques de código:
1. Si un usuario intenta entrar durante un mantenimiento, recibe un aviso bonito en lugar de un fallo técnico.
2. Si tú activas el interruptor en el Panel Admin, en **milisegundos** el bloque `onSnapshot` de todas las apps abiertas se activará, limpiará sus datos y los mandará a la pantalla de login con el aviso.
