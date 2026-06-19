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
public abstract class Curso {
    private String nombreCurso;
    private double costoInscripcion;
    private Fecha fecha;
    private Alumno [] alumnos;
    private int dimF, dimL;
    
    public Curso(String unCurso, double unCosto, Fecha unaFecha, int unaCantidad){
        this.nombreCurso = unCurso;
        this.costoInscripcion = unCosto;
        this.fecha = unaFecha;
        this.alumnos = new Alumno [unaCantidad];
        this.dimF = unaCantidad;
        this.dimL = 0;
    }
    
    public int agregarAlumno(Alumno unAlumno){
        this.alumnos[dimL] = unAlumno;
        this.dimL ++;
        System.out.println("alumno agregado, numero de inscripcion: " + this.dimL);
        return dimL;
    }
    

    public Alumno[] getAlumnos() {
        return alumnos;
    }
    
    public int getDimL(){
        return this.dimL;
    }
    
    public Alumno obtenerAlumno(int A){
        System.out.println("buscando alumno con numero de inscripcion: " + A);
        return alumnos[A];
    }
    
    public void actualizarRendimiento(String unNombre, double unaNota){
        int i = 0;
        while((dimL <= dimF) && (alumnos[i].getNombre() != unNombre)){
            i++;
        }
        
        if(alumnos[i].getNombre() == unNombre){
            alumnos[i].subirRendimiento(unaNota);
        }
    }
    
    
    public String toString(){
        String aux;
        
        aux = "nombre del curso: " + getNombreCurso() + "costo de inscripcion: " + getCostoInscripcion() + "fecha: " + getFecha().representacion() + "datos del alumno con mejor desempeño" + obtenerStringMejorDesempeño();
        
        return aux;
    }

    public abstract String obtenerStringMejorDesempeño();
    
    public String getNombreCurso() {
        return nombreCurso;
    }

    public double getCostoInscripcion() {
        return costoInscripcion;
    }

    public Fecha getFecha() {
        return fecha;
    }
}
