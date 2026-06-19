/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema5.ejercicio1;

/**
 *
 * @author Agus
 */
public class Subsidio {
   private double montoPedido;
   private String motivo;
   private boolean otorgado;
   
   public Subsidio(double unMonto, String unMotivo){
       this.montoPedido = unMonto;
       this.motivo = unMotivo;
       this.otorgado = false;
   }
   
   public double getMonto(){
       return montoPedido;
   }
   
   public boolean getOtorgacion(){
       return otorgado;
   }
   
   public void otorgar(){
       this.otorgado = true;
   }
   
   
}
