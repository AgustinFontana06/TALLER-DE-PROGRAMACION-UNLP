/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial12;

/**
 *
 * @author Agus
 */
public abstract class Aplicacion {
    private String nombreApp;
    private String direccionWeb;
    private int cantUsuarios;
    
    public Aplicacion(String unaApp, String unaDireccion){
        this.nombreApp = unaApp;
        this.direccionWeb = unaDireccion;
        this.cantUsuarios = 0;
    }
    
    public abstract double calcularCotizacionComercial();

    public double imprimirCotizacionComercial(double cotizacionComercial){
        cotizacionComercial = calcularCotizacionComercial();
        
        return cotizacionComercial;
    }
    
    public String toString(){
        String aux;
        double cotizacionComercial = 0;
        
        aux = "Nombre: " + getNombreApp() + "\n" +
              "Direccion Web: " + getDireccionWeb() + "\n" +
              "Cantidad de usuarios: " + getCantUsuarios() + "\n" + 
              "Cotizacion comercial " + imprimirCotizacionComercial(cotizacionComercial);
        
        return aux;
    }

    public String getNombreApp() {
        return nombreApp;
    }

    public String getDireccionWeb() {
        return direccionWeb;
    }
    
    public int getCantUsuarios() {
        return cantUsuarios;
    }
    
}
