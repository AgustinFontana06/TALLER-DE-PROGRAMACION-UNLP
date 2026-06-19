/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial3;

/**
 *
 * @author Agus
 */
public class Torneo {
    private String nombreTorneo;
    private String fecha;
    private double monto_recaudado;
    private double monto_premios;
    
    public Torneo(String unNombre, String unaFecha, double unMonto1, double unMonto2){
        this.nombreTorneo = unNombre;
        this.fecha = unaFecha;
        this.monto_recaudado = unMonto1;
        this.monto_premios = unMonto2;
    }

    public double getMonto_recaudado() {
        return monto_recaudado;
    }
    
    public double getMonto_premios(){
        return monto_premios;
    }
}
