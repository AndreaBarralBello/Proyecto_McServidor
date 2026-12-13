package Simulacion;
 
import com.mycompany.mc_background.Api;
import com.mycompany.mc_background.GestorProductos;
import java.util.Random;
import org.json.JSONArray;
import org.json.JSONObject;
 
public class PedidoSimulado {
 
    // Estados del pedido (son los mismos numeros que usa el servidor en MongoDB)
    public static final int PENDIENTE = 0;   // En espera
    public static final int EN_COCINA = 1;   // Cocinando
    public static final int LISTO = 2;       // Listo para recoger
    public static final int ENTREGADO = 3;   // Recogido
 
    private static Random random = new Random();
 
    private long id;
    private JSONArray productos;  // productos elegidos: producto_id, nombre, precio, cantidad
    private double precioTotal;
    private int estado;
    private String idMongo;       // id que devuelve el servidor al guardarlo en MongoDB
 
    public PedidoSimulado(long id, JSONArray productos, double precioTotal) {
        this.id = id;
        this.productos = productos;
        this.precioTotal = precioTotal;
        this.estado = PENDIENTE;
    }
 
    // Lee los productos de la base de datos y elige entre 1 y 5 al azar.
    // Guarda el pedido en el servidor para que salga en la web, la app y el backoffice.
    // Devuelve null si no se pudieron leer los productos.
    public static PedidoSimulado crearPedidoAleatorio() {
        try {
            JSONArray catalogo = GestorProductos.obtenerListaProductos(); // productos de MySQL
            if (catalogo.length() == 0) {
                return null;
            }
 
            int cuantos = 1 + random.nextInt(5); // entre 1 y 5 productos
            JSONArray elegidos = new JSONArray();
            double total = 0;
 
            for (int i = 0; i < cuantos; i++) {
                // posicion al azar segun el tamaño de la lista
                JSONObject p = catalogo.getJSONObject(random.nextInt(catalogo.length()));
 
                JSONObject linea = new JSONObject();
                linea.put("producto_id", String.valueOf(p.get("id")));
                linea.put("nombre", p.getString("nombre"));
                linea.put("precio", p.getDouble("precio"));
                linea.put("cantidad", 1);
                elegidos.put(linea);
 
                total = total + p.getDouble("precio");
            }
 
            total = Math.round(total * 100) / 100.0; // dejamos 2 decimales
 
            PedidoSimulado pedido = new PedidoSimulado(System.currentTimeMillis(), elegidos, total);
            pedido.guardarEnServidor();
            return pedido;
 
        } catch (Exception e) {
            System.out.println("No se pudo crear el pedido: " + e.getMessage());
            return null;
        }
    }
 
    // POST /api/pedidos -> se guarda en MongoDB y el servidor avisa por Socket.IO (nuevo_pedido)
    private void guardarEnServidor() throws Exception {
        JSONObject json = new JSONObject();
        json.put("precio_total", precioTotal);
        json.put("productos", productos);
 
        String respuesta = Api.postJsonConRespuesta("/pedidos", json.toString());
        if (respuesta != null) {
            idMongo = new JSONObject(respuesta).optString("_id", null);
        }
    }
 
    // Cambia el estado aqui y en el servidor con PATCH (el servidor avisa por Socket.IO: estado_pedido)
    public void cambiarEstado(int nuevoEstado) {
        estado = nuevoEstado;
        if (idMongo == null) {
            return;
        }
        try {
            JSONObject json = new JSONObject();
            json.put("estado", estado);
            Api.patchJson("/pedidos/" + idMongo + "/estado", json.toString());
        } catch (Exception e) {
            System.out.println("Error al cambiar el estado: " + e.getMessage());
        }
    }
 
    public long getId() {
        return id;
    }
 
    public JSONArray getProductos() {
        return productos;
    }
 
    public double getPrecioTotal() {
        return precioTotal;
    }
 
    public int getEstado() {
        return estado;
    }
 
    public String getIdMongo() {
        return idMongo;
    }
 
    public String getNombreEstado() {
        switch (estado) {
            case PENDIENTE: return "En espera";
            case EN_COCINA: return "Cocinando";
            case LISTO: return "Listo para recoger";
            case ENTREGADO: return "Recogido";
            default: return "Desconocido";
        }
    }
 
    // Texto con los nombres de los productos, por ejemplo: "Burger, Patatas, Refresco"
    public String getNombresProductos() {
        String texto = "";
        for (int i = 0; i < productos.length(); i++) {
            if (i > 0) {
                texto = texto + ", ";
            }
            texto = texto + productos.getJSONObject(i).getString("nombre");
        }
        return texto;
    }
 
    @Override
    public String toString() {
        return "Pedido #" + id + " [" + getNombresProductos() + "] " + precioTotal + " euros - " + getNombreEstado();
    }
}
 