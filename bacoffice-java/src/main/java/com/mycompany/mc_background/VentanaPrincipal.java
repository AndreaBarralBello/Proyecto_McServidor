package com.mycompany.mc_background;

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/GUIForms/JFrame.java to edit this template
 */
import Simulacion.ConexionSocket;
import Simulacion.ControladorSimulacion;
import com.mycompany.mc_background.GestorPedidos;
import com.mycompany.mc_background.Producto;

import static com.mycompany.mc_background.GestorPedidos.obtenerListaPedidos;
import com.mycompany.mc_background.GestorProductos;
import java.awt.CardLayout;
import java.awt.Component;
import java.awt.Image;
import java.net.URL;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.util.Base64;
import javax.swing.JFileChooser;
import javax.swing.filechooser.FileNameExtensionFilter;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.imageio.ImageIO;
import javax.swing.DefaultListModel;
import javax.swing.ImageIcon;
import javax.swing.JFileChooser;
import javax.swing.JList;
import javax.swing.JOptionPane;
import org.json.JSONArray;
import org.json.JSONObject;
import Simulacion.ConexionSocket;

/**
 *
 * @author Andrea
 */
public class VentanaPrincipal extends javax.swing.JFrame {

    List<String> listaProductos = new ArrayList<>();
    List<String> listaIdsMongo = new java.util.ArrayList<>();

    DefaultListModel<Producto> modeloProductos = new DefaultListModel<>();

    // Modelo para la lista de PEDIDOS (no confundir con modeloProductos)
    private DefaultListModel<String> modeloListaPedidos = new DefaultListModel<>();

    private String informeActual = "";

    // Arriba del todo, junto a tus variables
    private Simulacion.ControladorSimulacion controlador;

    // 3. Convertir la imagen a texto Base64
    /**
     * Creates new form VentanaPrincipal
     */
    public VentanaPrincipal() {
        this.listaProductos = new ArrayList<>();
        initComponents();

        listaVisualProductos.setModel(modeloProductos);
        listaVisualProductos.setCellRenderer(new ProductoIconoRenderer());

        //los paneles
        panelContenedor.add(panelPedidos, "PEDIDOS");
        panelContenedor.add(panelInformes, "INFORMES");
        panelContenedor.add(panelSimulacion, "SIMULACION");
        panelContenedor.add(panelProductos, "PRODUCTOS");

        panelPedidos.setSize(600, 800);
        panelInformes.setSize(600, 800);
        panelSimulacion.setSize(600, 800);
        panelProductos.setSize(600, 800);

        listaPedidos.setModel(modeloListaPedidos);
        listaPedidos.setSelectionMode(javax.swing.ListSelectionModel.SINGLE_SELECTION);
        listaPedidos.setFont(new java.awt.Font("Monospaced", java.awt.Font.PLAIN, 13));

// Cuando el servidor avise de un cambio, recargo la lista en el hilo de Swing
        ConexionSocket.conectar(()
                -> javax.swing.SwingUtilities.invokeLater(() -> cargarPedidosEnLista())
        );
        cargarPedidosEnLista();

    }

    public void cargarPedidosEnLista() {
        try {
            String respuesta = Api.get("/pedidos");
            JSONArray pedidos = new JSONArray(respuesta);

            // Guardo qué pedido estaba seleccionado
            String idSeleccionado = null;
            int indice = listaPedidos.getSelectedIndex();
            if (indice >= 0 && indice < listaIdsMongo.size()) {
                idSeleccionado = listaIdsMongo.get(indice);
            }

            modeloListaPedidos.clear();
            listaIdsMongo.clear();

            for (int i = 0; i < pedidos.length(); i++) {
                JSONObject pedido = pedidos.getJSONObject(i);

                // "2x Hamburguesa, 1x Cola"
                StringBuilder productos = new StringBuilder();
                JSONArray lista = pedido.optJSONArray("productos");
                if (lista != null) {
                    for (int j = 0; j < lista.length(); j++) {
                        JSONObject prod = lista.getJSONObject(j);
                        if (j > 0) {
                            productos.append(", ");
                        }
                        productos.append(prod.optInt("cantidad", 1))
                                .append("x ")
                                .append(prod.optString("nombre", "?"));
                    }
                }

                String texto = "#" + String.valueOf(pedido.opt("pedido"))
                        + " | " + nombreEstado(pedido.optInt("estado", 0))
                        + " | " + String.format("%.2f", pedido.optDouble("precio_total", 0.0)) + " €"
                        + " | " + productos;

                modeloListaPedidos.addElement(texto);
                listaIdsMongo.add(pedido.getString("_id"));
            }

            // Vuelvo a seleccionar el que estaba elegido
            if (idSeleccionado != null) {
                int nuevo = listaIdsMongo.indexOf(idSeleccionado);
                if (nuevo >= 0) {
                    listaPedidos.setSelectedIndex(nuevo);
                }
            }

        } catch (Exception e) {
            System.err.println("No se pudieron cargar los pedidos: " + e.getMessage());
        }
    }

