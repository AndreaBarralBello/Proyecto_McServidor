// Importo los módulos necesarios para crear el servidor web, el canal en tiempo real y conectar con MongoDB
const express = require('express');
const http = require('http');
const socketIO = require('socket.io');
const mongoose = require('mongoose');
const cors = require('cors');
// mysql2/promise trabaja con async/await (NO acepta callbacks)
const mysql = require('mysql2/promise');
// Carga las variables de entorno desde el archivo .env (como MONGO_URI y datos de MySQL)
require('dotenv').config();

// Creo la aplicación de Express (aquí definiremos las rutas o endpoints de la API REST)
const app = express();
// Creo el servidor HTTP nativo y le paso la app de Express
const server = http.createServer(app);
// Conecto Socket.IO al servidor HTTP para tener comunicación bidireccional en tiempo real;
// cors con origin: '*' permite que clientes como Android o Java Swing se conecten sin bloqueos
const io = socketIO(server, {
  cors: { origin: '*' }
});
const fs = require('fs');
const path = require('path');

// ==========================================
// MIDDLEWARES
// ==========================================

// Middleware: hace que Express entienda peticiones HTTP con cuerpo en formato JSON y lo convierta a objeto JS
app.use(express.json({ limit: '50mb' }));

// Middleware: permite peticiones HTTP desde distintos orígenes (útil para pruebas desde móvil o escritorio)
app.use(cors());

// Middleware: si alguien pide un archivo estático (HTML, CSS, JS, imágenes), Express lo busca en la carpeta 'public'
app.use(express.static('public'));

// Middleware para el truco del PUT/PATCH de Java
// HttpURLConnection de Java no soporta PATCH, así que Java envía POST con la cabecera
// X-HTTP-Method-Override y aquí cambiamos el método real antes de llegar a las rutas.
// Está colocado ANTES de las rutas para que afecte a todas por igual.
app.use((req, res, next) => {
  const override = req.headers['x-http-method-override'];
  if (override === 'PUT') {
    req.method = 'PUT';
  }
  if (override === 'PATCH') {
    req.method = 'PATCH';
  }
  next();
});

// ==========================================
// CONEXIÓN A MONGODB (PEDIDOS)
// ==========================================
// Verifico que exista MONGO_URI antes de conectar para evitar fallos opacos
//if (!process.env.MONGO_URI) {
  //console.error('Error: falta la variable de entorno MONGO_URI en el archivo .env');
//} else {
  // Conecto a la base de datos usando la URI guardada en el archivo .env
  mongoose.connect(process.env.MONGO_URI)
    .then(() => console.log('Conectada a MongoDB con éxito'))
    .catch(err => console.error('Error conectando a MongoDB:', err));
//}

// ==========================================
// CONEXIÓN A MYSQL (PRODUCTOS)
// ==========================================
// Creo un pool de conexiones a MySQL usando las variables de entorno del archivo .env
const dbMysql = mysql.createPool({
  host: process.env.MYSQL_HOST,
  port: Number(process.env.MYSQL_PORT),
  user: process.env.MYSQL_USER,
  password: process.env.MYSQL_PASSWORD,
  database: process.env.MYSQL_DATABASE,
  // la bd soporta acentos, ñ
  charset: 'utf8mb4',
  // si las 10 conexiones están ocupadas, las peticiones nuevas esperan su turno
  waitForConnections: true,
  // limita el número de conexiones a 10
  connectionLimit: 10,
  // cola de espera ilimitada
  queueLimit: 0
});

// Compruebo al arrancar que la conexión con MySQL responde correctamente
dbMysql.getConnection()
  .then(conn => {
    console.log('Conectado a MySQL con éxito');
    conn.release();
  })
  .catch(err => console.error('Error conectando a MySQL:', err));

// ==========================================
// MODELOS DE DATOS (ESQUEMAS DE MONGOOSE)
// ==========================================
// Esquema de cada producto dentro de un pedido
const productoSchema = new mongoose.Schema({
  producto_id: { type: String, required: true },
  nombre: { type: String, required: true },
  precio: { type: Number, required: true },
  cantidad: { type: Number, required: true }
});

