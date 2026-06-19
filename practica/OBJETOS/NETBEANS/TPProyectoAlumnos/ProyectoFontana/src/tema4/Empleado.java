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
public abstract class Empleado {
    private String nombre;
    private double sueldoBasico;
    private int antiguedad;
    
    public Empleado(String unNombre, double unSueldo, int unAntiguedad){
        this.nombre = unNombre;
        this.sueldoBasico = unSueldo;
        this.antiguedad = unAntiguedad;
    }
    
    public abstract double calcularEfectividad();
    public abstract double sueldoACobrar();

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public double getSueldoBasico() {
        return sueldoBasico;
    }

    public void setSueldoBasico(double sueldoBasico) {
        this.sueldoBasico = sueldoBasico;
    }

    public int getAntiguedad() {
        return antiguedad;
    }

    public void setAntiguedad(int antiguedad) {
        this.antiguedad = antiguedad;
    }
    
    public String toString(){
    String aux;
    
    aux = "nombre: " + nombre + " sueldo a cobrar: " + sueldoACobrar() + " antiguedad: "+ antiguedad;
    
    return aux;
    }
}