    // Ajusta los textos a los estados que use tu servidor
    private String nombreEstado(int estado) {
        switch (estado) {
            case 0:
                return "PENDIENTE";
            case 1:
                return "EN COCINA";
            case 2:
                return "LISTO";
            case 3:
                return "ENTREGADO";
            default:
                return "ESTADO " + estado;
        }
    }

//Lista de productos
    /**
     * This method is called from within the constructor to initialize the form.
     * WARNING: Do NOT modify this code. The content of this method is always
     * regenerated by the Form Editor.
     */
    @SuppressWarnings("unchecked")
    // <editor-fold defaultstate="collapsed" desc="Generated Code">//GEN-BEGIN:initComponents
    private void initComponents() {

        panelBotones = new javax.swing.JPanel();
        Informes = new javax.swing.JButton();
        Productos = new javax.swing.JButton();
        Simulacion = new javax.swing.JButton();
        Pedidos = new javax.swing.JButton();
        panelContenedor = new javax.swing.JPanel();
        panelPedidos = new javax.swing.JPanel();
        btnRecargarPedidos = new javax.swing.JButton();
        btnEliminarPedido = new javax.swing.JButton();
        jScrollPane6 = new javax.swing.JScrollPane();
        listaPedidos = new javax.swing.JList<>();
        panelSimulacion = new javax.swing.JPanel();
        btnIniciarSimulacion = new javax.swing.JButton();
        btnDetenerSimulacion = new javax.swing.JButton();
        jScrollPane1 = new javax.swing.JScrollPane();
        txtCocina = new javax.swing.JTextArea();
        jScrollPane3 = new javax.swing.JScrollPane();
        txtCliente = new javax.swing.JTextArea();
        jLabel4 = new javax.swing.JLabel();
        jLabel5 = new javax.swing.JLabel();
        jScrollPane4 = new javax.swing.JScrollPane();
        txtBarra = new javax.swing.JTextArea();
        jLabel6 = new javax.swing.JLabel();
        panelInformes = new javax.swing.JPanel();
        btnExportarXML = new javax.swing.JButton();
        jScrollPane5 = new javax.swing.JScrollPane();
        areaInformes = new javax.swing.JTextArea();
        btnTop10Productos = new javax.swing.JButton();
        jLabel7 = new javax.swing.JLabel();
        btnTicketMedio = new javax.swing.JButton();
        btnVentasPorDia = new javax.swing.JButton();
        btnExportarJson = new javax.swing.JButton();
        panelProductos = new javax.swing.JPanel();
        jPanel1 = new javax.swing.JPanel();
        btnMostrarProductos = new javax.swing.JButton();
        btnNuevoProducto = new javax.swing.JButton();
        btnBorrarProducto = new javax.swing.JButton();
        btnActualizarProducto = new javax.swing.JButton();
        jLabel1 = new javax.swing.JLabel();
        jLabel2 = new javax.swing.JLabel();
        jLabel3 = new javax.swing.JLabel();
        lblNombreProducto = new javax.swing.JTextField();
        lblPrecioProducto = new javax.swing.JTextField();
        lblCategoriaProducto = new javax.swing.JTextField();
        jScrollPane7 = new javax.swing.JScrollPane();
        listaVisualProductos = new javax.swing.JList<>();
        jLabel8 = new javax.swing.JLabel();
        jLabel9 = new javax.swing.JLabel();
        jLabel10 = new javax.swing.JLabel();

        setDefaultCloseOperation(javax.swing.WindowConstants.EXIT_ON_CLOSE);

        panelBotones.setBackground(new java.awt.Color(62, 39, 35));
        panelBotones.setLayout(new java.awt.GridLayout(1, 0));

        Informes.setBackground(new java.awt.Color(211, 47, 47));
        Informes.setForeground(new java.awt.Color(255, 255, 255));
        Informes.setText("Informes");
        Informes.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                InformesActionPerformed(evt);
            }
        });
        panelBotones.add(Informes);

        Productos.setBackground(new java.awt.Color(211, 47, 47));
        Productos.setForeground(new java.awt.Color(255, 255, 255));
        Productos.setText("Productos");
        Productos.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                ProductosActionPerformed(evt);
            }
        });
        panelBotones.add(Productos);

        Simulacion.setBackground(new java.awt.Color(211, 47, 47));
        Simulacion.setForeground(new java.awt.Color(255, 255, 255));
        Simulacion.setText("Simulación");
        Simulacion.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                SimulacionActionPerformed(evt);
            }
        });
        panelBotones.add(Simulacion);

        Pedidos.setBackground(new java.awt.Color(211, 47, 47));
        Pedidos.setForeground(new java.awt.Color(255, 255, 255));
        Pedidos.setText("Pedidos");
        Pedidos.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                PedidosActionPerformed(evt);
            }
        });
        panelBotones.add(Pedidos);

        panelContenedor.setBackground(new java.awt.Color(232, 200, 114));
        panelContenedor.setLayout(new java.awt.CardLayout());

        panelPedidos.setBackground(new java.awt.Color(232, 200, 114));

        btnRecargarPedidos.setBackground(new java.awt.Color(230, 81, 0));
        btnRecargarPedidos.setText("RECARGAR");
        btnRecargarPedidos.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                btnRecargarPedidosActionPerformed(evt);
            }
        });

        btnEliminarPedido.setBackground(new java.awt.Color(230, 81, 0));
        btnEliminarPedido.setText("ELIMINAR");
        btnEliminarPedido.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                btnEliminarPedidoActionPerformed(evt);
            }
        });

        jScrollPane6.setViewportView(listaPedidos);

        javax.swing.GroupLayout panelPedidosLayout = new javax.swing.GroupLayout(panelPedidos);
        panelPedidos.setLayout(panelPedidosLayout);
        panelPedidosLayout.setHorizontalGroup(
            panelPedidosLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
            .addGroup(panelPedidosLayout.createSequentialGroup()
                .addGroup(panelPedidosLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
                    .addGroup(panelPedidosLayout.createSequentialGroup()
                        .addGap(224, 224, 224)
                        .addComponent(btnEliminarPedido)
                        .addGap(18, 18, 18)
                        .addComponent(btnRecargarPedidos))
                    .addGroup(panelPedidosLayout.createSequentialGroup()
                        .addGap(102, 102, 102)
                        .addComponent(jScrollPane6, javax.swing.GroupLayout.PREFERRED_SIZE, 433, javax.swing.GroupLayout.PREFERRED_SIZE)))
                .addGap(120, 120, 120))
        );
        panelPedidosLayout.setVerticalGroup(
            panelPedidosLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
            .addGroup(panelPedidosLayout.createSequentialGroup()
                .addGap(54, 54, 54)
                .addComponent(jScrollPane6, javax.swing.GroupLayout.PREFERRED_SIZE, 268, javax.swing.GroupLayout.PREFERRED_SIZE)
                .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.RELATED, 69, Short.MAX_VALUE)
                .addGroup(panelPedidosLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.BASELINE)
                    .addComponent(btnRecargarPedidos)
                    .addComponent(btnEliminarPedido))
                .addGap(18, 18, 18))
        );

        panelContenedor.add(panelPedidos, "card5");

        panelSimulacion.setBackground(new java.awt.Color(232, 200, 114));

        btnIniciarSimulacion.setBackground(new java.awt.Color(230, 81, 0));
        btnIniciarSimulacion.setText("INICIAR");
        btnIniciarSimulacion.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                btnIniciarSimulacionActionPerformed(evt);
            }
        });

        btnDetenerSimulacion.setBackground(new java.awt.Color(230, 81, 0));
        btnDetenerSimulacion.setText("DETENER");
        btnDetenerSimulacion.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                btnDetenerSimulacionActionPerformed(evt);
            }
        });

        txtCocina.setColumns(20);
        txtCocina.setRows(5);
        jScrollPane1.setViewportView(txtCocina);

        txtCliente.setColumns(20);
        txtCliente.setRows(5);
        jScrollPane3.setViewportView(txtCliente);

        jLabel4.setText("Cocina");

        jLabel5.setText("Cliente");

        txtBarra.setColumns(20);
        txtBarra.setRows(5);
        jScrollPane4.setViewportView(txtBarra);

        jLabel6.setText("Barra");

        javax.swing.GroupLayout panelSimulacionLayout = new javax.swing.GroupLayout(panelSimulacion);
        panelSimulacion.setLayout(panelSimulacionLayout);
        panelSimulacionLayout.setHorizontalGroup(
            panelSimulacionLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
            .addGroup(panelSimulacionLayout.createSequentialGroup()
                .addContainerGap(javax.swing.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)
                .addComponent(btnIniciarSimulacion)
                .addGap(38, 38, 38)
                .addComponent(btnDetenerSimulacion)
                .addGap(59, 59, 59))
            .addGroup(panelSimulacionLayout.createSequentialGroup()
                .addContainerGap()
                .addGroup(panelSimulacionLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
                    .addGroup(javax.swing.GroupLayout.Alignment.TRAILING, panelSimulacionLayout.createSequentialGroup()
                        .addGroup(panelSimulacionLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.TRAILING)
                            .addComponent(jScrollPane4)
                            .addComponent(jScrollPane3, javax.swing.GroupLayout.Alignment.LEADING, javax.swing.GroupLayout.PREFERRED_SIZE, 403, javax.swing.GroupLayout.PREFERRED_SIZE)
                            .addComponent(jScrollPane1, javax.swing.GroupLayout.Alignment.LEADING))
                        .addGap(246, 246, 246))
                    .addGroup(panelSimulacionLayout.createSequentialGroup()
                        .addGroup(panelSimulacionLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
                            .addComponent(jLabel5)
                            .addComponent(jLabel4)
                            .addComponent(jLabel6))
                        .addContainerGap(javax.swing.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE))))
        );
        panelSimulacionLayout.setVerticalGroup(
            panelSimulacionLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
            .addGroup(javax.swing.GroupLayout.Alignment.TRAILING, panelSimulacionLayout.createSequentialGroup()
                .addContainerGap()
                .addComponent(jLabel5)
                .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.RELATED)
                .addComponent(jScrollPane3, javax.swing.GroupLayout.PREFERRED_SIZE, 66, javax.swing.GroupLayout.PREFERRED_SIZE)
                .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.UNRELATED)
                .addComponent(jLabel4)
                .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.RELATED)
                .addComponent(jScrollPane1, javax.swing.GroupLayout.PREFERRED_SIZE, 99, javax.swing.GroupLayout.PREFERRED_SIZE)
                .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.RELATED, 17, Short.MAX_VALUE)
                .addComponent(jLabel6)
                .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.RELATED)
                .addComponent(jScrollPane4, javax.swing.GroupLayout.PREFERRED_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.PREFERRED_SIZE)
                .addGap(18, 18, 18)
                .addGroup(panelSimulacionLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.BASELINE)
                    .addComponent(btnIniciarSimulacion)
                    .addComponent(btnDetenerSimulacion))
                .addContainerGap())
        );

        panelContenedor.add(panelSimulacion, "card5");

        panelInformes.setBackground(new java.awt.Color(232, 200, 114));

        btnExportarXML.setBackground(new java.awt.Color(230, 81, 0));
        btnExportarXML.setText("EXPORTAR XML");
        btnExportarXML.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                btnExportarXMLActionPerformed(evt);
            }
        });

        areaInformes.setColumns(20);
        areaInformes.setRows(5);
        jScrollPane5.setViewportView(areaInformes);

        btnTop10Productos.setText("Top 10 Productos");
        btnTop10Productos.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                btnTop10ProductosActionPerformed(evt);
            }
        });

        jLabel7.setText("Tipo de informe:");

        btnTicketMedio.setText("Ticket Medio");
        btnTicketMedio.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                btnTicketMedioActionPerformed(evt);
            }
        });

        btnVentasPorDia.setText("Ventas por Día");
        btnVentasPorDia.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                btnVentasPorDiaActionPerformed(evt);
            }
        });

        btnExportarJson.setBackground(new java.awt.Color(230, 81, 0));
        btnExportarJson.setText("EXPORTAR JSON");
        btnExportarJson.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                btnExportarJsonActionPerformed(evt);
            }
        });

        javax.swing.GroupLayout panelInformesLayout = new javax.swing.GroupLayout(panelInformes);
        panelInformes.setLayout(panelInformesLayout);
        panelInformesLayout.setHorizontalGroup(
            panelInformesLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
            .addGroup(panelInformesLayout.createSequentialGroup()
                .addGap(59, 59, 59)
                .addComponent(jScrollPane5, javax.swing.GroupLayout.PREFERRED_SIZE, 444, javax.swing.GroupLayout.PREFERRED_SIZE)
                .addGap(35, 35, 35)
                .addGroup(panelInformesLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
                    .addComponent(jLabel7)
                    .addComponent(btnTop10Productos)
                    .addComponent(btnTicketMedio)
                    .addComponent(btnVentasPorDia))
                .addContainerGap(javax.swing.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE))
            .addGroup(javax.swing.GroupLayout.Alignment.TRAILING, panelInformesLayout.createSequentialGroup()
                .addContainerGap(javax.swing.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)
                .addGroup(panelInformesLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
                    .addComponent(btnExportarJson)
                    .addComponent(btnExportarXML))
                .addGap(68, 68, 68))
        );
        panelInformesLayout.setVerticalGroup(
            panelInformesLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
            .addGroup(panelInformesLayout.createSequentialGroup()
                .addGroup(panelInformesLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
                    .addGroup(panelInformesLayout.createSequentialGroup()
                        .addGap(74, 74, 74)
                        .addComponent(jScrollPane5, javax.swing.GroupLayout.PREFERRED_SIZE, 214, javax.swing.GroupLayout.PREFERRED_SIZE))
                    .addGroup(panelInformesLayout.createSequentialGroup()
                        .addGap(30, 30, 30)
                        .addComponent(jLabel7)
                        .addGap(44, 44, 44)
                        .addComponent(btnTop10Productos)
                        .addGap(18, 18, 18)
                        .addComponent(btnTicketMedio)
                        .addGap(18, 18, 18)
                        .addComponent(btnVentasPorDia)))
                .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.RELATED, 39, Short.MAX_VALUE)
                .addComponent(btnExportarXML)
                .addGap(18, 18, 18)
                .addComponent(btnExportarJson)
                .addGap(41, 41, 41))
        );

        panelContenedor.add(panelInformes, "card3");

        panelProductos.setBackground(new java.awt.Color(232, 200, 114));

        jPanel1.setLayout(new java.awt.GridLayout(1, 0));

        btnMostrarProductos.setBackground(new java.awt.Color(230, 81, 0));
        btnMostrarProductos.setText("MOSTRAR");
        btnMostrarProductos.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                btnMostrarProductosActionPerformed(evt);
            }
        });
        jPanel1.add(btnMostrarProductos);

        btnNuevoProducto.setBackground(new java.awt.Color(230, 81, 0));
        btnNuevoProducto.setText("NUEVO");
        btnNuevoProducto.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                btnNuevoProductoActionPerformed(evt);
            }
        });
        jPanel1.add(btnNuevoProducto);

        btnBorrarProducto.setBackground(new java.awt.Color(230, 81, 0));
        btnBorrarProducto.setText("BORRAR");
        btnBorrarProducto.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                btnBorrarProductoActionPerformed(evt);
            }
        });
        jPanel1.add(btnBorrarProducto);

        btnActualizarProducto.setBackground(new java.awt.Color(230, 81, 0));
        btnActualizarProducto.setText("ACTUALIZAR");
        btnActualizarProducto.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                btnActualizarProductoActionPerformed(evt);
            }
        });
        jPanel1.add(btnActualizarProducto);

        jLabel1.setText("Nombre:");

        jLabel2.setText("Precio:");

        jLabel3.setText("Categoria: ");

        listaVisualProductos.setFixedCellHeight(80);
        jScrollPane7.setViewportView(listaVisualProductos);

        jLabel8.setText("Hamburguesa: 1");

        jLabel9.setText("Bebida: 2");

        jLabel10.setText("Postre: 3");

        javax.swing.GroupLayout panelProductosLayout = new javax.swing.GroupLayout(panelProductos);
        panelProductos.setLayout(panelProductosLayout);
        panelProductosLayout.setHorizontalGroup(
            panelProductosLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
            .addGroup(panelProductosLayout.createSequentialGroup()
                .addContainerGap()
                .addGroup(panelProductosLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.TRAILING)
                    .addComponent(jPanel1, javax.swing.GroupLayout.PREFERRED_SIZE, 430, javax.swing.GroupLayout.PREFERRED_SIZE)
                    .addGroup(panelProductosLayout.createSequentialGroup()
                        .addComponent(jScrollPane7, javax.swing.GroupLayout.PREFERRED_SIZE, 344, javax.swing.GroupLayout.PREFERRED_SIZE)
                        .addGroup(panelProductosLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
                            .addGroup(panelProductosLayout.createSequentialGroup()
                                .addGap(42, 42, 42)
                                .addGroup(panelProductosLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.TRAILING)
                                    .addComponent(jLabel1)
                                    .addComponent(jLabel2)
                                    .addComponent(jLabel3))
                                .addGap(18, 18, 18)
                                .addGroup(panelProductosLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING, false)
                                    .addComponent(lblNombreProducto)
                                    .addComponent(lblPrecioProducto)
                                    .addComponent(lblCategoriaProducto, javax.swing.GroupLayout.DEFAULT_SIZE, 179, Short.MAX_VALUE)))
                            .addGroup(panelProductosLayout.createSequentialGroup()
                                .addGap(30, 30, 30)
                                .addGroup(panelProductosLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
                                    .addComponent(jLabel9)
                                    .addComponent(jLabel8)
                                    .addComponent(jLabel10))))))
                .addContainerGap(21, Short.MAX_VALUE))
        );
        panelProductosLayout.setVerticalGroup(
            panelProductosLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
            .addGroup(javax.swing.GroupLayout.Alignment.TRAILING, panelProductosLayout.createSequentialGroup()
                .addGroup(panelProductosLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.TRAILING)
                    .addGroup(panelProductosLayout.createSequentialGroup()
                        .addGap(50, 50, 50)
                        .addGroup(panelProductosLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.TRAILING)
                            .addComponent(jLabel1)
                            .addComponent(lblNombreProducto, javax.swing.GroupLayout.PREFERRED_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.PREFERRED_SIZE))
                        .addGap(23, 23, 23)
                        .addGroup(panelProductosLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.BASELINE)
                            .addComponent(jLabel2)
                            .addComponent(lblPrecioProducto, javax.swing.GroupLayout.PREFERRED_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.PREFERRED_SIZE))
                        .addGap(27, 27, 27)
                        .addGroup(panelProductosLayout.createParallelGroup(javax.swing.GroupLayout.Alignment.BASELINE)
                            .addComponent(jLabel3)
                            .addComponent(lblCategoriaProducto, javax.swing.GroupLayout.PREFERRED_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.PREFERRED_SIZE))
                        .addGap(31, 31, 31)
                        .addComponent(jLabel8)
                        .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.UNRELATED)
                        .addComponent(jLabel9)
                        .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.UNRELATED)
                        .addComponent(jLabel10)
                        .addGap(80, 80, 80))
                    .addGroup(javax.swing.GroupLayout.Alignment.LEADING, panelProductosLayout.createSequentialGroup()
                        .addGap(56, 56, 56)
                        .addComponent(jScrollPane7, javax.swing.GroupLayout.PREFERRED_SIZE, 254, javax.swing.GroupLayout.PREFERRED_SIZE)
                        .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.RELATED)))
                .addComponent(jPanel1, javax.swing.GroupLayout.PREFERRED_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.PREFERRED_SIZE))
        );

        panelContenedor.add(panelProductos, "card4");

        javax.swing.GroupLayout layout = new javax.swing.GroupLayout(getContentPane());
        getContentPane().setLayout(layout);
        layout.setHorizontalGroup(
            layout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
            .addComponent(panelBotones, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)
            .addComponent(panelContenedor, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)
        );
        layout.setVerticalGroup(
            layout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
            .addGroup(javax.swing.GroupLayout.Alignment.TRAILING, layout.createSequentialGroup()
                .addComponent(panelBotones, javax.swing.GroupLayout.PREFERRED_SIZE, 68, javax.swing.GroupLayout.PREFERRED_SIZE)
                .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.RELATED)
                .addComponent(panelContenedor, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE))
        );

        pack();
    }// </editor-fold>//GEN-END:initComponents

    private void PedidosActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_PedidosActionPerformed
        // TODO add your handling code here:
        ((CardLayout) panelContenedor.getLayout()).show(panelContenedor, "PEDIDOS");
    }//GEN-LAST:event_PedidosActionPerformed

    private void InformesActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_InformesActionPerformed
        // TODO add your handling code here:
        ((CardLayout) panelContenedor.getLayout()).show(panelContenedor, "INFORMES");
    }//GEN-LAST:event_InformesActionPerformed

    private void ProductosActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_ProductosActionPerformed
        // TODO add your handling code here:
        ((CardLayout) panelContenedor.getLayout()).show(panelContenedor, "PRODUCTOS");
    }//GEN-LAST:event_ProductosActionPerformed

    private void SimulacionActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_SimulacionActionPerformed
        // TODO add your handling code here:
        ((CardLayout) panelContenedor.getLayout()).show(panelContenedor, "SIMULACION");
    }//GEN-LAST:event_SimulacionActionPerformed

    private void btnMostrarProductosActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_btnMostrarProductosActionPerformed
        // TODO add your handling code here:

        try {
            JSONArray arr = GestorProductos.obtenerListaProductos();
            modeloProductos.clear();

            for (int i = 0; i < arr.length(); i++) {
                JSONObject o = arr.getJSONObject(i);

                Producto p = new Producto();
                // Usamos los nombres exactos de tu JSON:
                p.setId(o.optInt("id", 0));
                p.setNombre(o.optString("nombre", "Sin nombre"));
                p.setPrecio(o.optDouble("precio", 0.0));
                p.setIdCategoria(o.optInt("id_categoria", 0)); // Ojo: id_categoria
                p.setImagenUrl(o.optString("imagen", null));

                // Descargar imagen
                try {
                    if (p.getImagenUrl() != null && !p.getImagenUrl().isBlank()) {
                        Image img = ImageIO.read(new URL(p.getImagenUrl()));
                        if (img != null) {
                            Image escalada = img.getScaledInstance(64, 64, Image.SCALE_SMOOTH);
                            p.setIcono(new ImageIcon(escalada));
                        }
                    }
                } catch (Exception e) {
                    p.setIcono(null);
                }

                modeloProductos.addElement(p);
            }
        } catch (Exception ex) {
            JOptionPane.showMessageDialog(this, "Error: " + ex.getMessage());
        }
    }//GEN-LAST:event_btnMostrarProductosActionPerformed

    private void btnNuevoProductoActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_btnNuevoProductoActionPerformed
        // TODO add your handling code here:

        String nombre = lblNombreProducto.getText().trim();
        String precioStr = lblPrecioProducto.getText().trim().replace(',', '.');
        String categoriaStr = lblCategoriaProducto.getText().trim();


        if (nombre.isEmpty() || precioStr.isEmpty() || categoriaStr.isEmpty()) {
            JOptionPane.showMessageDialog(this, "Rellena nombre, precio y categoría.");
            return;
        }

        try {
            double precio = Double.parseDouble(precioStr);
            int idCategoria = Integer.parseInt(categoriaStr);

            JFileChooser fileChooser = new JFileChooser();
            fileChooser.setDialogTitle("Selecciona la imagen del producto");
            fileChooser.setFileFilter(new FileNameExtensionFilter("Imágenes", "jpg", "jpeg", "png"));

            int seleccion = fileChooser.showOpenDialog(this);
            if (seleccion != JFileChooser.APPROVE_OPTION) {
                return; 
            }

            File archivoImagen = fileChooser.getSelectedFile();

            byte[] bytesImagen = Files.readAllBytes(archivoImagen.toPath());
            String base64 = Base64.getEncoder().encodeToString(bytesImagen);

            int nuevoId = GestorProductos.crearProducto(nombre, precio, idCategoria);

            if (nuevoId > 0) {

                boolean subidaOk = GestorProductos.subirImagen(nuevoId, base64);

                if (subidaOk) {
                    JOptionPane.showMessageDialog(this, "¡Producto y foto creados correctamente!");
                    lblNombreProducto.setText("");
                    lblPrecioProducto.setText("");
                    lblCategoriaProducto.setText("");
                    // Refrescar lista
                    btnMostrarProductosActionPerformed(null);
                } else {
                    JOptionPane.showMessageDialog(this, "Producto creado, pero falló la subida de la foto.");
                }
            } else {
                JOptionPane.showMessageDialog(this, "Error al crear el producto en MySQL.");
            }

        } catch (NumberFormatException ex) {
            JOptionPane.showMessageDialog(this, "El precio o la categoría deben ser números válidos.");
        } catch (Exception ex) {
            JOptionPane.showMessageDialog(this, "Error inesperado: " + ex.getMessage());
        }

    }//GEN-LAST:event_btnNuevoProductoActionPerformed

    private void btnBorrarProductoActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_btnBorrarProductoActionPerformed
        // TODO add your handling code here:

        Producto seleccionado = listaVisualProductos.getSelectedValue();

        if (seleccionado == null) {
            JOptionPane.showMessageDialog(this, "Por favor, selecciona un producto de la lista para borrar.");
            return;
        }

        int confirmacion = JOptionPane.showConfirmDialog(
                this,
                "¿Seguro que quieres borrar el producto \"" + seleccionado.getNombre() + "\"?",
                "Confirmar borrado",
                JOptionPane.YES_NO_OPTION
        );

        if (confirmacion == JOptionPane.YES_OPTION) {
            boolean borrado = GestorProductos.eliminarProductoNombre(seleccionado.getNombre());

            if (borrado) {
                JOptionPane.showMessageDialog(this, "Producto borrado correctamente.");
                btnMostrarProductosActionPerformed(null);
            } else {
                JOptionPane.showMessageDialog(this, "Error al borrar el producto en el servidor.");
            }
        }
    }//GEN-LAST:event_btnBorrarProductoActionPerformed

    private void btnActualizarProductoActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_btnActualizarProductoActionPerformed
        // TODO add your handling code here:

        String nombre = lblNombreProducto.getText().trim();
        String precioStr = lblPrecioProducto.getText().trim().replace(',', '.');

        if (nombre.isEmpty() || precioStr.isEmpty()) {
            javax.swing.JOptionPane.showMessageDialog(this, "Introduce el nombre y el nuevo precio.");
            return;
        }

        try {
            double precioNum = Double.parseDouble(precioStr);

            int idProducto = -1;
            for (int i = 0; i < modeloProductos.getSize(); i++) {
                Producto p = modeloProductos.getElementAt(i);
                if (p.getNombre().equalsIgnoreCase(nombre)) {
                    idProducto = p.getId();
                    break;
                }
            }

            if (idProducto == -1) {
                javax.swing.JOptionPane.showMessageDialog(this, "No se encontró el producto en la lista.");
                return;
            }

         
            org.json.JSONObject json = new org.json.JSONObject();
            json.put("precio", precioNum);


            boolean actualizado = Api.putJson("/productos/" + idProducto, json.toString());

            if (actualizado) {
                javax.swing.JOptionPane.showMessageDialog(this, "Precio actualizado correctamente.");
                lblNombreProducto.setText("");
                lblPrecioProducto.setText("");
                btnMostrarProductosActionPerformed(null); // Recargamos la lista
            } else {
                javax.swing.JOptionPane.showMessageDialog(this, "Error: El servidor no pudo actualizar el producto.");
            }
        } catch (NumberFormatException ex) {
            javax.swing.JOptionPane.showMessageDialog(this, "El precio debe ser un número válido.");
        } catch (Exception ex) {
            javax.swing.JOptionPane.showMessageDialog(this, "Error: " + ex.getMessage());
        }


    }//GEN-LAST:event_btnActualizarProductoActionPerformed

    private void btnIniciarSimulacionActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_btnIniciarSimulacionActionPerformed

        System.out.println("1. ¡Botón INICIAR pulsado!");

        // Si ya hay una simulación en marcha, no arranco otra encima
        if (controlador != null) {
            JOptionPane.showMessageDialog(this, "La simulación ya está en marcha. Pulsa DETENER primero.");
            return;
        }

        // Sin "ControladorSimulacion" delante, para guardarlo en el campo de la clase
        controlador = new ControladorSimulacion(txtCliente, txtCocina, txtBarra);
        System.out.println("2. Controlador creado.");

        controlador.iniciarSimulacion(3, 2);
        System.out.println("3. Simulación arrancada.");


    }//GEN-LAST:event_btnIniciarSimulacionActionPerformed

    private void btnDetenerSimulacionActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_btnDetenerSimulacionActionPerformed
        // TODO add your handling code here:
        if (controlador != null) {
            controlador.detenerSimulacion();
            // Lo pongo a null para poder iniciar una simulación nueva después
            controlador = null;
            System.out.println("4. Simulación detenida.");
            JOptionPane.showMessageDialog(this, "Simulación detenida.");
        } else {
            JOptionPane.showMessageDialog(this, "La simulación no está en marcha.");
        }

    }//GEN-LAST:event_btnDetenerSimulacionActionPerformed

    private void btnEliminarPedidoActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_btnEliminarPedidoActionPerformed
        // TODO add your handling code here:
        // 1. Ver qué pedido está seleccionado en la lista
        int indiceSeleccionado = listaPedidos.getSelectedIndex();

        // Si no hay nada seleccionado, avisamos y salimos
        if (indiceSeleccionado == -1) {
            JOptionPane.showMessageDialog(this, "Por favor, selecciona un pedido de la lista.");
            return;
        }

        // Por seguridad: que el índice exista en la lista de IDs
        if (indiceSeleccionado >= listaIdsMongo.size()) {
            JOptionPane.showMessageDialog(this, "La lista no está actualizada. Pulsa RECARGAR.");
            return;
        }

        // 2. Sacar el ID real de Mongo y el texto del pedido
        String idMongo = listaIdsMongo.get(indiceSeleccionado);
        String textoPedido = modeloListaPedidos.getElementAt(indiceSeleccionado);

        // 3. Pedir confirmación
        int confirmacion = JOptionPane.showConfirmDialog(this,
                "¿Seguro que quieres borrar este pedido?\n\n" + textoPedido,
                "Confirmar borrado",
                JOptionPane.YES_NO_OPTION);

        // 4. Si dice que SÍ, borramos
        if (confirmacion == JOptionPane.YES_OPTION) {
            boolean exito = GestorPedidos.eliminarPedido(idMongo);

            if (exito) {
                JOptionPane.showMessageDialog(this, "Pedido eliminado correctamente.");
                // 5. Recargamos la lista para que desaparezca de la pantalla
                cargarPedidosEnLista();
            } else {
                JOptionPane.showMessageDialog(this, "Error al borrar el pedido en el servidor.");
            }
        }


    }//GEN-LAST:event_btnEliminarPedidoActionPerformed

    private void btnRecargarPedidosActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_btnRecargarPedidosActionPerformed
        // TODO add your handling code here:
// Pide los pedidos al servidor y los pone en la lista
        cargarPedidosEnLista();

    }//GEN-LAST:event_btnRecargarPedidosActionPerformed

    private void btnTop10ProductosActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_btnTop10ProductosActionPerformed
        // TODO add your handling code here:

        try {
            // Le decimos al programa que estamos viendo el Top 10
            informeActual = "top10";

            // Pedimos los datos a Node
            String json = Api.get("/estadisticas/productos-vendidos");
            JSONArray array = new JSONArray(json);

            // Preparamos el texto para la pantalla
            StringBuilder sb = new StringBuilder();
            sb.append("=== TOP 10 PRODUCTOS MÁS VENDIDOS ===\n\n");

            // Recorremos los resultados y los formateamos
            for (int i = 0; i < array.length(); i++) {
                JSONObject p = array.getJSONObject(i);
                String nombre = p.getString("_id");
                int cantidad = p.getInt("totalVendidos");

                sb.append((i + 1)).append(". ").append(nombre)
                        .append(" ---> ").append(cantidad).append(" vendidos\n");
            }

            // Mostramos el texto en la pantalla
            areaInformes.setText(sb.toString());

        } catch (Exception ex) {
            javax.swing.JOptionPane.showMessageDialog(this, "Error al cargar estadísticas: " + ex.getMessage());
        }
    }//GEN-LAST:event_btnTop10ProductosActionPerformed

    private void btnTicketMedioActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_btnTicketMedioActionPerformed
        // TODO add your handling code here:
        try {
            // Le decimos al programa que estamos viendo el Ticket Medio
            informeActual = "ticket_medio";

            // Pedimos los datos a Node
            String json = Api.get("/estadisticas/ticket-medio");
            JSONArray array = new JSONArray(json);

            // Preparamos el texto
            StringBuilder sb = new StringBuilder("=== TICKET MEDIO ===\n\n");

            if (array.length() > 0) {
                JSONObject t = array.getJSONObject(0);
                sb.append("Gasto medio por cliente: ").append(String.format("%.2f", t.getDouble("ticketMedio"))).append(" €\n");
                sb.append("Total de pedidos evaluados: ").append(t.getInt("totalPedidos")).append("\n");
            } else {
                sb.append("No hay datos suficientes.\n");
            }

            // Mostramos el texto en la pantalla
            areaInformes.setText(sb.toString());

        } catch (Exception ex) {
            javax.swing.JOptionPane.showMessageDialog(this, "Error: " + ex.getMessage());
        }
    }//GEN-LAST:event_btnTicketMedioActionPerformed

    private void btnVentasPorDiaActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_btnVentasPorDiaActionPerformed
        // TODO add your handling code here:
        try {
            // Le decimos al programa que estamos viendo las Ventas por Día
            informeActual = "ventas_por_dia";

            // Pedimos los datos a Node
            String json = Api.get("/estadisticas/ventas-por-dia");
            JSONArray array = new JSONArray(json);

            // Preparamos el texto
            StringBuilder sb = new StringBuilder("=== VENTAS TOTALES POR DÍA ===\n\n");

            for (int i = 0; i < array.length(); i++) {
                JSONObject d = array.getJSONObject(i);
                sb.append(d.getString("_id")).append(": ")
                        .append(String.format("%.2f", d.getDouble("totalDinero"))).append(" € ")
                        .append("(").append(d.getInt("cantidadPedidos")).append(" pedidos)\n");
            }

            // Mostramos el texto en la pantalla
            areaInformes.setText(sb.toString());

        } catch (Exception ex) {
            javax.swing.JOptionPane.showMessageDialog(this, "Error: " + ex.getMessage());
        }

    }//GEN-LAST:event_btnVentasPorDiaActionPerformed

    private void btnExportarXMLActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_btnExportarXMLActionPerformed
        // TODO add your handling code here:
        try {
            // 1. Comprobamos qué informe se ha generado
            if (informeActual.isEmpty()) {
                JOptionPane.showMessageDialog(this, "Primero genera un informe (Top 10, Ticket Medio o Ventas por Día).");
                return;
            }

            // 2. Elegimos la ruta según el informe actual
            String rutaApi = "";
            if (informeActual.equals("top10")) {
                rutaApi = "/estadisticas/productos-vendidos";
            } else if (informeActual.equals("ticket_medio")) {
                rutaApi = "/estadisticas/ticket-medio";
            } else if (informeActual.equals("ventas_por_dia")) {
                rutaApi = "/estadisticas/ventas-por-dia";
            }

            String json = Api.get(rutaApi);

            // 3. Creamos el documento XML con DOM
            javax.xml.parsers.DocumentBuilder builder =
                    javax.xml.parsers.DocumentBuilderFactory.newInstance().newDocumentBuilder();
            org.w3c.dom.Document doc = builder.newDocument();

            org.w3c.dom.Element raiz = doc.createElement("informe");
            raiz.setAttribute("tipo", informeActual);
            doc.appendChild(raiz);

            // 4. Pasamos los datos del JSON al XML
            JSONArray array;
            if (json.startsWith("[")) {
                array = new JSONArray(json);
            } else {
                array = new JSONArray();
                array.put(new JSONObject(json));
            }

            for (int i = 0; i < array.length(); i++) {
                JSONObject obj = array.getJSONObject(i);
                org.w3c.dom.Element dato = doc.createElement("dato");
                for (String clave : obj.keySet()) {
                    // "_id" lo guardamos como "id"
                    String nombreEtiqueta = clave.equals("_id") ? "id" : clave;
                    org.w3c.dom.Element campo = doc.createElement(nombreEtiqueta);
                    campo.setTextContent(String.valueOf(obj.get(clave)));
                    dato.appendChild(campo);
                }
                raiz.appendChild(dato);
            }

            // 5. Elegimos dónde guardar el archivo
            JFileChooser fileChooser = new JFileChooser();
            fileChooser.setDialogTitle("Guardar Informe XML");
            fileChooser.setSelectedFile(new File(informeActual + ".xml"));

            if (fileChooser.showSaveDialog(this) == JFileChooser.APPROVE_OPTION) {
                // 6. Escribimos el XML en el archivo con Transformer
                javax.xml.transform.Transformer t =
                        javax.xml.transform.TransformerFactory.newInstance().newTransformer();
                t.setOutputProperty(javax.xml.transform.OutputKeys.INDENT, "yes");
                t.setOutputProperty(javax.xml.transform.OutputKeys.ENCODING, "UTF-8");
                t.transform(new javax.xml.transform.dom.DOMSource(doc),
                        new javax.xml.transform.stream.StreamResult(fileChooser.getSelectedFile()));

                JOptionPane.showMessageDialog(this, "¡Informe XML exportado con éxito!");
            }

        } catch (Exception ex) {
            JOptionPane.showMessageDialog(this, "Error al exportar XML: " + ex.getMessage());
        }
    }//GEN-LAST:event_btnExportarXMLActionPerformed

    private void btnExportarJsonActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_btnExportarJsonActionPerformed
        // TODO add your handling code here:
        try {
            // 1. Comprobamos qué informe se ha generado
            if (informeActual.isEmpty()) {
                javax.swing.JOptionPane.showMessageDialog(this, "Primero genera un informe (Top 10, Ticket Medio o Ventas por Día).");
                return;
            }

            // 2. Pedimos los datos a Node según el informe actual
            String rutaApi = "";
            if (informeActual.equals("top10")) {
                rutaApi = "/estadisticas/productos-vendidos";
            } else if (informeActual.equals("ticket_medio")) {
                rutaApi = "/estadisticas/ticket-medio";
            } else if (informeActual.equals("ventas_por_dia")) {
                rutaApi = "/estadisticas/ventas-por-dia";
            }

            String json = Api.get(rutaApi);

            // 3. Abrimos la ventana para guardar el archivo
            javax.swing.JFileChooser fileChooser = new javax.swing.JFileChooser();
            fileChooser.setDialogTitle("Guardar Informe JSON");
            fileChooser.setSelectedFile(new java.io.File(informeActual + ".json"));

            int seleccion = fileChooser.showSaveDialog(this);
            if (seleccion == javax.swing.JFileChooser.APPROVE_OPTION) {
                java.io.File archivo = fileChooser.getSelectedFile();
                try (java.io.FileWriter fw = new java.io.FileWriter(archivo)) {
                    // 4. Formateamos el JSON con sangría para que sea legible
                    if (json.startsWith("[")) {
                        fw.write(new JSONArray(json).toString(4));
                    } else {
                        fw.write(new JSONObject(json).toString(4));
                    }
                }
                javax.swing.JOptionPane.showMessageDialog(this, "¡Informe JSON exportado con éxito!");
            }
        } catch (Exception ex) {
            javax.swing.JOptionPane.showMessageDialog(this, "Error al exportar JSON: " + ex.getMessage());
        }


    }//GEN-LAST:event_btnExportarJsonActionPerformed

    /**
     * @param args the command line arguments
     */

    // Variables declaration - do not modify//GEN-BEGIN:variables
    private javax.swing.JButton Informes;
    private javax.swing.JButton Pedidos;
    private javax.swing.JButton Productos;
    private javax.swing.JButton Simulacion;
    private javax.swing.JTextArea areaInformes;
    private javax.swing.JButton btnActualizarProducto;
    private javax.swing.JButton btnBorrarProducto;
    private javax.swing.JButton btnDetenerSimulacion;
    private javax.swing.JButton btnEliminarPedido;
    private javax.swing.JButton btnExportarJson;
    private javax.swing.JButton btnExportarXML;
    private javax.swing.JButton btnIniciarSimulacion;
    private javax.swing.JButton btnMostrarProductos;
    private javax.swing.JButton btnNuevoProducto;
    private javax.swing.JButton btnRecargarPedidos;
    private javax.swing.JButton btnTicketMedio;
    private javax.swing.JButton btnTop10Productos;
    private javax.swing.JButton btnVentasPorDia;
    private javax.swing.JLabel jLabel1;
    private javax.swing.JLabel jLabel10;
    private javax.swing.JLabel jLabel2;
    private javax.swing.JLabel jLabel3;
    private javax.swing.JLabel jLabel4;
    private javax.swing.JLabel jLabel5;
    private javax.swing.JLabel jLabel6;
    private javax.swing.JLabel jLabel7;
    private javax.swing.JLabel jLabel8;
    private javax.swing.JLabel jLabel9;
    private javax.swing.JPanel jPanel1;
    private javax.swing.JScrollPane jScrollPane1;
    private javax.swing.JScrollPane jScrollPane3;
    private javax.swing.JScrollPane jScrollPane4;
    private javax.swing.JScrollPane jScrollPane5;
    private javax.swing.JScrollPane jScrollPane6;
    private javax.swing.JScrollPane jScrollPane7;
    private javax.swing.JTextField lblCategoriaProducto;
    private javax.swing.JTextField lblNombreProducto;
    private javax.swing.JTextField lblPrecioProducto;
    private javax.swing.JList<String> listaPedidos;
    private javax.swing.JList<Producto> listaVisualProductos;
    private javax.swing.JPanel panelBotones;
    private javax.swing.JPanel panelContenedor;
    private javax.swing.JPanel panelInformes;
    private javax.swing.JPanel panelPedidos;
    private javax.swing.JPanel panelProductos;
    private javax.swing.JPanel panelSimulacion;
    private javax.swing.JTextArea txtBarra;
    public static javax.swing.JTextArea txtCliente;
    public static javax.swing.JTextArea txtCocina;
    // End of variables declaration//GEN-END:variables

}