// Esquema principal del pedido:
// estado -> 0: En espera | 1: Cocinando | 2: Listo para recoger | 3: Recogido
const pedidoSchema = new mongoose.Schema({
  fecha: { type: Date, required: true },
  pedido: { type: String, required: true },
  estado: { type: Number, required: true, default: 0 },
  precio_total: { type: Number, required: true },
  productos: [productoSchema],
});

// Creo el modelo 'Pedido' para poder hacer consultas
const Pedido = mongoose.model('Pedido', pedidoSchema);


// ==========================================
// RUTAS DE LA API REST (HTTP)
// ==========================================

// Puerto en el que escuchará el servidor (ajústalo en .env o aquí según tu despliegue)
const PORT = Number(process.env.PORT) || 6040;

// Petición GET de prueba para comprobar rápidamente si el servidor responde
app.get('/api/estado', (req, res) => {
  // res es el objeto de respuesta de Express; .json() convierte el objeto a JSON y lo envía al cliente
  res.json({
    ok: true,
    mensaje: `Servidor activo en el puerto ${PORT}`
  });
});


// ==========================================
// RUTAS DE PRODUCTOS (MYSQL)
// ==========================================

//                                  GET /api/productos                    PRODUCTOS

// Obtener todos los productos
app.get('/api/productos', async (req, res) => {
    try {
        const [results] = await dbMysql.query('SELECT * FROM producto');
        const baseUrl = `http://dam2.colexio-karbo.com:${PORT}`;

        const productosFormateados = [];

        for (let i = 0; i < results.length; i++) {
            let prod = results[i];
            let rutaImagen = prod.imagen ? String(prod.imagen).trim() : '';

            // Arreglamos la ruta si viene del servidor local
            const indiceCarpeta = rutaImagen.indexOf('imagenes_productos/');
            if (indiceCarpeta !== -1) {
                rutaImagen = rutaImagen.substring(indiceCarpeta);
            }

            // Construyo la URL completa
            const urlFinal = rutaImagen.startsWith('http://') || rutaImagen.startsWith('https://')
                ? rutaImagen
                : `${baseUrl}/${rutaImagen.replace(/^\/+/, '')}`;

            // Guardo el producto con la imagen ya arreglada
            productosFormateados.push({
                id: prod.id,
                nombre: prod.nombre,
                precio: prod.precio,
                id_categoria: prod.id_categoria,
                imagen: urlFinal
            });
        }

        res.json(productosFormateados);
    } catch (error) {
        console.error('Error al obtener productos:', error);
        res.status(500).json({ error: 'Error al obtener productos' });
    }
});


//                                  PUT /api/productos/:id                PRODUCTOS

// Actualizar el precio de un producto por su id
app.put('/api/productos/:id', async (req, res) => {
  try {
    const idProducto = req.params.id;
    const { precio } = req.body;

    if (precio === undefined || precio === null) {
      return res.status(400).json({ error: 'El precio es obligatorio' });
    }

    const [resultado] = await dbMysql.query(
      'UPDATE producto SET precio = ? WHERE id = ?',
      [precio, idProducto]
    );

    if (resultado.affectedRows === 0) {
      return res.status(404).json({ error: 'No se encontró el producto' });
    }

    res.json({ actualizado: true, precio: precio });
  } catch (error) {
    console.error('Error al actualizar por ID:', error);
    res.status(500).json({ error: error.message });
  }
});


//                              POST /api/productos                       PRODUCTOS

