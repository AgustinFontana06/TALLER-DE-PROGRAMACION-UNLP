/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema2;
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
        Partido[] vector = new Partido[20];
        int dimL = 0;
        
        for(int i = 0; i < 20; i ++){

            System.out.println("Ingrese el equipo local");
            String nombre1 = Lector.leerString();
            
            if(nombre1.equals("ZZZ")){
                break;
            }
            
            System.out.println("Ingrese el equipo visitante");
            String nombre2 = Lector.leerString();
            System.out.println("Ingrese la cantidad de goles del equipo local");
            int goles1 = Lector.leerInt();
            System.out.println("Ingrese la cantidad de goles del equipo visitante");
            int goles2 = Lector.leerInt();
            

            
            vector[i] = new Partido(nombre1, nombre2, goles1, goles2);
            
            dimL += 1;
            
        }
        
        int GolesTotales = 0;
        int totalPartidos = 0;
        for(int i = 0; i < dimL; i ++){
            System.out.println("partido numero: " + (i+1));
            System.out.println();
            System.out.println("Equipo1: "+ vector[i].getLocal() + " goles: "+ vector[i].getGolesLocal() + " Equipo2: "+ vector[i].getVisitante() + " goles: " + vector[i].getGolesVisitante());
            System.out.println();
            System.out.println();
            System.out.println();
            
            
            String ganador;
            
            ganador = vector[i].getGanador();
            
            if(ganador.equals("river")){
                totalPartidos += 1;
            }
            
            String local;
                
            
            local = vector[i].getLocal();
            
                
            if(local.equals("boca")) {
                GolesTotales +=  vector[i].getGolesLocal();
            }
            
        }
        
        
        System.out.println("Cantidad de partidos que gano river: " + totalPartidos);
        System.out.println("Cantidad de goles totales que metio Boca: " + GolesTotales);
    }
    
}
