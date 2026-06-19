/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcialesssss;

/**
 *
 * @author Agus
 */
public abstract class Grupo {
    private String nombreGrupo;
    private double sueldo_instructor;
    private double costo_inscripcion;
    private Chico[] chicosInscriptos;
    private int dimF;
    private int dimL;
    
    public Grupo(String unNombre, double unSueldo, double unCosto, int cantidad){
        this.nombreGrupo = unNombre;
        this.sueldo_instructor = unSueldo;
        this.costo_inscripcion = unCosto;
        this.chicosInscriptos = new Chico[cantidad];
        this.dimF = cantidad;
        this.dimL = 0;
    }
    
    public boolean agregarChico(Chico unChico){
        chicosInscriptos[dimL] = unChico;
        dimL++;
        return true;
    }
    
    public double getSueldo_instructor() {
        return sueldo_instructor;
    }

    public double getCosto_inscripcion() {
        return costo_inscripcion;
    }

    public int getDimL() {
        return dimL;
    }


    public int getDimF() {
        return dimF;
    }
    
    public double obtenerGanancia(){
        return (this.costo_inscripcion * this.getDimL()) - this.getSueldo_instructor();
    }
    
    public String toString(){
        String aux = "";
        
        aux = "nombre del instructor" + this.nombreGrupo + "\n" + "cantidad de chicosinscriptos: " + dimL + "\n" + "datos de los chicos: " + obtenerDatosChicos(aux) + "\n" + "ganancia neta del grupo: " + obtenerGanancia();
        
        return aux;
    }
    
    public String obtenerDatosChicos(String mensaje){
        for(int i = 0; i < dimL; i ++){
            mensaje+= "chico numero: " + (i+1) + "\n";
            mensaje+= "nombre:" + chicosInscriptos[i].getNombreChico() + "telefono:" + chicosInscriptos[i].getTelefono() + "sabe nadar:" + chicosInscriptos[i].isSabeNadar();
        }
        
        return mensaje;
    }
    
    public boolean esRentable(Grupo unGrupo){
        if(unGrupo.obtenerGanancia() > 5000000){
            System.out.println("es rentable");
            return true;
        } else {
            System.out.println("no es rentable");
            return false;
        }
    }
}
