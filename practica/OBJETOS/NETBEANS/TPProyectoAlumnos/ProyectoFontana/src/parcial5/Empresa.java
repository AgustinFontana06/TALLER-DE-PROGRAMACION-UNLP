/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial5;

/**
 *
 * @author Agus
 */
public class Empresa {
    private String nombreEmpresa;
    private String direccion;
    private Director director;
    private Encargado [] encargados;
    private int dimF, dimL;
    
    
    public Empresa(String unNombre, String unaDireccion, Director unDirector, int unaCantidad){
        this.nombreEmpresa = unNombre;
        this.direccion = unaDireccion;
        this.director = unDirector;
        this.dimF = unaCantidad + 1;
        this.encargados = new Encargado [unaCantidad + 1];
        this.dimL = 0;
    }
    
    public void agregarEncargado(Encargado unEncargado, int x){
        if(dimL < dimF){
            this.encargados[x] = unEncargado;
            dimL ++;
        }
    }
    
    public Director getDirector(){
        return director;
    }

    public String getNombreEmpresa() {
        return nombreEmpresa;
    }

    public String getDireccion() {
        return direccion;
    }
    
    public String getDatosEncargados(){
        String aux = "";
        
        for(int i = 1; i < dimF; i++){
            if(encargados[i] != null){
                aux += "\n";
                aux += "Encargado numero: " + (i);
                aux += encargados[i].representacion() + "numero de sucursal: " + i;
            } else {
                aux += "\n";
                aux += "Encargado numero: " + (i);
                aux += "encargado sin sucursal";
            }
        }
        
        return aux;
    }
    
    public String toString(){
        String aux;
        
        aux = "nombre de la empresa: " + getNombreEmpresa() + " direccion de la empresa: " + getDireccion() + " Director de la empresa: " + getDirector().representacion()+ " datos de los encargados de la empresa: " + getDatosEncargados();
        
        return aux;
    }
}
