# Paraguay Móvil — prototipo de prueba

Incluye una interfaz móvil de pasajero, conductor y administración de demostración, mapa OpenStreetMap, acceso al GPS del teléfono e historial local.

## Importante
Este proyecto todavía es un prototipo. No está listo para transportar pasajeros comercialmente. La tarifa de ₲ 8.000 es ilustrativa. El panel Admin no tiene autenticación administrativa. No hay pagos, verificación de identidad, despacho seguro ni cálculo real de rutas.

## Publicación
El workflow de GitHub Actions publica el contenido de la rama main en GitHub Pages.

## Próxima etapa: Supabase
El archivo supabase-schema.sql es una base inicial. Antes de conectar teléfonos habrá que configurar el proyecto, autenticación, sincronización en tiempo real y políticas de seguridad estrictas. No usar la clave service_role en el navegador.
