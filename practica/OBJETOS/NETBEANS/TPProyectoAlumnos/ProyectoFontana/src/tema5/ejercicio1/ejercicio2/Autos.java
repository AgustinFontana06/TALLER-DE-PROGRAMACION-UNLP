/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema5.ejercicio1.ejercicio2;

/**
 *
 * @author Agus
 */
public class Autos {
    private String nombreDueño;
    private int patente;

    public Autos(String unNombre, int unaPatente){
        this.nombreDueño = unNombre;
        this.patente = unaPatente;
    }
    
    public int getPatente() {
        return patente;
    }
    
    
}
