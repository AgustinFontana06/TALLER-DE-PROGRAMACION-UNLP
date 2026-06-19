/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema5.ejercicio1;

import tema5.ejercicio1.Subsidio;
import tema5.ejercicio1.Proyecto;
import tema5.ejercicio1.Investigador;

/**
 *
 * @author Agus
 */
public class main {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Proyecto p1 = new Proyecto("ACEITUNA", 123, "Agustin");
        
        Investigador i1 = new Investigador("Alan", 1, "anfibio");
        Investigador i2 = new Investigador("Esteban", 2, "reptil");
        Investigador i3 = new Investigador("Carla", 3, "mamifero");
        
        i1.agregarSubsidio(new Subsidio(50000, "compra de hardware"));
        i2.agregarSubsidio(new Subsidio(40000, "compra de Software"));
        
        i2.agregarSubsidio(new Subsidio(25000, "Equipamiento de laboratorio"));
        i2.agregarSubsidio(new Subsidio(15000, "Publicaciones científicas"));

        i3.agregarSubsidio(new Subsidio(20000, "Investigación de campo"));
        i3.agregarSubsidio(new Subsidio(10000, "Software especializado"));
        
        p1.agregarInvestigador(i1);
        p1.agregarInvestigador(i2);
        p1.agregarInvestigador(i3);
        
        i2.otorgarTodos("Alan");
        
        System.out.println(p1);
    }
    
}
