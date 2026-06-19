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
public class Jugador extends Empleado {
    private int nroPartidos;
    private int goles;
    
    public Jugador(int unPartido, int unGol, String unNombre, double unSueldo, int unAntiguedad){
        super(unNombre, unSueldo, unAntiguedad);
        nroPartidos = unPartido;
        goles = unGol;
    }
    
    public double calcularEfectividad(){
        return (goles / nroPartidos);
    }
    
    public double sueldoACobrar(){
        double promedio;
        double sueldo;
        
        sueldo = getSueldoBasico() + (getSueldoBasico() * 0.10 * getAntiguedad()); 
        
        promedio = calcularEfectividad();
        
        if(promedio > 0.5){
            sueldo = sueldo + (getSueldoBasico() * 0.10 * getAntiguedad());
        }
        return sueldo;
    }

    public int getNroPartidos() {
        return nroPartidos;
    }

    public void setNroPartidos(int nroPartidos) {
        this.nroPartidos = nroPartidos;
    }

    public int getGoles() {
        return goles;
    }

    public void setGoles(int goles) {
        this.goles = goles;
    }
    
}
