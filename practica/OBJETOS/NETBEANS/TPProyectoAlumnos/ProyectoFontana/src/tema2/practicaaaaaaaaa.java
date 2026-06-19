/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema2;

/**
 *
 * @author Agus
 */
public class practicaaaaaaaaa {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        System.out.println("Practica: ");
        Persona p2 = new Persona();
                
        p2.setNombre("Agustin");
        p2.setEdad(19);
        p2.setDNI(47170714);
        
        String nombre = p2.getNombre();
        
        System.out.println(nombre);
        
        Persona p3 = new Persona("Cofi", 47179374, 19);
        System.out.println(p3);
    }
    
}
