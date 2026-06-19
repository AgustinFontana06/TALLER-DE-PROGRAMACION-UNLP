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
public class Universidad {
    private Alumno [] alumnos;
    private int cantidadAlumnos;
    private int dimF;
    
    public Universidad(int unaCantidad){
        this.alumnos = new Alumno[unaCantidad];
        this.cantidadAlumnos = 0;
        this.dimF = unaCantidad;
    }
    
    public void agregarAlumno(Alumno unAlumno){
        alumnos[cantidadAlumnos] = unAlumno;
        cantidadAlumnos ++;
        System.out.println("Alumno agregado!");
    }
    
    public void agregarExamenAlumno(String legajo, Examen unExamen){
        int i = 0;
        while(alumnos[i].getLegajo() != legajo && i <= dimF){
            i++;
        }
        
        if(alumnos[i].getLegajo() == legajo){
            alumnos[i].agregarExamen(unExamen);
            System.out.println("examen agregado");
        } else {
            System.out.println("no se encontro alumno con ese legajo");
        }
    }
    
    public Alumno devolverMejorPromedio(){
        double promedio = 0;
        double contador = 0;
        double max = -999;
        Alumno alu = null;
        
        for(int i = 0; i < cantidadAlumnos; i++){
            contador += alumnos[i].calcularClasificaciones();
            promedio = contador / alumnos[i].getCantExamenes();
            if(promedio > max){
                max = promedio;
                alu = alumnos[i];
            }
        }
        
        System.out.println("el alumno con mejor promedio ya se calculo");
        return alu;
    }
}
