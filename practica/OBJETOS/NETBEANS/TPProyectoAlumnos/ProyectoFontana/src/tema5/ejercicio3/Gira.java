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
public class Gira extends EventoOcasional{
    private String nombreGira;
    private Fecha[] fechas;
    private int actual= 0;
    private int cantFechas = 0;
    private int dimL = 0;
    
    public Gira(String nombreBanda, int unCant, String unMotivo, String unNombre, int unDia, String unGira, int cantFechas){
        super(nombreBanda, unCant, unMotivo, unNombre, unDia);
        this.nombreGira = unGira;
        this.cantFechas = cantFechas; 
        this.fechas = new Fecha[cantFechas];
        this.actual = 0;
    }
    
    public void agregarFecha(Fecha f){
        fechas[dimL] = f;
        dimL++;
    }

    public String getNombreGira() {
        return nombreGira;
    }
    
    public String actuar(){
        String aux;
        aux = "buenas noches" + fechas[actual].getCiudad() + "Listado:";
        
        aux += obtenerListado();
        
        Fecha fec = fechas[actual];
        
        actual ++;
        
        if (actual >= cantFechas) {   
        actual = 0;               
        }
        
        return aux;
    }

    public Fecha[] getFechas() {
        return fechas;
    }
    
    public int calcularCosto(){
        int total = 0;
        for (int i = 0; i < cantFechas; i++){
            total = total + 30000;
        }
        
        return total;
    }
}
