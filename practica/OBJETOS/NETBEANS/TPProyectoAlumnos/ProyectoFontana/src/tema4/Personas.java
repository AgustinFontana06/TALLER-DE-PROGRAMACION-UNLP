/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema4;

/**
 *
 * @author Agus
 */
public class Personas extends Persona{
    
    public Personas(String unNombre, int unDni, int unEdad){
        super(unNombre, unDni, unEdad);
    }
    
    public String toString(){
        String aux;
        
        aux = "Mi nombre es " + getNombre() + " mi dni es: " + getDNI() + " y tengo " + getEdad() + " años";
        
        return aux;
    }
            
}
