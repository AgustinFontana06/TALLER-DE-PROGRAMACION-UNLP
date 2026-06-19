/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial12;

/**
 *
 * @author Agus
 */
public class Envio {
    private String origen;
    private String destino;
    private double montoCliente;
    private double costoEnvio;
    
    public Envio(String unOrigen, String unDestino, double unMonto, double unCosto){
        this.origen = unOrigen;
        this.destino = unDestino;
        this.montoCliente = unMonto;
        this.costoEnvio = unCosto;
    }
    
    public double getMontoCliente(){
        return montoCliente;
    }
    
    public double getCostoEnvio(){
        return costoEnvio;
    }
    
    public double obtenerRecaudado(){
        return (this.montoCliente - this.costoEnvio);
    } 
}
