# Sistema de Gestión para Cadena de Comida Rápida

Proyecto de 2º DAM - Andrea Barral Bello

Simulación de un local de comida rápida con servidor Node.js, backoffice en Java, app Android, webs de cocina y barra, MySQL para los productos y MongoDB para los pedidos.

Repositorio: https://github.com/AndreaBarralBello/Proyecto_McServidor

## Carpetas

- servidor-node: servidor Node.js y webs
- backoffice-java: aplicación de escritorio (NetBeans)
- android: aplicación móvil (Android Studio)
- bd: script SQL de productos
- docs: memoria del proyecto

## Instalación y ejecución

1. Clonar el repositorio: git clone https://github.com/AndreaBarralBello/Proyecto_McServidor.git
2. Importar bd/productos.sql en phpMyAdmin.
3. En servidor-node, copiar .env.example como .env y rellenar los datos.
4. Ejecutar npm install y después node server.js.
5. Abrir backoffice-java en NetBeans y ejecutar.
6. Abrir android en Android Studio y ejecutar en el emulador.

## Configuración

La dirección del servidor se cambia en Api.java (Java) y en ConfiguracionAPI.java (Android).