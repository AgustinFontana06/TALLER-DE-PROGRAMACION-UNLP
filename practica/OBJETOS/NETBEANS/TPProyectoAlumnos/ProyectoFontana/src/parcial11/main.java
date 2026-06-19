/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial11;

/**
 *
 * @author Agus
 */
public class main {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Explorador e1 = new Explorador("grupo 1", 150000, 30000, 5, 20000);
        Nadador n1 = new Nadador("grupo 2", 300000, 40000, 5, "Agustin", 15000);
        
        e1.agregarChico(new Chico("Sofia", 234254, true));
        e1.agregarChico(new Chico("Martin", 3424, true));
        e1.agregarChico(new Chico("Matias", 654654, false));
        
        n1.agregarChico(new Chico("Juan", 2324324, true));
        n1.agregarChico(new Chico("Pablo", 325345, false));
        n1.agregarChico(new Chico("Micaela", 756757, true));
        
        System.out.println("Es rentable: " + e1.isRentable());
        System.out.println("Es rentable: " + n1.isRentable());
        
        System.out.println("la ganancia del grupo de exploradores es: " + e1.obtenerGanancia());
        System.out.println("la ganancia del grupo de nadadores es: " + n1.obtenerGanancia());
        
        System.out.println(e1.toString());
        System.out.println(n1.toString());
    }
    
}
