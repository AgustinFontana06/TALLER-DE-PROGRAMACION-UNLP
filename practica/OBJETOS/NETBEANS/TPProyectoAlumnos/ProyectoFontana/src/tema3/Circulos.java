/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema3;

/**
 *
 * @author Agus
 */
public class Circulos {
    private double radio;
    private String color;
    private String linea;
    private double perimetro, area;
    
    public Circulos(){
    
    }
    
    public Circulos(double unRadio, String unColor, String unaLinea){
        radio = unRadio;
        color = unColor;
        linea = unaLinea;
    }

    public double getRadio() {
        return radio;
    }

    public void setRadio(double radio) {
        this.radio = radio;
    }

    public String getColor() {
        return color;
    }

    public void setColor(String color) {
        this.color = color;
    }

    public String getLinea() {
        return linea;
    }

    public void setLinea(String linea) {
        this.linea = linea;
    }
    
    
    public double calcularPerimetro(double radio){
        perimetro = radio * 2 * Math.PI;
        return perimetro;
    }
    
    public double calcularArea(double radio){
        area = (Math.PI * radio) * (Math.PI * radio);
        return area;
    }
    
    public String toString(){
        String aux;
        
        aux = "el perimetro de mi circulo vale: " + perimetro + " y mi area: " + area;
    
        return aux;
    }
}
