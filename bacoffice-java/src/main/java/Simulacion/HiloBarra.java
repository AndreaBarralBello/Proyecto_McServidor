package Simulacion;

import java.util.Random;
import javax.swing.JTextArea;

// Coge los pedidos listos y simula la entrega al cliente
public class HiloBarra extends Thread {

    private ListaPedidosSincronizada lista;
    private JTextArea txtBarra;
    private Random random = new Random();

    public HiloBarra(ListaPedidosSincronizada lista, JTextArea txtBarra) {
        this.lista = lista;
        this.txtBarra = txtBarra;
    }

    @Override
    public void run() {
        EscritorPantalla.escribir(txtBarra, "[Barra] Abierta\n");

        while (!isInterrupted()) {
            try {
                PedidoSimulado pedido = lista.cogerSiguientePedidoEnEstado(PedidoSimulado.LISTO);
                if (pedido == null) {
                    break;
                }

                Thread.sleep(2000 + random.nextInt(1001)); // entre 2 y 3 segundos
                pedido.cambiarEstado(PedidoSimulado.ENTREGADO);
                EscritorPantalla.escribir(txtBarra, "[Barra] Entregado: " + pedido + "\n");

            } catch (InterruptedException e) {
                break;
            }
        }
        EscritorPantalla.escribir(txtBarra, "[Barra] Cerrada\n");
    }
}
