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
public abstract class Coro {
    private String nombre;
    private Director director;
    private Coristas coristas;

    public Coro(String unNombre, Director unDirector){
        this.nombre = unNombre;
        this.director = unDirector;
    }
    
    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public Director getDirector() {
        return director;
    }

    public void setDirector(Director director) {
        this.director = director;
    }
    
    public abstract void agregarCorista(Coristas unCorista);
    
    public abstract boolean esLleno();
    
    public abstract boolean bienOrdenado();
    
    public abstract String toString();
    
    public abstract String getDatosCoristas();
}
