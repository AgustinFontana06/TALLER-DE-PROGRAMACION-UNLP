/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial2;

/**
 *
 * @author Agus
 */
public abstract class Productos {
    private String nombre;
    private double costo;
    
    public Productos(String unNombre, double unCosto){
        this.nombre = unNombre;
        this.costo = unCosto;
    }
    
    public double calcularCosto(){
        return this.costo;
    }

    public double getCosto() {
        return costo;
    }
    
    public String representacion(){
        String aux;
        
        aux = "Nombre: " + this.nombre + "costo: " + this.costo;
        
        return aux;
    }
}
