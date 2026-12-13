package Simulacion;

import java.util.ArrayList;
import javax.swing.JTextArea;

// Crea la lista compartida y arranca / para todos los hilos de la simulacion.
// Lo usan los botones INICIAR y DETENER de VentanaPrincipal.
public class ControladorSimulacion {

    private JTextArea txtCliente;
    private JTextArea txtCocina;
    private JTextArea txtBarra;

    private ListaPedidosSincronizada lista;
    private ArrayList<Thread> hilos = new ArrayList<>();

    public ControladorSimulacion(JTextArea txtCliente, JTextArea txtCocina, JTextArea txtBarra) {
        this.txtCliente = txtCliente;
        this.txtCocina = txtCocina;
        this.txtBarra = txtBarra;
    }

    public void iniciarSimulacion(int numClientes, int numCocineros) {
        txtCliente.setText("");
        txtCocina.setText("");
        txtBarra.setText("");

        lista = new ListaPedidosSincronizada(); // recurso compartido

        for (int i = 1; i <= numClientes; i++) {
            hilos.add(new HiloCliente("Cliente " + i, lista, txtCliente));
        }
        for (int i = 1; i <= numCocineros; i++) {
            hilos.add(new HiloCocinero("Cocinero " + i, lista, txtCocina));
        }
        hilos.add(new HiloBarra(lista, txtBarra));

        for (Thread hilo : hilos) {
            hilo.start();
        }
    }

    public void detenerSimulacion() {
        lista.cerrarSimulacion(); // despierta a los que esperan en la lista
        for (Thread hilo : hilos) {
            hilo.interrupt();
        }
        hilos.clear();
    }
}
