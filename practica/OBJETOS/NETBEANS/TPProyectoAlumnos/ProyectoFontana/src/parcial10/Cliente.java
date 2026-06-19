/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial10;

/**
 *
 * @author Agus
 */
public class Cliente {
    private int dni;
    private String nombreCliente;
    private int telefono;
    private String localidad;
    private boolean seguro;
    
    public Cliente(int unDni, String unNombre, int unTelefono, String unLocalidad, boolean unSeguro){
        this.dni = unDni;
        this.nombreCliente = unNombre;
        this.telefono = unTelefono;
        this.localidad = unLocalidad;
        this.seguro = unSeguro;
    }

    public int getDni() {
        return dni;
    }

    public String getNombreCliente() {
        return nombreCliente;
    }

    public int getTelefono() {
        return telefono;
    }

    public String getLocalidad() {
        return localidad;
    }

    public boolean isSeguro() {
        return seguro;
    }
    
    public String obtenerDatos(){
        String mensaje;
        
        mensaje = "dni: " + getDni() + "\n" +
                  "nombre: " + getNombreCliente() + "\n" +
                  "telefono: " + getTelefono() + "\n" +
                  "asegurado: " + isSeguro() + "\n";
        
        return mensaje;
    }
}
