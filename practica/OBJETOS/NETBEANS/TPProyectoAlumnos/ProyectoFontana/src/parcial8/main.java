/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial8;
import PaqueteLectura.Lector;
/**
 *
 * @author Agus
 */
public class main {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Universidad u1 = new Universidad(1000);
        
        
        
        u1.agregarAlumno(new Alumno("Agustin", "Fontana", "12345", 10));
        u1.agregarAlumno(new Alumno("Sofia", "Martins", "67890", 10));
        
        System.out.println("Alumno 1");
        System.out.println("Ingrese un mes");
        String mes = Lector.leerString();
        System.out.println("Ingrese un año");
        int año = Lector.leerInt();
        System.out.println("Ingrese una clasificacion");
        double clasificacion = Lector.leerDouble();
        System.out.println("Ingrese una modalidad");
        String modalidad = Lector.leerString();
        
        System.out.println("Alumno 2");
        System.out.println("Ingrese un mes");
        String mes2 = Lector.leerString();
        System.out.println("Ingrese un año");
        int año2 = Lector.leerInt();
        System.out.println("Ingrese una clasificacion");
        double clasificacion2 = Lector.leerDouble();
        System.out.println("Ingrese una modalidad");
        String modalidad2 = Lector.leerString();
        
        u1.agregarExamenAlumno("12345", new Examen(mes, año, clasificacion, modalidad));
        u1.agregarExamenAlumno("67890", new Examen(mes2, año2, clasificacion2, modalidad2));

        
        Alumno alu = u1.devolverMejorPromedio();
        
        System.out.println(alu.getNombreAlumno());
        System.out.println(alu.getApellidoAlumno());
        
    }
    
}
