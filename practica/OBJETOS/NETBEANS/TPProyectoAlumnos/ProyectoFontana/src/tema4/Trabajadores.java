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
public class Trabajadores extends Persona {
    String tarea;
    
    public Trabajadores(String unaTarea, String unNombre, int unDni, int unaEdad){
        super(unNombre, unDni, unaEdad);
        setTarea(unaTarea);
    }

    public String getTarea() {
        return tarea;
    }

    public void setTarea(String tarea) {
        this.tarea = tarea;
    }
    
    public String toString(){
        String aux;
        
        aux = "Mi nombre es " + getNombre() + " mi dni es: " + getDNI() + ", tengo " + getEdad() + " años y mi trabajo es: " + tarea;
        
        return aux;
    }
}
