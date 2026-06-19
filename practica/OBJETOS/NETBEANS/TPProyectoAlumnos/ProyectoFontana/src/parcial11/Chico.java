/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial11;

/**
 *
 * @author Agus
 */
public class Chico {
    private String nombre;
    private int telefono;
    private boolean sabeNadar;
    
    public Chico(String unNombre, int unTelefono, boolean nadar){
        this.nombre = unNombre;
        this.telefono = unTelefono;
        this.sabeNadar = nadar;
    }

    public String getNombre() {
        return nombre;
    }

    public int getTelefono() {
        return telefono;
    }

    public boolean isSabeNadar() {
        return sabeNadar;
    }
}
