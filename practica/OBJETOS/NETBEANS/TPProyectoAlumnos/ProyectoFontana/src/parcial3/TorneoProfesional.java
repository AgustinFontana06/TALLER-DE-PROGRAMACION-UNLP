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
public class TorneoProfesional extends Sitio {
    private Torneo [] torneo;
    private int dimL;
    private int dimF;
    
    public TorneoProfesional(String unNombreSitio, String unaDireccion, int unaCantidad){
        super(unNombreSitio, unaDireccion);
        this.dimF = unaCantidad;
        this.torneo = new Torneo[dimF];
        this.dimL = 0;
    }
    
    public boolean retonarTorneoProfesional(Torneo unTorneo){
        if(this.dimL< this.dimF){
            this.torneo[dimL] = unTorneo;
            dimL++;
            System.out.println("torneo agregado con exito");
            return true;
        } else {
            System.out.println("espacio lleno");
            return false;
        }
    }
    
    public double obtenerReocaudacionCadaTorneo(){
        double total = 0;
        for(int i = 0; i < dimL; i++){
            total += torneo[i].getMonto_premios() + torneo[i]. getMonto_recaudado();
        }
        return total;
    }
    
    public double cotizarSitio()
    {
        return (1000 * this.dimL) + obtenerReocaudacionCadaTorneo();
    }
    
    public String representacion(){
        String aux;
        
        aux = super.representacion() + cotizarSitio();
        
        return aux;
    }
    
}
