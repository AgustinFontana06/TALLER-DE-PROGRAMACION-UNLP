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
public class Empresa {
    private String nombreEmpresa;
    private String direccion;
    private double costoPorMes;
    Cliente clientes [][];
    private int sectores, bauleras; //dimF
    private int dimL;
    
    public Empresa(String unNombre, String unDireccion, double unCosto, int S, int B){
        this.nombreEmpresa = unNombre;
        this.direccion = unDireccion;
        this.costoPorMes = unCosto;
        this.clientes = new Cliente [S][B];
        this.sectores = S;
        this.bauleras = B;
        this.dimL = 0;
    }
    
    public void agregarCliente(Cliente unCliente){
        int S = dimL / bauleras;
        int B = dimL  % bauleras;
        this.clientes[S][B] = unCliente;
        this.dimL ++;
        System.out.println("cliente agregado en el sector: " + (S+1) + " y en la baulera: " + (B+1));
    }
    
    public String buscarClientes(int X){
        String aux = "";

        for(int i = 0; i < bauleras; i++){
            if((clientes[X-1][i] != null) && (clientes[X-1][i].getLocalidad() == "Los Hornos")){
                aux += "Cliente numero de la posicion:" + X + (i+1);  
                aux += clientes[X-1][i].obtenerDatos();
                aux += "\n";
            }
        }
        
        return aux;
    }
    

    
    public int obtenerNumeroSector() {
    int[] contadorPorSector = new int[sectores];

    for (int i = 0; i < dimL; i++) {
        int S = i / bauleras;
        int B = i % bauleras;

        if (clientes[S][B] != null && clientes[S][B].isSeguro()) {
            contadorPorSector[S]++;
        }
    }

    int numSector = 0;
    int max = -1;

    for (int j = 0; j < sectores; j++) {
        if (contadorPorSector[j] > max) {
            max = contadorPorSector[j];
            numSector = j + 1;
        }
    }

    return numSector;
}

    
    public String representacionString(){
        String mensaje;
        
        mensaje = "Empresa:" + getNombreEmpresa() + "" + getDireccion() + "" + getCostoPorMes() + "\n";

        
        for(int i = 0; i < dimL; i++){
            int S = i / bauleras;
            int B = i % bauleras;
            mensaje += "Sector numero: " + (S+1) + "\n";
            mensaje += "Baulera numero: " + (B+1) + "\n";
            mensaje += "dni" + clientes[S][B].getDni() + "nombre" + clientes[S][B].getNombreCliente() + "telefono" + clientes[S][B].getTelefono() +
                        "localidad" + clientes[S][B].getLocalidad() + "seguro:" + clientes[S][B].isSeguro();
            mensaje += "\n";
        }
        
        return mensaje;
    }

    public String getNombreEmpresa() {
        return nombreEmpresa;
    }

    public String getDireccion() {
        return direccion;
    }

    public double getCostoPorMes() {
        return costoPorMes;
    }
    
}
