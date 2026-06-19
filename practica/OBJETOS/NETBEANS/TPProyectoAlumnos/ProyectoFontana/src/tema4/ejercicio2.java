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
public class ejercicio2 {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Jugador j1 = new Jugador(12, 6, "Agustin", 140, 6);
        
        Entrenador e1 = new Entrenador(10, "Juan", 130, 3);
        
        System.out.println(j1.toString());
        System.out.println(e1.toString());
    }
    
}
