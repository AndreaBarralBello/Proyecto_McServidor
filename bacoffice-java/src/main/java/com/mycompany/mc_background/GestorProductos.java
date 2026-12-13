package com.mycompany.mc_background;

import org.json.JSONArray;

public class GestorProductos {

    /**
     * Llama a la API para obtener la lista de productos de MySQL.
     * @return JSONArray con los productos.
     */
    public static JSONArray obtenerListaProductos() throws Exception {
      
        String respuesta = Api.get("/productos"); 
        return new JSONArray(respuesta);
    }
    public static boolean eliminarProductoNombre(String nombre) {
    try {
        // Codificamos el nombre para que los espacios o acentos no rompan la URL
        String nombreCodificado = java.net.URLEncoder.encode(nombre, "UTF-8");
        return Api.delete("/productos/nombre/" + nombreCodificado); 
    } catch (Exception e) {
        e.printStackTrace();
        return false;
    }
}
    
   public static int crearProducto(String nombre, double precio, int idCategoria) {
    try {
        org.json.JSONObject json = new org.json.JSONObject();
        json.put("nombre", nombre);
        json.put("precio", precio);
        json.put("id_categoria", idCategoria);

        // Usamos el método postJsonConRespuesta para obtener el ID de la base de datos
        String respuesta = Api.postJsonConRespuesta("/productos", json.toString());
        
        if (respuesta != null) {
            org.json.JSONObject resJson = new org.json.JSONObject(respuesta);
            return resJson.optInt("id", -1); // Devuelve el ID nuevo de MySQL
        }
        return -1;
    } catch (Exception e) {
        e.printStackTrace();
        return -1;
    }
}

public static boolean subirImagen(int idProducto, String base64) {
    try {
        org.json.JSONObject json = new org.json.JSONObject();
        json.put("imagenBase64", base64); 
        
        // Usamos el postJson normal, porque solo nos interesa si devuelve true o false
        return Api.postJson("/productos/" + idProducto + "/imagen", json.toString());
    } catch (Exception e) {
        e.printStackTrace();
        return false;
    }
}
}