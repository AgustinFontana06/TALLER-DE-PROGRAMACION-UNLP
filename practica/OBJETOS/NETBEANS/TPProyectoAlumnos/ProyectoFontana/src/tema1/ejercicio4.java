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
public class ejercicio4 {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
       int [][] tabla = new int [8][4];
       int nro_piso;
       int nro_oficina;
       
       for(int i = 0; i < 8; i++){
        for(int j = 0; j < 4; j++){
            tabla[i][j] = 0;
        }
       }
       
       System.out.println("Inrese el numero de piso");
       nro_piso = Lector.leerInt();
       System.out.println("Inrese el numero de oficina");
       nro_oficina = Lector.leerInt();
       
       while(nro_piso != 9) {    
        
        tabla[nro_piso][nro_oficina] = tabla[nro_piso][nro_oficina] + 1; 
           
        System.out.println("Inrese el numero de piso");
        nro_piso = Lector.leerInt();
        System.out.println("Inrese el numero de oficina");
        nro_oficina = Lector.leerInt();
       }
       
       
       for(int i = 0; i < 8; i++){
        for(int j = 0; j < 4; j++){
            System.out.println("cantidad de personas en el piso nro: "+ i + " y oficina nro: " + j + " : " + tabla[i][j]);
        }
       }
    }
    
}
