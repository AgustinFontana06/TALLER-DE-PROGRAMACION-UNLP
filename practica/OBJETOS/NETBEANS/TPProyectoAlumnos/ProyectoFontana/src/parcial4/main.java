/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcial4;

/**
 *
 * @author Agus
 */
public class main {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Supermercado s1 = new Supermercado("coto", "lavalle 1034", 4, 4);
        
          s1.registrarProducto(new Producto(123, "bicicelta", "si", 1, 500));
          s1.registrarProducto(new Producto(456, "pepitos", "talvez", 2, 1300));
          s1.registrarProducto(new Producto(789, "aceitunas", "nose", 3, 2000));
          s1.registrarProducto(new Producto(479, "aceitunas", "nose", 4, 4029));
          s1.registrarProducto(new Producto(123, "bicicelta", "si", 5, 500));
          s1.registrarProducto(new Producto(456, "pepitos", "talvez", 6, 1300));
          s1.registrarProducto(new Producto(789, "aceitunas", "nose", 7, 2000));
          s1.registrarProducto(new Producto(479, "aceitunas", "nose", 8, 4029));
          s1.registrarProducto(new Producto(123, "bicicelta", "si", 9, 500));
          s1.registrarProducto(new Producto(456, "pepitos", "talvez", 10, 1300));
          s1.registrarProducto(new Producto(789, "aceitunas", "nose", 11, 2000));
          s1.registrarProducto(new Producto(479, "aceitunas", "nose", 12, 4029));
          s1.registrarProducto(new Producto(123, "bicicelta", "si", 13, 500));
          s1.registrarProducto(new Producto(456, "pepitos", "talvez", 14, 1300));
          s1.registrarProducto(new Producto(789, "aceitunas", "nose", 15, 2000));
          s1.registrarProducto(new Producto(479, "aceitunas", "nose", 16, 4029));

        
        System.out.println(s1.listarProductos(0));
        System.out.println("numero de gondola: " + s1.obtenerGondola());
        System.out.println(s1.obtenerString());
        
    }
    
}
