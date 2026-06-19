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
public class Triangulo extends Figura{
    private double lado1, lado2, lado3;
    private double altura, base;

    public double getAltura() {
        return altura;
    }

    public void setAltura(double altura) {
        this.altura = altura;
    }

    public double getBase() {
        return base;
    }

    public void setBase(double base) {
        this.base = base;
    }

        public Triangulo(double l1, double l2, double l3, double unAltura, double unaBase, String unColorR, String unColorL) {
        super(unColorR, unColorL);
        setLado1(l1);
        setLado2(l2);
        setLado3(l3);
        setAltura(unAltura);
        setBase(unaBase);
    }
    
    public double getLado1() {
        return lado1;
    }

    public void setLado1(double lado1) {
        this.lado1 = lado1;
    }

    public double getLado2() {
        return lado2;
    }

    public void setLado2(double lado2) {
        this.lado2 = lado2;
    }

    public double getLado3() {
        return lado3;
    }

    public void setLado3(double lado3) {
        this.lado3 = lado3;
    }
    
    public double calcularArea() {
        return ((getAltura() + getBase())/2); 
    }

  
    public double calcularPerimetro() {
        return (getLado1() + getLado2() + getLado3());
    }
    
    public String toString(){
        String aux;
        
        aux = "area: " + calcularArea()+ " perimetro: " + calcularPerimetro();
        
        return aux;
    }
    
}
