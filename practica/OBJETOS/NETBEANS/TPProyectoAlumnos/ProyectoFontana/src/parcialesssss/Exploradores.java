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
public class Exploradores extends Grupo {
    private double costoAlquiler;
    
    public Exploradores(String unNombre, double unSueldo, double unCosto, int cantChicos, double unAlquiler){
        super(unNombre, unSueldo, unCosto, cantChicos);
        this.costoAlquiler = unAlquiler;
    }
    
    public double obtenerGanancia(){
        double costo = super.obtenerGanancia() - getCostoAlquiler();
        return costo;
    }
    
    public double getCostoAlquiler(){
        return this.costoAlquiler;
    }

}
