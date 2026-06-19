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
public class Avanzado extends Curso{
    private String descripcion;
    
    public Avanzado(String unCurso, double unCosto, Fecha unaFecha, int unaCantidad, String unaDescripcion){
        super(unCurso, unCosto, unaFecha, unaCantidad);
        this.descripcion = unaDescripcion;
    }
    
    public String obtenerStringMejorDesempeño(){
        double promedio = 0;
        Alumno aluMejorPromedio = null;
        double max = -999;
        
        for(int i = 0; i < getDimL(); i++){
            Alumno alu = obtenerAlumno(i);
            promedio = alu.obtenerPromedio();
            if(promedio > max){
                max = promedio;
                aluMejorPromedio = alu;
            }
        }
        
        String aux = aluMejorPromedio.obtenerDatos();
        return aux;
    }
}
