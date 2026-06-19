/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema3;

import java.util.HashSet;

/**
 *
 * @author Agus
 */
public class ejercicio3 {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Estantes est1 = new Estantes();
        Autor aut1 = new Autor();
        
        est1.agregarLibro(new Libro("Java: A Beginner's Guide",   
                                 "aceituna", 2014,   
                                 aut1, "978-0071809252", 21.72));
        est1.agregarLibro(new Libro("Mujercitas",   
                                 "aceituna", 324,   
                                 aut1, "978-0071809252", 21.72));
        est1.agregarLibro(new Libro("sisisisi",   
                                 "aceituna", 2014,   
                                 aut1, "978-0071809252", 21.72));
        
        
        Libro buscado = est1.devolverLibro("Mujercitas");
        
        if (buscado != null) {
            System.out.println("El autor del libro 'Mujercitas' es: " + buscado.getPrimerAutor());
        } else {
            System.out.println("El libro 'Mujercitas' no se encuentra en el estante.");
        }
    }
    
}
