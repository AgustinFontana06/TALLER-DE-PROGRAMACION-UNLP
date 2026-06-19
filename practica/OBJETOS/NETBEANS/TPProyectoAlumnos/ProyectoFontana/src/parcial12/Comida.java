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
public class Comida extends Aplicacion {
    private int cantPedidos;
    private double monto;
    private int cantRestaurantes;
    
    public Comida(String unaApp, String unaDireccion){
        super(unaApp, unaDireccion);
        this.cantRestaurantes = 0;
        this.monto = 0;
        this.cantPedidos = 0;
    }
    
    public void registrarPedidoComida(double m){
        this.monto += m;
        this.cantPedidos ++;
    }
    
    public double calcularCotizacionComercial(){
        return ((500 * this.cantRestaurantes) + (50 * getCantUsuarios()) + this.monto);
    }
}
