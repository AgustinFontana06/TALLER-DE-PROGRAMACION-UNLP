/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema5.ejercicio1.ejercicio2;

/**
 *
 * @author Agus
 */
public class Estacionamiento {
    private String nombre;
    private String direccion;
    private String apertura;
    private String cierre;
    private Autos [][] auto;
    
    public Estacionamiento(String unNombre, String unDireccion){
        this.nombre = unNombre;
        this.direccion = unDireccion;
        this.apertura = "8:00";
        this.cierre = "21:00";
        this.auto = new Autos [5][10];
        
        for(int i = 0; i < 5; i++){
            for(int j = 0; j < 10; j++){
                this.auto[i][j] = null;
            }
        }
    }
    
    public Estacionamiento(String unNombre, String unDireccion, String apertura, String cierre, int N, int M){
        this.nombre = unNombre;
        this.direccion = unDireccion;
        this.apertura = apertura;
        this.cierre = cierre;
        this.auto = new Autos [N][M];
        
        for(int i = 0; i < N; i++){
            for(int j = 0; j < M; j++){
                this.auto[i][j] = null;
            }
        }
    }

  

    public Autos[][] getAuto() {
        return auto;
    }
    
    public void registrarAuto(Autos A, int X, int Y){
        this.auto[X][Y] = A;
    }
    
    public String buscarPatente(int unaPatente){
        String aux;
        boolean encontrado = false;
        int cant1 = 0;
        int cant2 = 0;
        
        for(int i = 0; i < auto.length; i++){
            for(int j = 0; j < auto[i].length; j++){
                if(auto[i][j] != null) {
                    int p = auto[i][j].getPatente();
                    
                    if(p == unaPatente) {
                    encontrado = true;
                    cant1 = i;
                    cant2 = j;
                    }
                }
            }
        }
        
        if(encontrado == true){
            aux = "nro de piso: " + cant1 + "\n" + 
                  "nro de plaza: " + cant2;
        } else {
            aux = "auto inexistente";
        }
        
        return aux;
    }
    
    public String getEstado(Autos a1){
        String aux;
        
        if(a1 == null) {
           aux = "libre";
        } else {
           aux = "ocupado";
        }
        return aux;
    }
    
    public String obtenerString(){
        String aux = "";
        
        for(int i = 0; i < auto.length; i++){
            for(int j = 0; j < auto[i].length ; j++){
                aux = aux + "Piso: " + i + " Plaza: " + j + " esta: " + getEstado(auto[i][j]) + "\n";
            }
        } 
        
        return aux;
    }
    
    public int obtenerCantidadAutos(int unaPlaza){
        int cant = 0;
        for(int i = 0; i < auto.length; i++){
            if(auto[i][unaPlaza] != null) {
                cant++;
            }
        }
        return cant;
    }
}
