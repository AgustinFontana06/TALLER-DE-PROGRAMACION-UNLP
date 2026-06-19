/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package boss_final;

/**
 *
 * @author Agus
 */
public class Coristas {
    private String nombreCorista;
    private int dni;
    private int edad;
    private int tono;

    public Coristas(String unNombre, int unDni, int unaEdad, int unTono){
        this.nombreCorista = unNombre;
        this.dni = unDni;
        this.edad = unaEdad;
        this.tono = unTono;
    }
    
    public String getNombreCorista() {
        return nombreCorista;
    }

    public int getDni() {
        return dni;
    }

    public int getEdad() {
        return edad;
    }
    
    
    public int getTono() {
        return tono;
    }
     
}
