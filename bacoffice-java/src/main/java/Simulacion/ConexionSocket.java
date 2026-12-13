package Simulacion;

import com.mycompany.mc_background.Api;
import io.socket.client.IO;
import io.socket.client.Socket;
import java.net.URI;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * @author Andrea
 */
public class ConexionSocket {

    private static Socket socket;

    // Nombres legibles de cada estado del pedido
    private static final String[] NOMBRES_ESTADO = {"En espera", "Cocinando", "Listo para recoger", "Recogido"};

    public static void conectar(Runnable alRecibirCambio) {
        try {
            // Le digo al servidor que soy el backoffice (así lo muestra en su consola)
            IO.Options opciones = new IO.Options();
            opciones.query = "rol=backoffice";

            // Conectamos al servidor Node
            socket = IO.socket(URI.create("http://dam2.colexio-karbo.com:6040"), opciones);

            // Al conectar: confirmación + lista de pedidos actuales
            socket.on(Socket.EVENT_CONNECT, args -> {
                System.out.println("Conectado a Socket.IO en el Backoffice");
                imprimirPedidosActuales("PEDIDOS ACTUALES");
            });

            // Cuando Node haga io.emit('nuevo_pedido'), io.emit('estado_pedido') o io.emit('pedido_eliminado')
            socket.on("nuevo_pedido", args -> {
                System.out.println("[SERVIDOR] Nuevo pedido " + descripcion(args));
                alRecibirCambio.run();
            });
            socket.on("estado_pedido", args -> {
                System.out.println("[SERVIDOR] Cambio de estado " + descripcion(args));
                alRecibirCambio.run();
            });
            socket.on("pedido_eliminado", args -> {
                System.out.println("[SERVIDOR] Pedido eliminado");
                alRecibirCambio.run();
            });

            socket.connect();
        } catch (Exception e) {
            System.err.println("Error al conectar Socket: " + e.getMessage());
        }
    }

    public static void desconectar() {
        if (socket != null) {
            socket.disconnect();
        }
    }

    // Texto corto de un pedido recibido por socket: "#número | estado | total"
    private static String descripcion(Object[] args) {
        try {
            JSONObject p = (JSONObject) args[0];
            int estado = p.getInt("estado");
            return "#" + p.getString("pedido") + " | " + nombreEstado(estado)
                    + " | " + p.getDouble("precio_total") + "€";
        } catch (Exception e) {
            return "";
        }
    }

    private static String nombreEstado(int estado) {
        return (estado >= 0 && estado < NOMBRES_ESTADO.length) ? NOMBRES_ESTADO[estado] : "Estado " + estado;
    }

    // Pide los pedidos al servidor e imprime los que siguen activos (todos menos "Recogido")
    public static void imprimirPedidosActuales(String titulo) {
        try {
            JSONArray pedidos = new JSONArray(Api.get("/pedidos"));

            System.out.println("\n========== " + titulo + " ==========");
            int activos = 0;
            for (int i = 0; i < pedidos.length(); i++) {
                JSONObject p = pedidos.getJSONObject(i);
                int estado = p.getInt("estado");
                if (estado >= 3) continue;
                activos++;

                StringBuilder lineas = new StringBuilder();
                JSONArray prods = p.getJSONArray("productos");
                for (int j = 0; j < prods.length(); j++) {
                    JSONObject prod = prods.getJSONObject(j);
                    if (j > 0) lineas.append(", ");
                    lineas.append(prod.getInt("cantidad")).append("x ").append(prod.getString("nombre"));
                }

                System.out.println("#" + p.getString("pedido") + " | " + nombreEstado(estado)
                        + " | " + p.getDouble("precio_total") + "€ | " + lineas);
            }
            if (activos == 0) {
                System.out.println("(no hay pedidos activos)");
            }
            System.out.println("==========================================\n");
        } catch (Exception e) {
            System.err.println("No se pudieron leer los pedidos: " + e.getMessage());
        }
    }
}