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
public class ejercicio4 {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Persona [][] tabla = new Persona[8][5];
        
        int [] vector = new int[5];
        
        for(int i = 0; i < 5; i ++){
            vector[i] = 0;
        }
        
        for(int i = 0; i< 8; i++){
            
            for(int j = 0; j < 5; j++){
                String nombre = GeneradorAleatorio.generarString(3);
                if(nombre.equals("ZZZ")){
                   break;
                }
                int dia = GeneradorAleatorio.generarInt(30);
                int edad = GeneradorAleatorio.generarInt(100);
                int DNI = GeneradorAleatorio.generarInt(1000);
                
                tabla[i][j+1] = new Persona(nombre, DNI, edad);
                
                if(j < 5) {
                 System.out.println("turno agregado");
                 vector[j+1] += 1;      
                } else {
                 System.out.println("Situacion actual: " + tabla[i][j]);
                }
                
            }
        }
        
        for(int i = 0; i < 8; i++){
            for(int j = 0; j < 5; j++){
                System.out.println("nombre de la persona a entrevistar en el dia: " + i + " y turno: " + j);
                
                String nombre;
                
                nombre = tabla[i][j].getNombre();
                
                System.out.println(nombre);
            }
        }  
        
        for(int i = 0; i < 5; i++){
           System.out.println("Dia: " + (i+1));
           System.out.println("canidad de inscriptos: " + vector[i]);
        }  
    }
    
}
