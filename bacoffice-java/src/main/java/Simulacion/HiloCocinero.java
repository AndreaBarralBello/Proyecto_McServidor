package Simulacion;

import java.util.Random;
import java.util.concurrent.Semaphore;
import javax.swing.JTextArea;

// Coge pedidos pendientes, los cocina y los deja listos para la barra
public class HiloCocinero extends Thread {

    // Solo hay 2 fogones: como mucho 2 cocineros cocinando a la vez
    private static Semaphore fogones = new Semaphore(2);

    private String nombre;
    private ListaPedidosSincronizada lista;
    private JTextArea txtCocina;
    private Random random = new Random();

    public HiloCocinero(String nombre, ListaPedidosSincronizada lista, JTextArea txtCocina) {
        this.nombre = nombre;
        this.lista = lista;
        this.txtCocina = txtCocina;
    }

    @Override
    public void run() {
        EscritorPantalla.escribir(txtCocina, "[" + nombre + "] Listo para cocinar\n");

        while (!isInterrupted()) {
            try {
                PedidoSimulado pedido = lista.cogerSiguientePedidoEnEstado(PedidoSimulado.PENDIENTE);
                if (pedido == null) {
                    break; // simulacion cerrada
                }

                fogones.acquire(); // si los 2 fogones estan ocupados, espera
                try {
                    pedido.cambiarEstado(PedidoSimulado.EN_COCINA);
                    EscritorPantalla.escribir(txtCocina, "[" + nombre + "] Cocinando " + pedido + "\n");
                    Thread.sleep(3000 + random.nextInt(2001)); // entre 3 y 5 segundos
                } finally {
                    fogones.release();
                }

                pedido.cambiarEstado(PedidoSimulado.LISTO);
                lista.agregarPedido(pedido); // vuelve a la lista, ahora LISTO, para la barra
                EscritorPantalla.escribir(txtCocina, "[" + nombre + "] Terminado " + pedido + "\n");

            } catch (InterruptedException e) {
                break;
            }
        }
        EscritorPantalla.escribir(txtCocina, "[" + nombre + "] Ha terminado su turno\n");
    }
}
