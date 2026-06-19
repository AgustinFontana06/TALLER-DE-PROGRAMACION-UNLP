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
public class CoroSemicircular extends Coro {
    private Coristas[] coristas;
    private int dimL = 0;
    private int dimF;
    
    public CoroSemicircular(String unNombre, Director unDirector, int dimF){
        super(unNombre, unDirector);
        this.coristas = new Coristas [dimF];
        this.dimF = dimF;
    }
    
    public void agregarCorista(Coristas unCorista){
        if(dimL < dimF)
        coristas[dimL] = unCorista;
        dimL++;
    }
    
    public boolean esLleno(){
        for(int i = 0; i < dimL; i++){
            if(coristas[i].equals(null)) {
                return false;
            }
        }
        return true;
    }
    
    public boolean bienOrdenado(){
        for(int i = 0; i < dimL; i++){
            if (coristas[i].getTono() <= coristas[i+1].getTono()){
                return false;
            }
        }
        return true;
    }
    
    public String getDatosCoristas(){
        String mensaje = "";
        
        for(int i = 0; i< dimL; i++){
            mensaje += "corista nro: " + (i+1);
            mensaje += " nombre: " + coristas[i].getNombreCorista() + " dni: " + coristas[i].getDni() + " edad: " + coristas[i].getEdad() + " tono: " + coristas[i].getTono();
            mensaje += "\n";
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
