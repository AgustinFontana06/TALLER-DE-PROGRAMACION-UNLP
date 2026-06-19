/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial3;

/**
 *
 * @author Agus
 */
public class TorneoAmateur extends Sitio {
    private int cantTorneosJugados;
    private int cantClicks;
    
    public TorneoAmateur(String unNombreSitio, String unaDireccion){
        super(unNombreSitio, unaDireccion);
        this.cantTorneosJugados = 0;
        this.cantClicks = 0;
    }
    
    public double cotizarSitio()
    {
        return (10 * this.cantClicks) + (50 * getCantUsuarios());
    }
    
    public void registrarTorneoAmateur(int unaCantClicks){
        this.cantClicks += unaCantClicks;
        this.cantTorneosJugados ++;
    }
    
    public String representacion(){
        String aux;
        
        aux = super.representacion() + cotizarSitio();
        
        return aux;
    }
}
