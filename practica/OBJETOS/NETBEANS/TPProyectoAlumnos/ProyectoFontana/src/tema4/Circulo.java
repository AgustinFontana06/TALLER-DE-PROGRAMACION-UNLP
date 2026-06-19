/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema4;

/**
 *
 * @author Agus
 */
public class Circulo extends Figura {
    private double radio;

    public Circulo(double unRadio,  String unColorR, String unColorL) {
        super(unColorR, unColorL);
        setRadio(unRadio);
    }
    
    public double getRadio() {
        return radio;
    }

    public void setRadio(double radio) {
        this.radio = radio;
    }
    
    public double calcularArea() {
        double area = (Math.PI * radio) * (Math.PI * radio);
        return area;
    }

  
    public double calcularPerimetro() {
        double perimetro = radio * 2 * Math.PI;
        return perimetro;
    }

}
