# Catálogo de Productos - Frontend Mobile/Web (Flutter)

Este proyecto corresponde a la aplicación cliente del sistema, desarrollada en **Flutter**. Está diseñada con un enfoque altamente reactivo, optimizando la experiencia de usuario (UX) mediante el control de flujos de red y la gestión eficiente del estado.

---

## 🚀 1. Guía de Ejecución Paso a Paso

El frontend consume de forma asíncrona la API de .NET. Requiere que el backend esté levantado y escuchando peticiones antes de iniciar la aplicación.

### Prerrequisitos
* Tener instalado el SDK de Flutter (versión 3.x o superior).
* Ejecutar `flutter doctor` en la terminal para asegurar que los entornos de compilación estén correctamente configurados.

### Instrucciones de Despliegue:

1. **Abrir una terminal** y acceder al directorio del frontend:
   ```bash
   cd frontend



2.  **Ejecutar comandos de limpieza y descarga de dependencias**:
    ```bash
    flutter clean
    flutter pub get
    ```

3.  **Ejecutar la aplicación**:
    ```bash
    flutter run
    ```
    Esto compilará y lanzará la aplicación en el emulador o dispositivo conectado, o como aplicación de escritorio.
    # Para ejecutar en el navegador Chrome (Flutter Web)
    flutter run -d chrome

    # Para ejecutar en el emulador de Android
    flutter run -d android

    # Para ejecutar en el emulador de iOS (Solo disponible en macOS)
    flutter run -d ios

---


    