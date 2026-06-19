/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial6;

/**
 *
 * @author Agus
 */
public class Torneo {
    private String nombreTorneo;
    private Goleador [][] tabla;
    private int [] cantGoleadores;
    private int m, n;
    
    public Torneo(String unNombre, int cantFechas, int cantidadGoleadores){
        this.nombreTorneo = unNombre;
        this.tabla = new Goleador[cantFechas][cantidadGoleadores];
        this.m = cantidadGoleadores;
        this.n = cantFechas;
        this.cantGoleadores = new int[cantFechas];//inicializado en 0
    }
    
    public void agregarGoleador(Goleador unGoleador, int x){
        int posicion = cantGoleadores[x-1];
        this.tabla[x-1][posicion] = unGoleador; 
        cantGoleadores[x-1] ++;
    }
    
    public Goleador obtenerGoleador(int x){
        int pos = this.cantGoleadores[x-1];
        int min = 9999;
        Goleador g = null;
        
        for(int i = 0; i < pos; i++){
            if(tabla[x-1][i] != null){
              if(tabla[x-1][i].getCantGoles() < min){
                min = tabla[x-1][i].getCantGoles();
                g = tabla[x-1][i];
              }
            }
        }
        
        return g;
    }
    
    public int obtenerCantidadGoleadores(){
        int total = 0;
        for(int i = 0; i < n; i++){
            total += cantGoleadores[i];
        }
        
        return total;
    }  
    

    
    public String obtenerString(){
        String mensaje = "";
        
        for(int i = 0; i < n; i++){
            mensaje +=  "\n";
            mensaje += "Fecha nro: " + (i+1)  + "\n";
            mensaje += "cantidad de goleadores de la fecha: " + cantGoleadores[i]  + "\n";
            for(int j = 0; j < cantGoleadores[i]; j++){
                mensaje += "Goleador nro: "+ (j+1);
                mensaje += "nombre" + tabla[i][j].getNombreGoleador() + "\n"
                           +"nombre del club" + tabla[i][j].getNombreEquipo() + "\n" 
                           + "cantidad de goles" + tabla[i][j].getCantGoles() + "\n"; 
            }
        }
        
        return mensaje;
    }
    
    public String toString(){
        String aux;
        
        aux = "TORNEO 2022, NOMBRE:" + getNombreTorneo() + obtenerString();
        
        return aux;
    }

    public String getNombreTorneo() {
        return nombreTorneo;
    }
    
}
