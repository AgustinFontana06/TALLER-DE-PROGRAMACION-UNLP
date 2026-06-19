/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial5;

/**
 *
 * @author Agus
 */
public class Director extends Persona{
    private double montoDestinado;
    
    public Director(String unNombrePersona, int unDni, int unAño, double unSueldo, double unMonto){
        super(unNombrePersona, unDni, unAño, unSueldo);
        this.montoDestinado = unMonto;
    }
    
    public double retornarSueldo(){
        double total = super.retornarSueldo();
        
        total += this.montoDestinado;
        
        return total;
    }
}