// 1º Creo el producto para devolver el id
// (ahora con async/await: antes usaba callback y mysql2/promise lo ignoraba,
//  por eso nunca respondía y Java daba "Read timed out")
app.post('/api/productos', async (req, res) => {
    try {
        const { nombre, precio, id_categoria } = req.body;

        const [result] = await dbMysql.query(
            'INSERT INTO producto (nombre, precio, id_categoria) VALUES (?, ?, ?)',
            [nombre, precio, id_categoria]
        );

        // Devuelvo el ID que MySQL le acaba de asignar
        res.status(201).json({ id: result.insertId });
    } catch (err) {
        console.error('Error al crear el producto:', err);
        res.status(500).json({ error: 'Error al crear el producto' });
    }
});


//                          POST /api/productos/:id/imagen                  PRODUCTOS

// 2º Guardo la imagen y actualizo la bd
app.post('/api/productos/:id/imagen', async (req, res) => {
    try {
        const idProducto = req.params.id;
        const { imagenBase64 } = req.body;

        if (!imagenBase64) {
            return res.status(400).json({ error: 'Falta imagenBase64' });
        }

        // Decodificación de la imagen
        // los datos iniciales de data:image/ hasta ;base64 se vacían con ""
        const base64Data = imagenBase64.replace(/^data:image\/\w+;base64,/, "");
        const buffer = Buffer.from(base64Data, 'base64');

        // Guardo el archivo físicamente
        const nombreArchivo = `${idProducto}.jpeg`;
        const rutaFisica = path.join(__dirname, 'public', 'imagenes_productos', nombreArchivo);

        // Me aseguro de que la carpeta exista (si no, writeFileSync fallaría)
        fs.mkdirSync(path.dirname(rutaFisica), { recursive: true });
        fs.writeFileSync(rutaFisica, buffer);

        // Actualizo MySQL con la URL completa de la imagen
        const urlCompleta = `http://dam2.colexio-karbo.com:${PORT}/imagenes_productos/${nombreArchivo}`;
        await dbMysql.query(
            'UPDATE producto SET imagen = ? WHERE id = ?',
            [urlCompleta, idProducto]
        );

        res.json({ ok: true, mensaje: 'Imagen guardada con éxito' });
    } catch (err) {
        console.error('Error al guardar la imagen:', err);
        res.status(500).json({ error: 'Error al guardar la imagen' });
    }
});


//                          DELETE /api/productos/nombre/:nombre            PRODUCTOS

// Borrar un producto por su nombre
app.delete('/api/productos/nombre/:nombre', async (req, res) => {
    try {
        await dbMysql.query(
            'DELETE FROM producto WHERE nombre = ?',
            [req.params.nombre]
        );
        res.json({ mensaje: '¡Producto eliminado!' });
    } catch (err) {
        console.error('Error al borrar el producto:', err);
        res.status(500).json({ error: err.message });
    }
});


// ==========================================
// RUTAS DE PEDIDOS (MONGODB)
// ==========================================

//                          GET /api/pedidos                                PEDIDOS

// Obtiene todos los pedidos
app.get('/api/pedidos', async (req, res) => {
    try {
        const pedidos = await Pedido.find().sort({ fecha: -1 });
        res.json(pedidos);
    } catch (error) {
        res.status(500).json({ error: 'Error al obtener pedidos' });
    }
});


//                          GET /api/pedidos/:id                            PEDIDOS

// Obtiene un pedido por id
app.get('/api/pedidos/:id', async (req, res) => {
    try {
        const pedido = await Pedido.findById(req.params.id);

        if (!pedido) {
            return res.status(404).json({ error: 'Pedido no encontrado' });
        }

        res.json(pedido);
    } catch (error) {
        res.status(500).json({ error: 'Error al consultar el pedido' });
    }
});


//                        DELETE /api/pedidos/:id                           PEDIDOS

// Borra un pedido por su ID de Mongo
app.delete('/api/pedidos/:id', async (req, res) => {
    try {
        const pedidoBorrado = await Pedido.findByIdAndDelete(req.params.id);

        if (!pedidoBorrado) {
            return res.status(404).json({ error: 'Pedido no encontrado' });
        }

        // Avisamos a todos los dispositivos por Socket de que se borró
        io.emit('pedido_eliminado', req.params.id);

        res.json({ mensaje: 'Pedido eliminado correctamente' });
    } catch (error) {
        res.status(500).json({ error: 'Error al borrar el pedido' });
    }
});


