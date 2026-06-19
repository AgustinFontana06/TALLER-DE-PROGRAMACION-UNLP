/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial12;

/**
 *
 * @author Agus
 */
public class EnvioRapido extends Aplicacion{
    private Envio [] envios;
    private int dimF, dimL;
    
    public EnvioRapido(String unaApp, String unaDireccion, int unaCant){
       super(unaApp, unaDireccion);
       this.envios = new Envio[unaCant];
       this.dimF = unaCant;
       this.dimL = 0;
    }
    
    public boolean registrarPedidoEnvio(Envio unEnvio){
        if(dimL < dimF){
           this.envios[dimL] = unEnvio;
           this.dimL ++;
           System.out.println("envio agregado");
           return true;
        } else {
            System.out.println("No se pudo agregar el envio");
            return false;
        }
    }
    
    public double calcularCotizacionComercial(){
       double montoTotal = 0;
       
       montoTotal = this.dimL * 400;
       
       for(int i = 0; i < dimL; i++){
           montoTotal += envios[i].obtenerRecaudado();
       }
       
       return montoTotal;
    }
}
