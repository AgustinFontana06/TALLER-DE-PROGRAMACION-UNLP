/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema5.ejercicio1.ejercicio2;
import PaqueteLectura.Lector;
/**
 *
 * @author Agus
 */
public class main {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Estacionamiento e1 = new Estacionamiento("lol", "lavalle 931", "8:00", "16:00", 10, 10);
        Autos a1 = new Autos("Juan", 124);
        Autos a2 = new Autos("Algfred", 543);
        Autos a3 = new Autos("Cristina", 776);
        Autos a4 = new Autos("pablo", 346);
        Autos a5 = new Autos("si", 435);
        Autos a6 = new Autos("no", 324);
        
        e1.registrarAuto(a1, 0, 0);
        e1.registrarAuto(a2, 1, 1);
        e1.registrarAuto(a3, 2, 2);
        e1.registrarAuto(a4, 3, 3);
        e1.registrarAuto(a5, 4, 4);
        e1.registrarAuto(a6, 5, 1);
        
        System.out.println(e1.obtenerString());
        
        System.out.println("cantidad de autos en la plaza 1: " + e1.obtenerCantidadAutos(1));
        
        int patente1;
        
        System.out.println("ingrese una patente");
        patente1 = Lector.leerInt();
        
        System.out.println(e1.buscarPatente(patente1));
        
        
    }
    
}
