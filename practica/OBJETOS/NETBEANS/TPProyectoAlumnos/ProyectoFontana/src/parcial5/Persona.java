/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial5;

/**
 *
 * @author Agus
 */
public abstract class Persona {
    private String nombrePersona;
    private int dni;
    private int año_ingreso;
    private double sueldo;
    
    public Persona(String unNombrePersona, int unDni, int unAño, double unSueldo){
        this.nombrePersona = unNombrePersona;
        this.dni = unDni;
        this.año_ingreso = unAño;
        this.sueldo = unSueldo;
    }
    
    public double retornarSueldo(){
        int año = 2025 - año_ingreso;
        if(año > 20){
            return sueldo + (sueldo * 0.10);
        }else{
            return sueldo;
        }
    }
    
    public String representacion(){
        String aux;
        
        aux = "nombre: " + getNombrePersona() + "\n" + "dni: " + getDni() + "\n" +  "sueldo a cobrar " + getSueldo() + "\n";
        
        return aux;
    }

    public String getNombrePersona() {
        return nombrePersona;
    }

    public int getDni() {
        return dni;
    }

    public double getSueldo() {
        return sueldo;
    }
}
