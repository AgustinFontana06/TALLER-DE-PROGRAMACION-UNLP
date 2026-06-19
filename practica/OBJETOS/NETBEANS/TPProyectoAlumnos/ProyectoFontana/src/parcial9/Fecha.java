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
public class Fecha {
    private String mes;
    private int dia;
    private int año;
    
    public Fecha(String unMes, int unDia, int unAño){
        this.mes = unMes;
        this.dia = unDia;
        this.año = unAño;
    }

    public String getMes() {
        return mes;
    }

    public int getDia() {
        return dia;
    }

    public int getAño() {
        return año;
    }
    
    public String representacion(){
        String aux;
        
        aux = "mes" + getMes() + "dia" + getDia() + "año: " + getAño();
        
        return aux;
    }
}
