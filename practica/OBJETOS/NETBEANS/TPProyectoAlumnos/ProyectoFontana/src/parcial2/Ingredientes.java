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
public class Ingredientes extends Productos{

    private String grupo;
    
    public Ingredientes( String unNombre, double unCosto, String unGrupo){
        super(unNombre, unCosto);
        this.grupo = unGrupo;
    }
    
    
    public double calcularCosto(Ingredientes unIngrediente){
        if(this.grupo == "B"){
            return super.calcularCosto() + (super.calcularCosto() * 0.10);
        } else {
            return super.calcularCosto();
        }
    }
    
    public String representacion(){
        String aux = "";
        
        aux = super.representacion();
        
        aux += "grupo: " + this.grupo;
        aux += "\n";
        return aux;
    }
}
