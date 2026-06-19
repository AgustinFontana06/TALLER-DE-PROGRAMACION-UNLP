/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial6;

/**
 *
 * @author Agus
 */
public class Goleador {
    private String nombreGoleador;
    private String nombreEquipo;
    private int cantGoles;
    
    public Goleador(String unGoleador, String unEquipo, int unGol){
        this.nombreGoleador = unGoleador;
        this.nombreEquipo = unEquipo;
        this.cantGoles = unGol;
    }

    public String getNombreGoleador() {
        return nombreGoleador;
    }

    public String getNombreEquipo() {
        return nombreEquipo;
    }

    public int getCantGoles() {
        return cantGoles;
    }
}