//                        POST /api/pedidos                             PEDIDOS

// Crea un pedido nuevo
app.post('/api/pedidos', async (req, res) => {
    try {
        const nuevoPedido = new Pedido({
            fecha: new Date(),
            // Número único basado en la fecha en milisegundos
            pedido: Date.now().toString(),
            estado: 0, // 0 = En espera
            precio_total: req.body.precio_total,
            productos: req.body.productos
        });

        const pedidoGuardado = await nuevoPedido.save();

        // Avisamos a todos (Android, Webs, Java) de que hay un pedido nuevo
        io.emit('nuevo_pedido', pedidoGuardado);

        res.status(201).json(pedidoGuardado);
    } catch (error) {
        res.status(500).json({ error: 'Error al crear el pedido' });
    }
});


//                          PATCH /api/pedidos/:id/estado                PEDIDOS

// Cambia el estado de un pedido y avisa por Socket.IO
app.patch('/api/pedidos/:id/estado', async (req, res) => {
    try {
        // Actualizamos el pedido en MongoDB
        const actualizado = await Pedido.findByIdAndUpdate(
            req.params.id,
            { estado: req.body.estado },
            { new: true }
        );

        if (!actualizado) {
            return res.status(404).json({ error: 'Pedido no encontrado' });
        }

        // Aviso a todos los dispositivos del cambio en tiempo real
        io.emit('estado_pedido', actualizado);

        res.json(actualizado);
    } catch (error) {
        res.status(500).json({ error: 'Error al actualizar estado' });
    }
});


// ==========================================
// RUTAS DE ESTADÍSTICAS (AGREGACIONES DE MONGODB)
// ==========================================


//                        GET /api/estadisticas/productos-vendidos          PEDIDOS

// Top 10 productos más vendidos
app.get('/api/estadisticas/productos-vendidos', async (req, res) => {
    try {
        const resultado = await Pedido.aggregate([
            // Desglosa el array de productos
            { $unwind: "$productos" },
            {
                $group: {
                    _id: "$productos.nombre",
                    totalVendidos: { $sum: "$productos.cantidad" }
                }
            },
            // Ordena de mayor a menor
            { $sort: { totalVendidos: -1 } },
            // Solo mostramos el Top 10
            { $limit: 10 }
        ]);
        res.json(resultado);
    } catch (error) {
        res.status(500).json({ error: error.message });
    }
});


//                          GET /api/estadisticas/ventas-por-dia             PEDIDOS

// Ventas totales por día
app.get('/api/estadisticas/ventas-por-dia', async (req, res) => {
    try {
        const resultado = await Pedido.aggregate([
            {
                $group: {
                    // Convierte la fecha a formato YYYY-MM-DD para agrupar por día
                    _id: { $dateToString: { format: "%Y-%m-%d", date: "$fecha" } },
                    totalDinero: { $sum: "$precio_total" },
                    cantidadPedidos: { $sum: 1 }
                }
            },
            // Los días más recientes primero
            { $sort: { _id: -1 } }
        ]);
        res.json(resultado);
    } catch (error) {
        res.status(500).json({ error: error.message });
    }
});


//                          GET /api/estadisticas/ticket-medio                PEDIDOS

// Ticket medio
app.get('/api/estadisticas/ticket-medio', async (req, res) => {
    try {
        const resultado = await Pedido.aggregate([
            {
                $group: {
                    // null: todos los pedidos
                    _id: null,
                    ticketMedio: { $avg: "$precio_total" },
                    totalPedidos: { $sum: 1 }
                }
            }
        ]);
        res.json(resultado);
    } catch (error) {
        res.status(500).json({ error: error.message });
    }
});

// ==========================================
// ARRANQUE DEL SERVIDOR
// ==========================================
server.listen(PORT, () => {
    console.log(`Servidor escuchando en http://localhost:${PORT}`);
});