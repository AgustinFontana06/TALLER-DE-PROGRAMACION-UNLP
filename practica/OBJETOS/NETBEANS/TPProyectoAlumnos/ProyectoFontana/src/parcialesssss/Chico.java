/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcialesssss;

/**
 *
 * @author Agus
 */
public class Chico {
    private String nombreChico;
    private int telefono;
    private boolean sabeNadar;

    public Chico(String unNombre, int unTelefono, boolean sabeNadar){
        this.nombreChico = unNombre;
        this.telefono = unTelefono;
        this.sabeNadar = sabeNadar;
    }
    
    public boolean isSabeNadar() {
        return sabeNadar;
    }

    public String getNombreChico() {
        return nombreChico;
    }

    public int getTelefono() {
        return telefono;
    }
    
    
}
