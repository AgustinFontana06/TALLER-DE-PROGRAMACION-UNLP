/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial9;

/**
 *
 * @author Agus
 */
public class main {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
         Basico b1 = new Basico("curso A", 3500, new Fecha("marzo", 14, 2006), 10);
         Avanzado a1 = new Avanzado("curso B", 7500, new Fecha("noviembre", 14, 2010), 10, "hola esta es una descripcion");
         
         b1.agregarAlumno(new Alumno ("Agustin", 20));
         b1.agregarAlumno(new Alumno ("Sofia", 30));
         a1.agregarAlumno(new Alumno ("maxi", 40));
         a1.agregarAlumno(new Alumno ("Yoel", 50));
         
         
         
         System.out.println("\n");
         
         b1.actualizarRendimiento("Agustin", 10);
         b1.actualizarRendimiento("Sofia", 8);
         
         System.out.println("\n");
         
         
         a1.actualizarRendimiento("maxi", 8);
         a1.actualizarRendimiento("Yoel", 7);
         
         System.out.println("\n");
         
         System.out.println(b1.toString());
         
         System.out.println("\n");
         
         
         System.out.println(a1.toString());
    }
    
}
