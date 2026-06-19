/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial8;

/**
 *
 * @author Agus
 */
public class Alumno {
    private String nombreAlumno;
    private String apellidoAlumno;
    private String legajo;
    private Examen [] examenes;
    private int cantExamenes;
    
    public Alumno(String unNombre, String unApellido, String unLegajo, int unaCantidad){
        this.nombreAlumno = unNombre;
        this.apellidoAlumno = unApellido;
        this.legajo = unLegajo;
        this.examenes = new Examen [unaCantidad];
        this.cantExamenes = 0;
    }

    public String getNombreAlumno() {
        return nombreAlumno;
    }

    public String getApellidoAlumno() {
        return apellidoAlumno;
    }
    
    public void agregarExamen(Examen unExamen){
        examenes[cantExamenes] = unExamen;
        cantExamenes++;
    }

    public String getLegajo() {
        return legajo;
    }
    
    public int obtenerCantExamenes(String unMes, int unAño, String unaModalidad){
        int contador = 0;
        
        for(int i = 0; i < cantExamenes; i++){
            if(examenes[i].getAño() == unAño && examenes[i].getMes() == unMes && examenes[i].getModalidad() == unaModalidad){
                contador ++;
            }
        }
        
        System.out.println("se encontraron una cantidad de examenes con esos datos de: " + contador);
        return contador;
    }

    
    public double calcularClasificaciones(){
        int contador = 0;
        for(int i = 0; i < cantExamenes ; i++){
            contador += examenes[i].getClasificacion();
        }
        return contador;
    }

    public int getCantExamenes() {
        return cantExamenes;
    }
  
}
