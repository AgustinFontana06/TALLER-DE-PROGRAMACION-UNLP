/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema1;
import PaqueteLectura.Lector;

/**
 *
 * @author Agus
 */
public class ejercicio2 {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        //Paso 2: Declarar la variable vector de double 
        //Paso 3: Crear el vector para 15 double 
        double [] vector = new double[15]; //posiciones del 0 al 14
        
        //Paso 4: Declarar indice y variables auxiliares a usar
        int i;
        double altura;
        //Paso 6: Ingresar 15 numeros (altura), cargarlos en el vector, ir calculando la suma de alturas
        for(i = 0; i < 15; i++){
            System.out.println("ingrese la altura para el jugador: " + i);
            altura = Lector.leerDouble();
            vector[i] = altura;
        }
        
        //Paso 7: Calcular el promedio de alturas, informarlo
        double cant;
        cant = 0;
        for(i = 0; i < 15; i++){
         cant = cant + vector[i];
        }
        double promedio;
        promedio = cant / 15;
        
        //Paso 8: Recorrer el vector calculando lo pedido (cant. alturas que están por encima del promedio)
        int cont = 0;
        for(i = 0; i < 15; i++){
         if(vector[i] > promedio){
          cont = cont + 1;
         }
        }
        //Paso 9: Informar la cantidad.
        System.out.println("La altura promedio es: " + promedio);
        System.out.print("La cantida de jugadores con la altura mayor al promedio es de: " + cont);
    }
    
}
