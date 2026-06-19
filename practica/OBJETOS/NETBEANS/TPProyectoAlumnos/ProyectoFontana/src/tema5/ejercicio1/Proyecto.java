/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema5.ejercicio1;

import tema5.ejercicio1.Investigador;

/**
 *
 * @author Agus
 */
public class Proyecto {
    private String nombre;
    private int codigo;
    private String nomDirector;
    private Investigador[] investigadores = new Investigador[50];
    private int cant = 0;
    
    public Proyecto(String unNombre, int unCodigo, String unDirector){
        this.nombre = unNombre;
        this.codigo = unCodigo;
        this.nomDirector = unDirector;
    }
    
    public void agregarInvestigador(Investigador unInvestigador){
        if(cant < 50){
            investigadores[cant] = unInvestigador;
            cant ++;
        } else {
            System.out.println("no se pueden agregar mas investigadores");
        }
    }
    
    public double dineroTotalOtorgado(){
        double total = 0;
        for(int i = 0; i < cant; i++){
            total = total + investigadores[i].getMontoSubsidio(0);
        }
        
        return total;
    }
    
    public String toString(){
        String aux;
        
        aux = "nombre del Proyecto: " + nombre +
               "codigo: " + codigo +
               "nombre del director" + nomDirector +
               getInfoInvestigador();
        
        return aux;
    }
    
    public String getInfoInvestigador(){
        String aux = "";
        for (int i = 0; i < cant; i++) {
        aux += investigadores[i].toString();
    }
    return aux;
        
    }
    
}
