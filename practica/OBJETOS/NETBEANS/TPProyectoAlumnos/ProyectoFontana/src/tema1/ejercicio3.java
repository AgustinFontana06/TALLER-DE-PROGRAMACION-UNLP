/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema1;
import PaqueteLectura.GeneradorAleatorio;
import PaqueteLectura.Lector;
/**
 *
 * @author Agus
 */
public class ejercicio3 {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        //Paso 2. iniciar el generador aleatorio     
	GeneradorAleatorio.iniciar(); 
        
        //Paso 3. definir la matriz de enteros de 5x5 e iniciarla con nros. aleatorios 
        int [][] tabla = new int [5][5];
        int i, j;
        for(i = 0; i < 5; i++){
         for(j = 0; j < 5; j++){
          tabla [i][j]= GeneradorAleatorio.generarInt(31);
         }
        }
    
        //Paso 4. mostrar el contenido de la matriz en consola
        for(i = 0; i < 5; i++){
         for(j = 0; j < 5; j++){
          System.out.println("Elemento: " + i + " " + j + " = " + tabla[i][j]);
         }
        }
    
        //Paso 5. calcular e informar la suma de los elementos de la fila 1
        int suma = 0;
        for(j = 0; j < 5; j++){
         suma = suma + tabla [0] [j]; 
        }
        System.out.println("La suma de la primera fila es: " + suma);
        
        //Paso 6. generar un vector de 5 posiciones donde cada posición j contiene la suma de los elementos de la columna j de la matriz. 
        //        Luego, imprima el vector.
        
        int [] v = new int [5];
        
        for(j = 0; j < 5; j++){
         v[j] = 0;
        }
        
        for(j = 0; j < 5; j++){
         for(i = 0; i < 5; i ++) {
          v[j] = v[j] + tabla [i][j];
         }
        }
        
        System.out.println("Suma de elementos");
        
        for(j = 0; j < 5; j++){
         System.out.println("el elemento de la fila:  " + j + " tiene un resultado de: " + v[j]);
         System.out.println("  ");
        }

        //Paso 7. lea un valor entero e indique si se encuentra o no en la matriz. En caso de encontrarse indique su ubicación (fila y columna)
        //   y en caso contrario imprima "No se encontró el elemento".
        int valor;
        int fila, columna;
        boolean encontre = false;
        System.out.println("Ingrese un valor");
        valor = Lector.leerInt();
        
        for(i = 0; i < 5; i++){
         for(j = 0; j < 5; j++){
          if(tabla[i][j] == valor){
           fila = j;
           columna = i;
           encontre = true;
           System.out.println("se encontro el valor en la fila: " + fila + " colmna: " + columna);
          }
         }
        }
        
        if(encontre != true){
            System.out.println("el valor no se encontro");
        }
        
    }
    
}
