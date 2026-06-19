/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema3;

import PaqueteLectura.Lector;

/**
 *
 * @author Agus
 */
public class ejercicio5 {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Circulos c1 = new Circulos();
       
        
        double radio;
        String color, linea;
        double perimetro, area;
        
        System.out.println("Ingrese el valor del radio");
        c1.setRadio(Lector.leerDouble());
        System.out.println("Ingrese el color");
        c1.setColor(Lector.leerString());
        System.out.println("Ingrese el color de la linea");
        c1.setLinea(Lector.leerString());
        
        radio = c1.getRadio();
        perimetro = c1.calcularPerimetro(radio);
        
        area = c1.calcularArea(radio);
        System.out.println(c1.toString());
    }
    
}
