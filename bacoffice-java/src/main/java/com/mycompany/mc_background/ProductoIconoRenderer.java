package com.mycompany.mc_background;

import com.mycompany.mc_background.Producto;  // ajusta el paquete
import javax.swing.*;
import java.awt.*;

import javax.swing.*;
import java.awt.*;

public class ProductoIconoRenderer extends JPanel implements ListCellRenderer<Producto> {

    private static final int TAM_ICONO = 64;

    private final JLabel lblImagen = new JLabel();
    private final JLabel lblNombre = new JLabel();
    private final JLabel lblPrecio = new JLabel();

    public ProductoIconoRenderer() {
        // Usamos BorderLayout: imagen al oeste (izquierda), textos al centro
        setLayout(new BorderLayout(10, 0));
        setBorder(BorderFactory.createEmptyBorder(5, 5, 5, 5));

        // Configurar la etiqueta de la imagen
        lblImagen.setPreferredSize(new Dimension(TAM_ICONO, TAM_ICONO));
        lblImagen.setHorizontalAlignment(SwingConstants.CENTER);

        // Panel para los textos (nombre y precio) apilados verticalmente
        JPanel panelTextos = new JPanel();
        panelTextos.setLayout(new BoxLayout(panelTextos, BoxLayout.Y_AXIS));
        panelTextos.setOpaque(false); // Para que se vea el fondo de la celda
        panelTextos.add(lblNombre);
        panelTextos.add(Box.createRigidArea(new Dimension(0, 5))); // Separación
        panelTextos.add(lblPrecio);

        // Añadir todo al panel principal
        add(lblImagen, BorderLayout.WEST);
        add(panelTextos, BorderLayout.CENTER);
    }

    @Override
    public Component getListCellRendererComponent(
            JList<? extends Producto> list, Producto p,
            int index, boolean isSelected, boolean cellHasFocus) {

        // 1. Asignar los datos del producto
        lblImagen.setIcon(p.getIcono());
        lblNombre.setText(p.getNombre());
        lblPrecio.setText(String.format("%.2f €", p.getPrecio()));

        // 2. Colores según si está seleccionado o no
        if (isSelected) {
            setBackground(list.getSelectionBackground());
            setForeground(list.getSelectionForeground());
            lblNombre.setForeground(list.getSelectionForeground());
            lblPrecio.setForeground(list.getSelectionForeground());
        } else {
            setBackground(list.getBackground());
            setForeground(list.getForeground());
            lblNombre.setForeground(list.getForeground());
            lblPrecio.setForeground(list.getForeground());
        }

        // 3. Hacer el fondo visible
        setOpaque(true);

        return this;
    }
}