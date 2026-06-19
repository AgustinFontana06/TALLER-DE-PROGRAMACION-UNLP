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
public class main {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Comida c1 = new Comida("Taco Bell", "Los Angeles");
        EnvioRapido e1 = new EnvioRapido("McDonalds", "Buenos Aires", 10);
        
        e1.registrarPedidoEnvio(new Envio("Adrogue", "Temperley", 5000, 200));
        e1.registrarPedidoEnvio(new Envio("Lomas", "Capital", 8000, 1200));
        
        c1.registrarPedidoComida(6000);
        c1.registrarPedidoComida(12000);
        
        System.out.println("cotizacion de la app de envios: " + e1.calcularCotizacionComercial());
        System.out.println("cotizacion de la app de comidas: " + c1.calcularCotizacionComercial());
        
        System.out.println("\n");
        System.out.println(e1.toString());
        System.out.println(c1.toString());
    }
    
}
