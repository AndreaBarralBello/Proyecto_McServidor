package com.mycompany.mc_background;

import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.swing.ImageIcon;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

public class Producto {

    private static final Logger LOGGER = Logger.getLogger(Producto.class.getName());

    private int id;
    private String nombre;
    private double precio;
    private int idCategoria;
    private String imagenUrl;
    
    //para mostrar la imagen
    private transient ImageIcon icono;

    public ImageIcon getIcono() {
        return icono;
    }

    public void setIcono(ImageIcon icono) {
        this.icono = icono;
    }

    public Producto() {
    }

    public Producto(int id, String nombre, double precio, int idCategoria, String imagenUrl) {
        this.id = id;
        this.nombre = nombre;
        this.precio = precio;
        this.idCategoria = idCategoria;
        this.imagenUrl = imagenUrl;
    }

    public Producto(String nombre, double precio, int idCategoria, String imagenUrl) {
        this.nombre = nombre;
        this.precio = precio;
        this.idCategoria = idCategoria;
        this.imagenUrl = imagenUrl;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public double getPrecio() {
        return precio;
    }

    public void setPrecio(double precio) {
        this.precio = precio;
    }

    public int getIdCategoria() {
        return idCategoria;
    }

    public void setIdCategoria(int idCategoria) {
        this.idCategoria = idCategoria;
    }

    // GETTER Y SETTER PARA LA IMAGEN
    public String getImagenUrl() {
        return imagenUrl;
    }

    public void setImagenUrl(String imagenUrl) {
        this.imagenUrl = imagenUrl;
    }

    // --- CARGAR PRODUCTOS DESDE LA API ---
    public static List<Producto> cargarProductos() {
        List<Producto> lista = new ArrayList<>();

        try {
            String respuesta = Api.get("/productos");
            if (respuesta == null || respuesta.trim().isEmpty()) {
                return lista;
            }

            JSONArray array = new JSONArray(respuesta);
            for (int i = 0; i < array.length(); i++) {
                JSONObject obj = array.getJSONObject(i);

                Producto p = new Producto();
                p.setId(obj.optInt("id", 0));
                p.setNombre(obj.optString("nombre", ""));
                p.setPrecio(obj.optDouble("precio", 0.0));
                p.setIdCategoria(obj.optInt("id_categoria", 0));
                
                // Leemos la URL de la imagen que nos manda el servidor
                p.setImagenUrl(obj.optString("imagen", "")); 

                lista.add(p);
            }
        } catch (IOException | JSONException ex) {
            LOGGER.log(Level.SEVERE, "Error al cargar productos desde la API", ex);
        }

        return lista;
    }

    // --- INSERTAR PRODUCTO ENVIANDO LA IMAGEN ---
    public static boolean insertarNuevoProducto(String nombre, double precio, int idCategoria, String imagenUrl) {
        try {
            JSONObject cuerpoJson = new JSONObject();
            cuerpoJson.put("nombre", nombre);
            cuerpoJson.put("precio", precio);
            cuerpoJson.put("id_categoria", idCategoria);
            cuerpoJson.put("imagen", imagenUrl); // <--- Enviamos la imagen a la API

            return Api.postJson("/productos", cuerpoJson.toString());

        } catch (IOException | JSONException ex) {
            Logger.getLogger(Producto.class.getName()).log(
                    Level.SEVERE, "Error al insertar producto en la API", ex);
            return false;
        }
    }

    public static boolean eliminarProductoNombre(String nombre) {
        String nombreCodificado = URLEncoder.encode(nombre.trim(), StandardCharsets.UTF_8)
                .replace("+", "%20");
        return Api.delete("/productos/nombre/" + nombreCodificado);
    }
    
    /**
     * Actualiza el precio de un producto
     */
    public static boolean actualizarPrecioProducto(String nombre, String precio) {
        String nombreCodificado = URLEncoder.encode(nombre.trim(), StandardCharsets.UTF_8)
                .replace("+", "%20");
        String json = "{\"precio\":" + precio + "}";

        return Api.putJson("/productos/nombre/" + nombreCodificado, json);
    }

    @Override
    public String toString() {
        return "Producto{"
                + "id=" + id
                + ", nombre='" + nombre + '\''
                + ", precio=" + precio
                + ", idCategoria=" + idCategoria
                + ", imagenUrl='" + imagenUrl + '\''
                + '}';
    }
}