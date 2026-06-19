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
public class Habitacion {
    private double costoPorNoche;
    private boolean ocupada;
    private Cliente c1;
    
    public Habitacion(double unCosto){
        costoPorNoche = unCosto;
        ocupada = false;
        c1 = null;
    }

    public double getCostoPorNoche() {
        return costoPorNoche;
    }

    public void setCostoPorNoche(double costoPorNoche) {
        this.costoPorNoche = costoPorNoche;
    }

    public boolean isOcupada() {
        return ocupada;
    }

    public void setOcupada(boolean ocupada) {
        this.ocupada = ocupada;
    }

    public Cliente getC1() {
        return c1;
    }

    public void setC1(Cliente c1) {
        this.c1 = c1;
    }
    
    public boolean estaLibre(){
        return !(ocupada);
    }
    
    
    public void ocuparCon(Cliente c){
        c1 = c;
        ocupada = true;
    }
    
    
    public String toString(){
        String aux;
        
        aux = "la habitacion de " + c1 +"tiene un costo por noche de: " + costoPorNoche + "y actualmentesu ocupacion es: " + ocupada;
        
        return aux;
    }
}
