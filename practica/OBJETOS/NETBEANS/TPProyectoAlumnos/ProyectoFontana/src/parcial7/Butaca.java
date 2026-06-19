/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial7;

/**
 *
 * @author Agus
 */
public class Butaca{
    private String descriptor;
    private double precio;
    private boolean estado;
    
    public Butaca(int i, int j){
        this.descriptor = "Butaca: " + i + j;
        this.precio = 800+100*i;
        this.estado = false;
    }
    
    public void setEstado(boolean estado) {
        this.estado = estado;
    }
    
    public double getPrecio(){
        return precio;
    }

    public String getDescriptor() {
        return descriptor;
    }

    public boolean isEstado() {
        return estado;
    }
}
