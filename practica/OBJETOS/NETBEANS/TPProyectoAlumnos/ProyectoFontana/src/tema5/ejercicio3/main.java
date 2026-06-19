/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema5.ejercicio3;

/**
 *
 * @author Agus
 */
public class main {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        EventoOcasional e1 = new EventoOcasional("Linkin Park", 4, "show privado", "Agustin Fontana", 14);
        Gira g1 = new Gira("Guns n roses", 4, "a beneficio", "Agustin", 10, "hola", 6);
        
        System.out.println("costo del evento de " + e1.getNombreContratante() + " : " + e1.calcularCosto());
        System.out.println("costo de la gira de " + g1.getNombreGira() + " : " + g1.calcularCosto());
        
        e1.agregarTema("Faint");
        e1.agregarTema("Papercut");
        g1.agregarTema("paradise city");
        g1.agregarTema("You could be mine");
        
        g1.agregarFecha(new Fecha("Buenos Aires", 10));
        g1.agregarFecha(new Fecha("Santiago", 12));
        
        System.out.println(e1.actuar());
        System.out.println(g1.actuar());
    }
    
}
