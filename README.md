# Práctica: Consumo de servicios web mediante API REST

Aplicación Flutter para consultar países, buscar por nombre y mostrar bandera, nombre, nombre oficial, código, capital, región y población.

## Estructura solicitada

```text
lib/
├── main.dart
├── models/
│   └── pais.dart
├── services/
│   └── pais_service.dart
└── screens/
    └── consulta_paises_screen.dart
```

## Ejecutar

1. Instala Flutter y verifica con `flutter doctor`.
2. En la carpeta del proyecto ejecuta `flutter create .` para generar las carpetas de plataforma (android, ios, web, etc.).
3. Ejecuta `flutter pub get`.
4. Abre `lib/services/pais_service.dart` y reemplaza `COLOCA_AQUI_TU_API_KEY` por la clave entregada por el docente.
5. Ejecuta `flutter run`.

## Importante: endpoint y API Key

El PDF de la práctica indica el endpoint `https://api.restcountries.com/countries/v5?limit=25` y menciona una API Key, pero no incluye el valor de dicha clave. El proyecto conserva ese endpoint y deja un marcador para ingresar la clave. La API debe devolver una lista JSON de países (directamente o dentro de `data`/`countries`). Si el docente proporcionó una URL o formato de autenticación diferente, actualiza `urlBase` y el encabezado de autenticación en `PaisService`.

La búsqueda filtra los países descargados desde el servicio; no utiliza datos estáticos ni una base local.
