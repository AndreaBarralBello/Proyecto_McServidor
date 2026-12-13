
package com.mycompany.mc_background;


import org.json.JSONArray;

public class GestorPedidos {
    
    // Este método llama a tu API y devuelve el JSON con todos los pedidos
    public static JSONArray obtenerListaPedidos() throws Exception {
        // Usamos tu clase Api que ya tenías creada
        String respuesta = Api.get("/pedidos");
        return new JSONArray(respuesta);
    }
    
    // Método para borrar un pedido de la base de datos
    public static boolean eliminarPedido(String idMongo) {
        return Api.delete("/pedidos/" + idMongo);
    }
}
