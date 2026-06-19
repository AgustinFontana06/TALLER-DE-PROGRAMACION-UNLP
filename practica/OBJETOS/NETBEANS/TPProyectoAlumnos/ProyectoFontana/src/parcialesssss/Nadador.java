/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcialesssss;

/**
 *
 * @author Agus
 */
public class Nadador extends Grupo {
    private String nombreBañero;
    private double sueldoBañero;
    
    public Nadador(String unNombre, double unSueldo, double unCosto, int cantChicos, String unBañero, double unSueldoBañero){
        super(unNombre, unSueldo, unCosto, cantChicos);
        this.nombreBañero = unBañero;
        this.sueldoBañero = unSueldoBañero;
    }
    
    public double obtenerGanancia(){
        double costo = super.obtenerGanancia() - getSueldoBañero();
        return costo;
    }

    public double getSueldoBañero() {
        return sueldoBañero;
    }
    
    public boolean agregarChico(Chico unChico){
        if(unChico.isSabeNadar()){
            super.agregarChico(unChico);
        }
        return false;
    }
}
