/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema2;
import PaqueteLectura.Lector;

/**
 *
 * @author Agus
 */
public class ejercicio1 {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Persona per1 = new Persona();
        
        per1.setNombre(Lector.leerString());
        per1.setEdad(Lector.leerInt());
        per1.setDNI(Lector.leerInt());
        
        System.out.println(per1.toString());
    }
    
}
