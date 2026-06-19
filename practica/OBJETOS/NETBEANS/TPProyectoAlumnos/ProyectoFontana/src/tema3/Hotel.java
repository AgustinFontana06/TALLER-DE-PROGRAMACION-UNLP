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

import PaqueteLectura.GeneradorAleatorio;


public class Hotel {
    private Habitacion[] habitaciones;

    
    public Hotel(int unCantidad) {
        GeneradorAleatorio.iniciar();
        this.habitaciones = new Habitacion[unCantidad];
        
        for (int i = 0; i < unCantidad; i ++){
            double costo = GeneradorAleatorio.generarDouble((6000) + 2000);
            
            habitaciones[i] = new Habitacion(costo);
        }
    }

    public void ingresarCliente(Cliente unCliente, int num){
        int pos = num - 1;
        if (habitaciones[pos].estaLibre()) {
            habitaciones[pos].ocuparCon(unCliente);
        }else {
            System.out.println("La habitacion esta ocupada");
        }
    }
    
    public void aumentarCosto(double unMonto){
        for(int i = 0; i < habitaciones.length; i ++){
            double c = habitaciones[i].getCostoPorNoche();
            c = c + unMonto;
            habitaciones[i].setCostoPorNoche(c);
        }
    }
   
    @Override
    public String toString() {
        String aux = "";
        for (int i = 0; i < habitaciones.length; i++) {
            aux += "{Habitación " + (i + 1) + ": " + habitaciones[i].toString() + "}\n";
        }
        return aux;
    }
}
