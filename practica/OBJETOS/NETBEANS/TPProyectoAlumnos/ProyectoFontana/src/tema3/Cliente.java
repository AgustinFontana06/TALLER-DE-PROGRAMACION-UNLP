/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema3;

/**
 *
 * @author Agus
 */
public class Cliente {
    private String nombre;
    private int dni;
    private int edad;

    public Cliente(String unNombre, int unDni, int unEdad){
        nombre = unNombre;
        dni = unDni;
        edad = unEdad;
    }
    
    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public int getDni() {
        return dni;
    }

    public void setDni(int dni) {
        this.dni = dni;
    }

    public int getEdad() {
        return edad;
    }

    public void setEdad(int edad) {
        this.edad = edad;
    }
    
    public String toString(){
        String aux;
        
        aux = "el cliente llamado : "+ nombre + "tiene dni: " + dni + " y tiene " + edad + "de edad";
        
        return aux;
    }
}
