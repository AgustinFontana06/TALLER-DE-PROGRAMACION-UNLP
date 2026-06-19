/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema5.ejercicio3;

/**
 *
 * @author Agus
 */
public class EventoOcasional extends Recital {
    private String motivo;
    private String nombreContratante;
    private int dia;
    
    public EventoOcasional(String nombreBanda, int unCant, String unMotivo, String unNombre, int unDia){
        super(nombreBanda, unCant);
        this.motivo = unMotivo;
        this.nombreContratante = unNombre;
        this.dia = unDia;
    }
    
    public String actuar(){
        String aux = "";
        String listado ="";
        if(getMotivo() == "a beneficio") {
            aux = "recuerdan colaborar con.." + this.nombreContratante;
        } else if(getMotivo() == "show de tv") {
            aux = "Saludos amigos televidentes";
        } else {
            aux = "un feliz cumpleaños para: " + this.nombreContratante;
        }
        
        aux += obtenerListado();
        
        return aux;
    }

    public String getMotivo() {
        return motivo;
    }
    
    public int calcularCosto(){
        if(this.motivo == "a beneficio"){
            return 0;
        } else if(this.motivo == "show de tv"){
            return 50000;
        } else {
            return 150000;
        }
    }

    public String getNombreContratante() {
        return nombreContratante;
    }
}
