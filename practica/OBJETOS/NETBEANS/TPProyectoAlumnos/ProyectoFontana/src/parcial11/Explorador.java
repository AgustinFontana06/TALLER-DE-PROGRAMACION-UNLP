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
public class Explorador extends Grupo{
    private double costoAlquiler;
    
    public Explorador(String unInstructor, double unSueldo, double unCosto, int unaCantidad, double unAlquiler){
        super(unInstructor, unSueldo, unCosto, unaCantidad);
        this.costoAlquiler = unAlquiler;
    }
    
    public double obtenerGanancia(){
        double monto = super.obtenerGanancia();
        
        monto = monto - getCostoAlquiler();
        
        return monto;
    }
    
    public double getCostoAlquiler(){
        return costoAlquiler;
    }
}
