/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial6;

/**
 *
 * @author Agus
 */
public class main {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Torneo t1 = new Torneo("Torneo mundial", 5, 3);
        
        t1.agregarGoleador(new Goleador("martin", "chacarita", 71), 1);
        t1.agregarGoleador(new Goleador("ciro", "estudiantes", 355), 2);
        t1.agregarGoleador(new Goleador("juan", "gimnasi", 4), 2);
        t1.agregarGoleador(new Goleador("carlos", "san silencio", 241), 3);
        
        t1.obtenerGoleador(2);
        t1.obtenerCantidadGoleadores();
        
        System.out.println(t1.toString());
    }
    
}
