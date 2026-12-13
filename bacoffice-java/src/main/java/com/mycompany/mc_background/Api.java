package com.mycompany.mc_background;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URI;
import java.net.URL;
import java.nio.charset.StandardCharsets;

public class Api {

    public static final String BASE_URL = "http://dam2.colexio-karbo.com:6040/api";


    public static String get(String ruta) throws IOException {
        HttpURLConnection conexion = null;
        try {
            URL url = URI.create(BASE_URL + ruta).toURL();
            conexion = (HttpURLConnection) url.openConnection();
            conexion.setRequestMethod("GET");
            conexion.setConnectTimeout(5000);
            conexion.setReadTimeout(5000);
            conexion.setRequestProperty("Accept", "application/json");
            conexion.setRequestProperty("Connection", "close");

            int codigo = conexion.getResponseCode();
            if (codigo < 200 || codigo >= 300) {
                throw new IOException("HTTP " + codigo + " en GET " + ruta);
            }

            StringBuilder sb = new StringBuilder();
            try (BufferedReader br = new BufferedReader(
                    new InputStreamReader(conexion.getInputStream(), StandardCharsets.UTF_8))) {
                String linea;
                while ((linea = br.readLine()) != null) {
                    sb.append(linea);
                }
            }
            return sb.toString();
        } finally {
            if (conexion != null) {
                conexion.disconnect();
            }
        }
    }


    public static boolean postJson(String ruta, String json) throws IOException {
        HttpURLConnection conexion = null;
        try {
            URL url = URI.create(BASE_URL + ruta).toURL();
            conexion = (HttpURLConnection) url.openConnection();
            conexion.setRequestMethod("POST");
            conexion.setConnectTimeout(5000);
            conexion.setReadTimeout(5000);
            conexion.setRequestProperty("Content-Type", "application/json; charset=UTF-8");
            conexion.setRequestProperty("Accept", "application/json");
            conexion.setRequestProperty("Connection", "close");
            conexion.setDoOutput(true);

            try (OutputStream os = conexion.getOutputStream()) {
                os.write(json.getBytes(StandardCharsets.UTF_8));
            }

            int codigo = conexion.getResponseCode();
            return codigo == HttpURLConnection.HTTP_CREATED || codigo == HttpURLConnection.HTTP_OK;
        } finally {
            if (conexion != null) {
                conexion.disconnect();
            }
        }
    }
    
    // ==========================================
    // MÉTODO POST CON RESPUESTA (Para crear y recibir el ID)
    // ==========================================
    public static String postJsonConRespuesta(String ruta, String json) throws IOException {
        HttpURLConnection conexion = null;
        try {
            URL url = URI.create(BASE_URL + ruta).toURL();
            conexion = (HttpURLConnection) url.openConnection();
            conexion.setRequestMethod("POST");
            conexion.setConnectTimeout(5000);
            conexion.setReadTimeout(5000);
            conexion.setRequestProperty("Content-Type", "application/json; charset=UTF-8");
            conexion.setRequestProperty("Accept", "application/json");
            conexion.setRequestProperty("Connection", "close");
            conexion.setDoOutput(true);

            try (OutputStream os = conexion.getOutputStream()) {
                os.write(json.getBytes(StandardCharsets.UTF_8));
            }

            int codigo = conexion.getResponseCode();
            if (codigo == HttpURLConnection.HTTP_CREATED || codigo == HttpURLConnection.HTTP_OK) {
                try (BufferedReader br = new BufferedReader(
                        new InputStreamReader(conexion.getInputStream(), StandardCharsets.UTF_8))) {
                    StringBuilder respuesta = new StringBuilder();
                    String linea;
                    while ((linea = br.readLine()) != null) {
                        respuesta.append(linea);
                    }
                    return respuesta.toString(); 
                }
            }
            return null;
        } finally {
            if (conexion != null) {
                conexion.disconnect();
            }
        }
    }
    
    // ==========================================
    // MÉTODO DELETE (Para borrar)
    // ==========================================
    public static boolean delete(String ruta) {
        try {
            String rutaLimpia = ruta.startsWith("/") ? ruta : "/" + ruta;
            URL url = new URL(BASE_URL + rutaLimpia);

            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("DELETE");
            conn.setConnectTimeout(5000);
            conn.setReadTimeout(5000);

            int codigo = conn.getResponseCode();
            conn.disconnect();

            return codigo >= 200 && codigo < 300;
        } catch (Exception ex) {
            ex.printStackTrace();
            return false;
        }
    }

    // ==========================================
    // MÉTODO PUT (Para actualizar productos)
    // ==========================================
    public static boolean putJson(String ruta, String json) {
    try {
        String rutaLimpia = ruta.startsWith("/") ? ruta : "/" + ruta;
        java.net.URL url = new java.net.URL(BASE_URL + rutaLimpia);

        java.net.HttpURLConnection conn = (java.net.HttpURLConnection) url.openConnection();
        
        conn.setRequestMethod("POST");
        conn.setRequestProperty("X-HTTP-Method-Override", "PUT");
        conn.setRequestProperty("Content-Type", "application/json; charset=UTF-8");
        conn.setConnectTimeout(5000);
        conn.setReadTimeout(5000);
        conn.setDoOutput(true);

        byte[] cuerpo = json.getBytes(java.nio.charset.StandardCharsets.UTF_8);
        try (java.io.OutputStream os = conn.getOutputStream()) {
            os.write(cuerpo);
        }

        int codigo = conn.getResponseCode();
        
        // ESTO ES LO NUEVO: Si falla, leemos la respuesta de Node para ver el error
        if (codigo < 200 || codigo >= 300) {
            try (java.io.BufferedReader br = new java.io.BufferedReader(
                    new java.io.InputStreamReader(conn.getErrorStream(), java.nio.charset.StandardCharsets.UTF_8))) {
                String linea;
                while ((linea = br.readLine()) != null) {
                    System.out.println("ERROR DEL SERVIDOR: " + linea);
                }
            }
        }
        
        conn.disconnect();
        return codigo >= 200 && codigo < 300;
    } catch (Exception ex) {
        ex.printStackTrace();
        return false;
    }
}
  
    // ==========================================
    // MÉTODO PATCH (Para actualizar estados de pedidos)
    // ==========================================
    public static void patchJson(String ruta, String json) throws IOException {
        HttpURLConnection conexion = null;
        try {
            URL url = URI.create(BASE_URL + ruta).toURL();
            conexion = (HttpURLConnection) url.openConnection();
            
            // TRUCO: Usamos POST y la cabecera Override para que funcione el PATCH en Java
            conexion.setRequestMethod("POST");
            conexion.setRequestProperty("X-HTTP-Method-Override", "PATCH");
            
            conexion.setConnectTimeout(5000);
            conexion.setReadTimeout(5000);
            conexion.setRequestProperty("Content-Type", "application/json; charset=UTF-8");
            conexion.setRequestProperty("Accept", "application/json");
            conexion.setRequestProperty("Connection", "close");
            conexion.setDoOutput(true);

            try (OutputStream os = conexion.getOutputStream()) {
                os.write(json.getBytes(StandardCharsets.UTF_8));
            }

            int codigo = conexion.getResponseCode();
            if (codigo < 200 || codigo >= 300) {
                System.err.println("Error en PATCH " + ruta + ": HTTP " + codigo);
            }
            
        } finally {
            if (conexion != null) {
                conexion.disconnect();
            }
        }
    }
}