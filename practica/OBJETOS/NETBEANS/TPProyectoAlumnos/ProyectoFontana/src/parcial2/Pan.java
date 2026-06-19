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
public class Pan extends Productos{

    private String calidad;
    
    public Pan(String unNombre, double unCosto, String unCalidad){
        super(unNombre, unCosto);
        this.calidad = unCalidad;
    }
    
    public double calcularCosto(Pan unPan){
        if(this.calidad == "premium"){
            return super.calcularCosto() + (super.calcularCosto() * 0.20);
        } else {
            return super.calcularCosto() + (super.calcularCosto() * 0.10);
        }
    }
    
    public String representacion(){
        String aux = "";
        
        aux = super.representacion();
        
        aux += "grupo: " + this.calidad;
        aux += "\n";
        return aux;
    }
}
