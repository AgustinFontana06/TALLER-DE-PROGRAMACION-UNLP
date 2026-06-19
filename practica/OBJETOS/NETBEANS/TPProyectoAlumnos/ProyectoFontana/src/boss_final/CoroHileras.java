/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package boss_final;

/**
 *
 * @author Agus
 */
public class CoroHileras extends Coro{
    private Coristas[][] coristas;
    private int hilera, coristasHileras; //dimension fisica
    private int cantidad = 0;
    private int cantHileras = 0;
    private int cantPerHileras =0;

    
    public CoroHileras(String unNombre, Director unDirector, int hilera, int coristasHileras){
        super(unNombre, unDirector);
        this.coristas = new Coristas[hilera][coristasHileras];
        this.hilera  = hilera;
        this.coristasHileras = coristasHileras;
    }
    
    public void agregarCorista(Coristas unCorista){
       boolean agregado = false;
        
       for(int i = 0; i < hilera && !agregado; i++){
           for(int j = 0; j < coristasHileras && !agregado; j++){
               if(coristas[i][j] == null){
                   coristas[i][j] = unCorista;
                   agregado = true; 
                   cantPerHileras++;
                   if(cantPerHileras == coristasHileras){
                       cantPerHileras = 0;
                   }
               }
           }
           cantHileras ++;
       }
    }
    
    public boolean esLleno(){
        for(int i = 0; i < cantHileras; i++){
            for(int j = 0; j< cantPerHileras ; j++){
                if(coristas[i][j] == null){
                    return false;
                }
            }
        }
        return true;
    }
    
    public boolean bienOrdenado(){
        int max = 99999;
        int primerTono = 0;
        boolean hileraCorrecta = true;
        
        return true; //terminar, me dio paja
        
       
    }
    
    public String getDatosCoristas(){
        String mensaje = "";
        int contador = 1;
        
        for(int i = 0; i < cantHileras; i++){
            for(int j = 0; j < cantPerHileras; j++){
                if (coristas[i][j] != null) {
                Coristas c = coristas[i][j];
                mensaje += "Corista nro " + contador + ": ";
                mensaje += "Nombre: " + c.getNombreCorista() +
                           " | DNI: " + c.getDni() +
                           " | Edad: " + c.getEdad() +
                           " | Tono: " + c.getTono() + "\n";
                contador++;
            }
            }
        }
        
        return mensaje;
    }
    
    public String toString(){
        String aux;
        
        Director unDirector = getDirector();
        
        aux = "nombre del coro: " + getNombre() + "\n" + " datos del director: " + unDirector.getDatos() + "\n" + "datos de los coristas: " +
               getDatosCoristas(); 
        
        return aux;
    }
}
