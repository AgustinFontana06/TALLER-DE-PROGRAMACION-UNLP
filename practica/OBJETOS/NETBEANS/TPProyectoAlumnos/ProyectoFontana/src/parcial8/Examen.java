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
public class Examen {
    private String mes;
    private int año;
    private double clasificacion;
    private String modalidad;
    
    public Examen(String unMes, int unAño, double unaClasificacion, String unaModalidad){
        this.mes = unMes;
        this.año = unAño;
        this.clasificacion = unaClasificacion;
        this.modalidad = unaModalidad;
    }

    public double getClasificacion() {
        return clasificacion;
    }

    public String getMes() {
        return mes;
    }

    public int getAño() {
        return año;
    }

    public String getModalidad() {
        return modalidad;
    }
}
