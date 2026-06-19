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
public class Triangulo {
    private double lado1;
    private double lado2;
    private double lado3;
    
    private double perimetro, area;
    
    private String color;
    private String linea;
    
    public Triangulo(){
    
    }
    
    public Triangulo(double ladoA, double ladoB, double ladoC, String Color, String Linea){
        lado1 = ladoA;
        lado2 = ladoB;
        lado3 = ladoC;
        color = Color;
        linea = Linea;
    }
    
    public void setLado1(double ladoA){
     lado1 = ladoA;
    }
    
    public void setLado2(double ladoB){
     lado2 = ladoB;
    }
    
    public void setLado3(double ladoC){
     lado3 = ladoC;
    }
    
    public void setColor(String Color){
     color = Color;
    }
    
    public void setLinea(String Linea){
     linea = Linea;
    }
    
    public double getLado1(){
     return lado1;
    }
    
    public double getLado2(){
     return lado2;
    }
    
    public double getLado3(){
     return lado3;
    }
    
    public String getColor(){
     return color;
    }
    
    public String getLinea(){
     return linea;
    }
    
    public double calcularPerimetro(double ladoA, double ladoB, double ladoC){
     
     perimetro = ladoA + ladoB + ladoC;
     
     return perimetro;
    }
    
    public double calcularArea(double ladoA, double ladoB, double ladoC){
     double s;
     
     s = (ladoA + ladoB + ladoC) / 2;
     
     area= s*(s - ladoA)*(s - ladoB)*(s - ladoC);
     
     Math.sqrt(area);
     
     return area;
    }
    
    public String toString(){
        String aux; 
        aux = "el valor de mi perimetro es: " + perimetro + " y el valor de mi area es: " + area;
        return aux;
    }
    
}
