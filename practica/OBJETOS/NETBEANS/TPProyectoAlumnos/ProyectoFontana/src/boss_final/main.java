/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package boss_final;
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
        
        System.out.println("ingrese cantidad de coristas");
        int cantidadCoristas = Lector.leerInt();
        
        System.out.println("ingrese cantidad de Hileras");
        int cantidadHileras = Lector.leerInt();
        
        System.out.println("ingrese cantidad de coristas por hileras");
        int cantidadCoristasPorHileras = Lector.leerInt();
        
        CoroHileras ch1 = new CoroHileras("coro1", new Director("Alberto", 49, 234324, 4), cantidadHileras, cantidadCoristasPorHileras);
        CoroSemicircular cs1 = new CoroSemicircular("coro2", new Director("Mariano", 67, 4646, 16), cantidadCoristas);
        
        System.out.println("aaa");
        
        
        
        cs1.agregarCorista(new Coristas("Jua carlos", 434546, 56, 5));
        cs1.agregarCorista(new Coristas("Pablo", 434546, 56, 5));
        cs1.agregarCorista(new Coristas("Maria", 434546, 56, 5));
        cs1.agregarCorista(new Coristas("Micaela", 434546, 56, 5));
        
        
        System.out.println(cs1.toString());
        
        ch1.agregarCorista(new Coristas("Luciano", 434546, 56, 5));
        ch1.agregarCorista(new Coristas("Juan", 434546, 56, 5));
        ch1.agregarCorista(new Coristas("Sofia", 434546, 56, 5));
        ch1.agregarCorista(new Coristas("pepe", 434546, 56, 5));
        
        
        System.out.println(ch1.toString());
        
        if(ch1.bienOrdenado()){
            System.out.println("esta bien ordenado");
        } else {
            System.out.println("no esta bien ordenado");
        }
        
    }
    
}
