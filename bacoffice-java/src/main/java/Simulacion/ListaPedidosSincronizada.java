package Simulacion;
 
import java.util.ArrayList;
 
// Recurso compartido (monitor) entre clientes, cocineros y barra.
// Los metodos son synchronized para que solo entre un hilo a la vez,
// y se usa wait() / notifyAll() para esperar a que haya pedidos.
public class ListaPedidosSincronizada {
 
    private ArrayList<PedidoSimulado> pedidos = new ArrayList<>();
    private boolean cerrada = false;
 
    // Lo llama el HiloCliente
    public synchronized void agregarPedido(PedidoSimulado pedido) {
        pedidos.add(pedido);
        notifyAll(); // avisamos a los hilos que estan esperando
    }
 
    // El cocinero pide un pedido PENDIENTE y la barra uno LISTO.
    // Si no hay ninguno en ese estado, el hilo se queda esperando.
    // Devuelve null si se ha cerrado la simulacion.
    public synchronized PedidoSimulado cogerSiguientePedidoEnEstado(int estado) throws InterruptedException {
        while (!cerrada) {
            for (PedidoSimulado p : pedidos) {
                if (p.getEstado() == estado) {
                    pedidos.remove(p); // lo sacamos para que otro hilo no coja el mismo
                    return p;
                }
            }
            wait(); // no hay pedidos en ese estado, esperamos
        }
        return null;
    }
 
    public synchronized void cerrarSimulacion() {
        cerrada = true;
        notifyAll(); // despertamos a todos para que terminen
    }
}
 