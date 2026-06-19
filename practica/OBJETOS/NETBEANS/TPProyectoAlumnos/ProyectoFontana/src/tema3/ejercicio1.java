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
public class ejercicio1 {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Triangulo tri = new Triangulo();
        
        double lado1, lado2, lado3;
        String color, linea;
        
        System.out.println("Ingrese el valor del primer lado");
        tri.setLado1(Lector.leerDouble());
        System.out.println("Ingrese el valor del segunod lado");
        tri.setLado2(Lector.leerDouble());
        System.out.println("Ingrese el valor del tercer lado");
        tri.setLado3(Lector.leerDouble());
        System.out.println("Ingrese el color");
        tri.setColor(Lector.leerString());
        System.out.println("Ingrese el color de la linea");
        tri.setLinea(Lector.leerString());
        
        lado1 = tri.getLado1();
        lado2 = tri.getLado2();
        lado3 = tri.getLado3();
        color = tri.getColor();
        linea = tri.getLinea();
        
        double perimetro, area;
        
        perimetro = tri.calcularPerimetro(lado1, lado2, lado3);
        area = tri.calcularArea(lado1, lado2, lado3);
        
        System.out.println(tri.toString());
        
    }
    
}
