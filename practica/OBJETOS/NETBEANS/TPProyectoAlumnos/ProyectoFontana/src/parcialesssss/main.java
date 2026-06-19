/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcialesssss;

/**
 *
 * @author Agus
 */
public class main {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Nadador n1 = new Nadador("Agustin", 180000, 1500, 5, "Juan", 13000);
        Exploradores e1 = new Exploradores("Antonio", 20000, 4322, 8, 1300);
        
        n1.agregarChico(new Chico("Alan", 3242423, true));
        n1.agregarChico(new Chico("Pablo", 3242423, false));
        n1.agregarChico(new Chico("Ciro", 3242423, true));
        
        e1.agregarChico(new Chico("camila", 3242423, true));
        e1.agregarChico(new Chico("carlos", 3242423, false));
        e1.agregarChico(new Chico("si", 3242423, true));
        
        n1.esRentable(n1);
        e1.esRentable(e1);
        
        System.out.println(n1.toString());
        System.out.println(e1.toString());
    }
    
}
