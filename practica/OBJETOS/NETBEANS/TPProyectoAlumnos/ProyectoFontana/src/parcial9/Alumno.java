/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial9;

/**
 *
 * @author Agus
 */
public class Alumno {
    private String nombre;
    private int cantTareas;
    private double sumaTotalNotas;
    
    public Alumno(String unNombre, int unCant){
        this.nombre = unNombre;
        this.cantTareas = unCant;
        this.sumaTotalNotas = 0;
    }

    public String getNombre() {
        return nombre;
    }

    public int getCantTareas() {
        return cantTareas;
    }

    public double getSumaTotalNotas() {
        return sumaTotalNotas;
    }
    
    public void subirRendimiento(double unaNota){
        this.cantTareas += 1;
        this.sumaTotalNotas += unaNota;
    }
    
    public String obtenerDatos(){
        String aux = "";
        aux = "nombre del alumno" + getNombre() + "cantidad de tareas: " + getCantTareas() + "suma total de notas: " + getSumaTotalNotas();
        return aux;
    }
    
    public double obtenerPromedio(){
        return getSumaTotalNotas() / getCantTareas(); 
    }
}
