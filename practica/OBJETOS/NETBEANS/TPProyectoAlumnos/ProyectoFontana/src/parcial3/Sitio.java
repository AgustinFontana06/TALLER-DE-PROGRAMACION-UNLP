/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial3;

/**
 *
 * @author Agus
 */
public abstract class Sitio {
    private String nombreSitio;
    private String direccion;
    private int cantUsuarios;
    
    public Sitio(String unNombreSitio, String unaDireccion){    
        this.nombreSitio = unNombreSitio;
        this.direccion = unaDireccion;
        this.cantUsuarios = 0;
    }
    
    public abstract double cotizarSitio();

    public int getCantUsuarios() {
        return cantUsuarios;
    }
    
    public String representacion(){
        String aux;
        
        aux = "Nombre del sitio: " + this.nombreSitio + "\n" +
              "Direccion de la pagina: " + this.direccion + "\n" +
              "Cantidad de usuarios: " + this.cantUsuarios + "\n" +
              "Cotizacion comercial del Sitio:";
        
        return aux;
    }
}
