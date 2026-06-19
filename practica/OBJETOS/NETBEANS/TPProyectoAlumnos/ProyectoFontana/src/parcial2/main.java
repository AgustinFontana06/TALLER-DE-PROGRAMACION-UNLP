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
public class main {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Sandwich s1 = new Sandwich("big mac", new Pan("pan xd", 100, "premium"), 10);
        
        s1.agregarIngrediente(new Ingredientes("tomate", 100, "A"));
        s1.agregarIngrediente(new Ingredientes("lechufa", 45, "B"));
        s1.agregarIngrediente(new Ingredientes("salsa", 345, "A"));
        
        System.out.println(s1.toString());
    }
    
}
