package Simulacion;
 
import javax.swing.JTextArea;
import javax.swing.SwingUtilities;
 
// Los hilos escriben en los JTextArea a traves de esta clase.
// Swing no es seguro con varios hilos: si muchos hilos hacen append a la vez
// salta un error, asi que el texto se añade desde el hilo de la interfaz con invokeLater.
public class EscritorPantalla {
 
    public static void escribir(JTextArea area, String texto) {
        SwingUtilities.invokeLater(() -> {
            area.append(texto);
            area.setCaretPosition(area.getDocument().getLength()); // baja el scroll al final
        });
    }
}
 