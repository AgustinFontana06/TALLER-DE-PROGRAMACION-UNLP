/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package boss_final;

/**
 *
 * @author Agus
 */
public class Director {
    private String nombreDirector;
    private int edad;
    private int dni;
    private int antiguedad;
    
    public Director(String unNombre, int unEdad, int unDni, int unAntiguedad){
        this.nombreDirector = unNombre;
        this.edad = unEdad;
        this.dni = unDni;
        this.antiguedad = unAntiguedad;
    }

    public String getNombreDirector() {
        return nombreDirector;
    }

    public int getEdad() {
        return edad;
    }

    public int getDni() {
        return dni;
    }

    public int getAntiguedad() {
        return antiguedad;
    }
    
    public String getDatos(){
        String mensaje;
        
        mensaje = "nombre: " + getNombreDirector() + "\n" +  "dni: " + getDni() + "\n" + "edad: " + getEdad() + "\n" + "antiguedad: " + getAntiguedad();
        
        return mensaje;
    }
}
