/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial11;

/**
 *
 * @author Agus
 */
public abstract class Grupo {
    private String nombreInstructor;
    private double sueldo;
    private double costo;
    private Chico [] chicos;
    private int dimF, dimL;
    
    public Grupo(String unInstructor, double unSueldo, double unCosto, int unaCantidad){
        this.nombreInstructor = unInstructor;
        this.sueldo = unSueldo;
        this.costo = unCosto;
        this.chicos = new Chico [unaCantidad];
        this.dimF = unaCantidad;
        this.dimL = 0;
    }
    
    public boolean agregarChico(Chico unChico){
        if(dimL < dimF){
            this.chicos[dimL] = unChico;
            dimL ++;
            System.out.println("chico agregado");
            return true;
        } else {
            System.out.println("Ya no hay espacio");
            return false;
        }
        
    }
    
    public double obtenerGanancia(){
        return (this.costo * this.dimL) - (this.sueldo);
    }
    
    public String toString(){
        String aux;
        
        aux = "nombre del instructor: " + getNombreInstructor() + " cantidad de chicos inscriptos: " + getDimL() + "\n";
        
        for(int i = 0; i < dimL; i++){
            aux += "\n";
            aux += "Datos del chico nro: " + (i+1);
            aux += "nombre: " + chicos[i].getNombre() + "\n" + 
                   "telefono: " + chicos[i].getTelefono() + "\n" + 
                   "Sabe nadar: " +  chicos[i].isSabeNadar() + "\n";
        }
        
        return aux;
    }

    public boolean isRentable(){
        if(obtenerGanancia() > 5000000){
            System.out.println("es rentable");
            return true;
        } else {
            System.out.println("no es rentable");
            return false;
        }
    }
    
    public String getNombreInstructor() {
        return nombreInstructor;
    }

    public int getDimL() {
        return dimL;
    }
}
