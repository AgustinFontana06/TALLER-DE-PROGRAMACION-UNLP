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
public class Entrenador extends Empleado {
    int cantCampGanados;

    public Entrenador(int unCampGanado, String unNombre, double unSueldo, int unAntiguedad){
        super(unNombre, unSueldo, unAntiguedad);
        cantCampGanados = unCampGanado;
    }
    
    public int getCantCampGanados() {
        return cantCampGanados;
    }

    public void setCantCampGanados(int cantCampGanados) {
        this.cantCampGanados = cantCampGanados;
    }
    
    public double calcularEfectividad(){
        return (cantCampGanados / getAntiguedad());
    }
    
    public double sueldoACobrar(){
        double sueldo;
        
        sueldo = getSueldoBasico() + (getSueldoBasico() * 0.10 * getAntiguedad());
        
        if (cantCampGanados >= 2 && cantCampGanados <= 4) {
            return sueldo + 5000;
        } else if (cantCampGanados >= 5 && cantCampGanados <= 9) {
            return sueldo + 30000;
        } else if (cantCampGanados >= 10) {
            return sueldo + 50000;
        } else {
            return sueldo;
        }
        
    }
}
