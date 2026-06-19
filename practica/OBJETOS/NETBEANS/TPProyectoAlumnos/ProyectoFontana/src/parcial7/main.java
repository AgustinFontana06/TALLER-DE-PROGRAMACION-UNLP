/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial7;

/**
 *
 * @author Agus
 */
public class main {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Funcion f1 = new Funcion("Hamlet", "18/08/2025", 20, 5, 5);
        
        f1.ocuparButaca(1, 2);
        f1.ocuparButaca(4, 1);
        f1.desocuparButacas(4);

        System.out.println(f1.representacionButaca(2));
        System.out.println(f1.representacionFuncion());
    }
    
}
