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
public class Supermercado {
    private String nombreSupermercado;
    private String direccion;
    Producto[][] producto;
    private int g, e;
    private int cantidad;
    private int dimLF, dimLC;
    
    
    public String getNombreSupermercado() {
        return nombreSupermercado;
    }

    public String getDireccion() {
        return direccion;
    }
    
    
    public Supermercado(String unNombre, String unaDireccion, int gondolasG, int estantesPorGondola){
        this.nombreSupermercado = unNombre;
        this.direccion = unaDireccion;
        this.producto = new Producto[gondolasG][estantesPorGondola];
        this.g = gondolasG;
        this.e = estantesPorGondola;
        this.cantidad = 0;
        this.dimLF = 0;
        this.dimLC = 0;
    }
    
    public void registrarProducto(Producto unProducto){
        boolean agregado = false;
        
        for(int i = 0; i < g && !agregado; i++){
            for(int j = 0; j < e && !agregado; j++){
                if(producto[i][j] == null){
                    producto[i][j] = unProducto;
                    agregado = true;
                    dimLC ++;
                }
                if(dimLC > e){
                    dimLC = 0;
                }
            }
            dimLF++;
        }
        
        
        //3 x 5
        //12
        //filas = 12 / 5
        //columnas = 12 mod 3
        
    }
    
    public int obtenerGondola(){
        int contador = 0;
        int max = -999;
        int pos = 0;
        
        for(int i = 0; i < g; i++){
            for(int j = 0; j < e; j++){
                if(producto[i][j] != null){
                    contador = producto[i][j].getCantidaUnidadesExhibidas();
                }
            }
            if(contador > max){
                max = contador;
             pos = i;
            }
        contador = 0;
        }
        
        return pos;
    }
    
    public String listarProductos(int numero){
       String aux = "";
        
       for(int i = 0; i < e; i++){
           if(producto[numero][i].getMarca() == "si"){
               aux += "Producto: " + producto[numero][i].getNombre() + producto[numero][i].getMarca() + producto[numero][i].getCantidaUnidadesExhibidas() + producto[numero][i].getPrecioUnitario();
               aux = "\n";
           }
       }
       
       return aux;
    }
    
    public String obtenerString(){
        String aux;
        
        aux = "Supermercado: " + getNombreSupermercado() + "Dierccion: " + getDireccion();
        
        for(int i = 0; i < g; i++){
            aux+= "\n";
            aux+= "Gondola numero: " + (i+1);
            for(int j = 0; j < e; j++){
                aux+= "\n";
                aux+= "Estante numero: " + (j+1);
                aux+= "codigo" + producto[i][j].getCodigo() + "marca" + producto[i][j].getMarca() + "cantidad unidades exhibidas" + producto[i][j].getCantidaUnidadesExhibidas() + "precio por unidad" + producto[i][j].getPrecioUnitario();
            }
            aux += "\n";
        }
        
        return aux;
    }
}
