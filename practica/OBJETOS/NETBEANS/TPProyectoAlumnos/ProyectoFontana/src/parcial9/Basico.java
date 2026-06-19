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
public class Basico extends Curso {
    public Basico(String unCurso, double unCosto, Fecha unaFecha, int unaCantidad){
        super(unCurso, unCosto, unaFecha, unaCantidad);
    }
    
    public String obtenerStringMejorDesempeño(){
        int cantTareasMax = -999;
        Alumno aluMax = null;
        
        for(int i = 0; i < getDimL(); i ++){
            Alumno alu = obtenerAlumno(i);
            if(alu.getCantTareas() > cantTareasMax){
                cantTareasMax = alu.getCantTareas(); 
                aluMax = alu;
            }
        }
        String aux = aluMax.obtenerDatos();
        return aux;
    }
}
