/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial10;

/**
 *
 * @author Agus
 */
public class main {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Empresa e1 = new Empresa("STORAGE", "lavalle 1070", 150000, 2, 9);
        
        e1.agregarCliente(new Cliente(47170714, "Agustin", 2378247, "Temperley", true));
        e1.agregarCliente(new Cliente(79374826, "Martin", 34784782, "Los Hornos", true));
        e1.agregarCliente(new Cliente(46283847, "Alfonos", 455646, "Los Hornos", true));
        e1.agregarCliente(new Cliente(27374596, "Maria", 32423424, "Gonnet", true));
        e1.agregarCliente(new Cliente(46283847, "Franco", 455646, "Los Hornos", true));
        e1.agregarCliente(new Cliente(46283847, "Ciro", 455646, "Los Hornos", true));

        
        
        System.out.println(e1.buscarClientes(1));
        
        
        
        System.out.println("el numero de sector con mas clientes es: " + e1.obtenerNumeroSector());
        
        System.out.println("\n");
        System.out.println("\n");
        System.out.println("\n");
        
        System.out.println(e1.representacionString());
        
        
        
        
        
        
    }
    
}
