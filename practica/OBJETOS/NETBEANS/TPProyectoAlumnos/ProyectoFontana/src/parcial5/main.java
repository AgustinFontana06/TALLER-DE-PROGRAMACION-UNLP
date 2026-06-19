/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial5;

/**
 *
 * @author Agus
 */
public class main {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
       //comnce a las 18:52
    Empresa e1 = new Empresa("FONTANA INCORPORATIONS", "Lavale 931", new Director("Juan", 47170714, 2014, 150000, 120000), 5);
    
    
    e1.agregarEncargado(new Encargado("Pablo", 46127382, 2445, 3000000, 3), 1);
    e1.agregarEncargado(new Encargado("Juan", 46127382, 2445, 250000, 2), 3);
    e1.agregarEncargado(new Encargado("Damian", 46127382, 2445, 7000000, 5), 4);
    
    System.out.println(e1.toString());
    //termine el codigo a las 19:27, faltan arreglar los errores
    //termine :D 19:40
    }
    
}
