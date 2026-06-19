/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial11;

/**
 *
 * @author Agus
 */
public class Nadador extends Grupo{
    private String nombreBañero;
    private double sueldoBañero;
    
    public Nadador(String unInstructor, double unSueldo, double unCosto, int unaCantidad, String unBañero, double unSueldoBañero){
        super(unInstructor, unSueldo, unCosto, unaCantidad);
        this.nombreBañero = unBañero;
        this.sueldoBañero = unSueldoBañero;
    }
    
    public boolean agregarChico(Chico unChico){
        if(unChico.isSabeNadar()){
            super.agregarChico(unChico);
            return true;
        } else {
            System.out.println("el chico no sabe nadar");
            return false;
        }
    }
    
    public double obtenerGanancia(){
        double monto = super.obtenerGanancia();
        
        monto = monto - getSueldoBañero();
        
        return monto;
    }
    
    public double getSueldoBañero(){
        return sueldoBañero;
    }
}
