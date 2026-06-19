/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial4;

/**
 *
 * @author Agus
 */
public class Producto {
    private int codigo;
    private String nombre;
    private String marca;
    private int cantidaUnidadesExhibidas;
    private double precioUnitario;
    
    public Producto(int unCodigo, String unNombre, String unaMarca, int unaCantidad, double unPrecio){
        this.codigo = unCodigo;
        this.nombre = unNombre;
        this.marca = unaMarca;
        this.cantidaUnidadesExhibidas = unaCantidad;
        this.precioUnitario = unPrecio;
    }

    public String getMarca() {
        return marca;
    }

    public int getCodigo() {
        return codigo;
    }

    public String getNombre() {
        return nombre;
    }

    public int getCantidaUnidadesExhibidas() {
        return cantidaUnidadesExhibidas;
    }

    public double getPrecioUnitario() {
        return precioUnitario;
    }
}   
