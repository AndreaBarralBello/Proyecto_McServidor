package Simulacion;

import java.util.Random;
import javax.swing.JTextArea;

// Genera pedidos al azar cada 3-6 segundos y los mete en la lista compartida
public class HiloCliente extends Thread {

    private String nombre;
    private ListaPedidosSincronizada lista;
    private JTextArea txtCliente;
    private Random random = new Random();

    public HiloCliente(String nombre, ListaPedidosSincronizada lista, JTextArea txtCliente) {
        this.nombre = nombre;
        this.lista = lista;
        this.txtCliente = txtCliente;
    }

    @Override
    public void run() {
        EscritorPantalla.escribir(txtCliente, "[" + nombre + "] Ha entrado en el local\n");

        while (!isInterrupted()) {
            try {
                Thread.sleep(3000 + random.nextInt(3001)); // entre 3 y 6 segundos

                PedidoSimulado pedido = PedidoSimulado.crearPedidoAleatorio();
                if (pedido == null) {
                    EscritorPantalla.escribir(txtCliente, "[" + nombre + "] No hay conexion con la base de datos\n");
                    continue;
                }
                EscritorPantalla.escribir(txtCliente, "[" + nombre + "] Ha pedido: " + pedido + "\n");
                lista.agregarPedido(pedido);

            } catch (InterruptedException e) {
                break; // se ha pulsado Detener
            }
        }
        EscritorPantalla.escribir(txtCliente, "[" + nombre + "] Se ha ido\n");
    }
}
