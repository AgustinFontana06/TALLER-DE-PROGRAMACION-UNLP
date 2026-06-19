/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema5.ejercicio1;

/**
 *
 * @author Agus
 */
public class Investigador {
    private String nombre;
    private int categoria;
    private String especialidad;
    private Subsidio[] subsidios = new Subsidio[5];
    private int cant = 0;
    
    public Investigador(String unNombre, int unCategoria, String unEspecialidad){
        this.nombre = unNombre;
        this.categoria = unCategoria;
        this.especialidad = unEspecialidad;
    }
    
    public void agregarSubsidio(Subsidio unSubsidio){
       if(cant < 5) {
           subsidios[cant] = unSubsidio;
           cant ++;
       } else {
           System.out.println("no se pueden agregar mas subsidios");
       }
    }
     
    public double getMontoSubsidio(double unTotal){
        for(int i = 0; i < cant; i ++){
            unTotal = unTotal + subsidios[i].getMonto();
        }
        return unTotal;
    }
    
    
    public void otorgarTodos(String nombre_completo){
        if(this.nombre.equals(nombre_completo)) {
            for(int i = 0; i < cant; i++) {
                if(subsidios[i].getOtorgacion() == false){
                    subsidios[i].otorgar();
                    System.out.println("subsidio nro: " + i + " otorgado");
                }
            }
        } 
        
    }
    
    public String toString() {
    return "\nInvestigador: " + nombre +
           " | Categoría: " + categoria +
           " | Especialidad: " + especialidad +
           " | Total de subsidios: $" + getMontoSubsidio(0);
    }
    
   
    
    
}

