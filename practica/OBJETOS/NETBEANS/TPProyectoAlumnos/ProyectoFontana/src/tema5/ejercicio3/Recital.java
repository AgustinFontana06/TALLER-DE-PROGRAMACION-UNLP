/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema5.ejercicio3;

/**
 *
 * @author Agus
 */
public abstract class Recital {
    private String nombre;
    private String [] lista;
    private int cantidad = 0;
    private int dimL;
    
    public Recital(String unNombre, int unaCantidad){
        this.nombre = unNombre;
        this.cantidad = unaCantidad;
        this.lista = new String [unaCantidad];
    }
    
    public void agregarTema(String unTema){
        if(dimL < lista.length) {
            this.lista[dimL] = unTema;
            this.dimL ++;
        }
    }
    
    public String obtenerListado(){
        String mensaje = "";
        for(int i = 0; i < dimL; i++){
            mensaje += "y ahora tocaremos..." + lista[i] + "\n"; 
        }
        
        return mensaje;
    }
    
    public abstract String actuar();
    public abstract int calcularCosto(); 
    
}
