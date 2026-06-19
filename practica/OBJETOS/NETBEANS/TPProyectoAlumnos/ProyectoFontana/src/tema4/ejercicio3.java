/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema4;

/**
 *
 * @author Agus
 */
public class ejercicio3 {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Personas p1 = new Personas("Agustin", 47170714, 19);
        Trabajadores t1 = new Trabajadores("Coach de gym", "Cofi", 4729383, 18);
        
        System.out.println(p1.toString());
        System.out.println(t1.toString());
    }
    
}
