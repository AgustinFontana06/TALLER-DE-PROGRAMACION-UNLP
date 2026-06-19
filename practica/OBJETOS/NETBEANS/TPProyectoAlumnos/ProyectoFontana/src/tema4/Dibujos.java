/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema4;

/**
 *
 * @author Agus
 */
public class Dibujos {
    private String titulo;
    private Figura [] vector;
    private int guardadas;
    private int capacidadMaximo = 10;
    
    public Dibujos(String unTitulo){
        titulo = unTitulo;
    }
    
    public void agregar(Figura f){
        System.out.println("la figura " + f.toString() + " se ha guardado");
    }
    
 
    
    public void mostrar(){
        System.out.println("hola");
    }
    
    public boolean estaLleno(){
        return(guardadas == capacidadMaximo);   
    }
    
    
}
