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
public class ejercicio5 {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
    double [][] clientes = new double [5][4];
    
    String [] v = new String [4];
    
    v[0] = "Atencion al cliente";
    v[1] = "calidad de la comida";
    v[2] = "precio";
    v[3] = "ambiente";
    
    for(int i = 0; i < 5; i ++){
        System.out.println("cliente nro: " + i );
        for(int j = 0; j < 4; j++){
            System.out.println("Ingrese el puntaje en el aspecto "+ v[j] +": ");
            clientes[i][j] = Lector.leerDouble();
        }
    }
    
    double promedio;
    double acum;
    
    for (int i = 0; i < 4; i ++){
        acum = 0;
        promedio = 0;
        for(int j = 0; j < 5; j ++){
         acum = acum + clientes[j][i]; 
        }
        
        promedio = acum / 5;
        
        System.out.println("el promedio para el aspecto " + v[i] + "es de: " + promedio);
    }
    }
}
