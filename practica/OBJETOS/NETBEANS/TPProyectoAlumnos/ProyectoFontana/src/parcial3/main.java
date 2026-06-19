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
public class main {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        TorneoAmateur ta = new TorneoAmateur("ajedrez1", "si");
        TorneoProfesional tp = new TorneoProfesional("ajedrez1", "no", 10);
        
        tp.retonarTorneoProfesional(new Torneo("torneo 1", "noviembre", 30000, 100));
        tp.retonarTorneoProfesional(new Torneo("torneo 2", "agosto", 450000, 1500));
        tp.retonarTorneoProfesional(new Torneo("torneo 3", "febrero", 100000, 3000));
        
        ta.cotizarSitio();
        tp.cotizarSitio();
        
        ta.registrarTorneoAmateur(5000);
        
        System.out.println(ta.representacion());
        System.out.println(tp.representacion());
    }
    
}
