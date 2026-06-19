/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema3;

/**
 *
 * @author Agus
 */
public class Estantes {  
    private int cantidad;
    private Libro [] estantes;
    
    
    public Estantes(){
        estantes = new Libro[20];
        cantidad = 0;
    }
    
    public int getCantidad(){
        return cantidad;
    }
    
    public boolean estaLleno(){
        return cantidad == estantes.length; //si esa lleno devuelve true
    }
    
    public void agregarLibro(Libro nuevoLibro){
     if(!estaLleno()){
        estantes[cantidad] = nuevoLibro; 
        cantidad ++;
     }
     else {
        System.out.println("estanteria llena");
     }
    }
    
    public Libro devolverLibro(String unTitulo){
        for(int i = 0 ; i < cantidad; i++){
            if(estantes[i].getTitulo().equals(unTitulo)){
                return estantes[i];
            }
        }
        return null;
    }
}
