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
public class Encargado extends Persona{
    private int cantidadEmpleados;
    
    public Encargado(String unNombrePersona, int unDni, int unAño, double unSueldo, int unaCantidad){
        super(unNombrePersona, unDni, unAño, unSueldo);
        this.cantidadEmpleados = unaCantidad;
    }
    
    public double retornarSueldo(){
        double total = super.retornarSueldo();
        
        total += 1000* this.cantidadEmpleados;
        
        return total;
    }
}
