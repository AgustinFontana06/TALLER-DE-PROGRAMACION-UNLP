/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema2;
import PaqueteLectura.GeneradorAleatorio;
/**
 *
 * @author Agus
 */
public class ejercicio2 {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Persona[] v = new Persona[15];
        int cant = 0;
        
        
        while(cant < 15) {
            System.out.println("persona numero: " +  (cant + 1));
            
            int edad = GeneradorAleatorio.generarInt(100);
            
            if(edad == 0) {
             break;
            }
            
            String nombre = GeneradorAleatorio.generarString(10);
            int dni = GeneradorAleatorio.generarInt(100);
            
            v[cant] = new Persona(nombre, dni, edad);
            
            cant += 1;
        }
        
        for(int i = 0; i < cant; i++){
            System.out.println(v[i]);
        }
        
        
        
        
        
    }
    
}
