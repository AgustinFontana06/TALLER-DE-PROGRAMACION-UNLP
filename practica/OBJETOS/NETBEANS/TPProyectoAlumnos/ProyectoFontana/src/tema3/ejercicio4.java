/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema3;
import PaqueteLectura.Lector;
/**
 *
 * @author Agus
 */
public class ejercicio4 {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
       System.out.print("Ingrese la cantidad de habitaciones del hotel: ");
       int n = Lector.leerInt();
       Hotel h1 = new Hotel(n);
       
       System.out.println("ingreso de clientes");
       System.out.println("ingrese el nombre del cliente");
       String nombre1 = Lector.leerString();
       System.out.println("ingrese el dni del cliente");
       int dni1 = Lector.leerInt();
       System.out.println("ingrese la edad del cliente");
       int edad1 = Lector.leerInt();
       
       System.out.println("ingrese el numero de habitacion");
       int h1num = Lector.leerInt();
       
       Cliente c1 = new Cliente(nombre1, dni1, edad1);
       
       h1.ingresarCliente(c1, h1num);
       
       System.out.println("\n=== ESTADO INICIAL DEL HOTEL ===");
       System.out.println(h1.toString());
       
       System.out.println("ingrese un monto para ir aumentando");
       double m = Lector.leerDouble();
       
       h1.aumentarCosto(m);
       
       System.out.println("\n=== ESTADO DEL HOTEL DESPUÉS DEL AUMENTO ===");
       System.out.println(h1.toString());
    }
    
}
