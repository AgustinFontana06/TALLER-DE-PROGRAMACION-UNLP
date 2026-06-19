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
public class Sandwich {
    private String nombreSandwich;
    private Pan pan;
    private Ingredientes[] ingredientes;
    private int dimL;
    private int dimF;
    
    public Sandwich(String unNombre, Pan unPan, int cantidad){
        this.nombreSandwich = unNombre;
        this.pan = unPan;
        this.ingredientes = new Ingredientes[cantidad];
        this.dimL = 0;
        this.dimF = cantidad;
    }
    
    public void agregarIngrediente(Ingredientes unIngrediente){
        if(dimL < dimF){
            ingredientes[dimL] = unIngrediente;
            dimL++;
        }
    }
    
    public double calcularIngredientes(){
        double total = 0;
        for(int i = 0; i < dimL; i++){
            total+= ingredientes[i].calcularCosto(ingredientes[i]);
        }
        return total;
    }
    
    public String toString(){
        String mensaje;
        
        mensaje = "nombre del sandwich: " + this.nombreSandwich + "\n"
                + "representacion del pan" + this.pan.representacion() + "\n"
                + "cantidad de ingredientes" + this.dimL + "\n"
                + "costo final del sandwich" + (this.pan.calcularCosto(pan) + calcularIngredientes() * this.dimL);
        
        return mensaje;
    }
    
}
