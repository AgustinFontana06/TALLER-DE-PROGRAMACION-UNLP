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
public class Funcion {
    private String titulo;
    private String fecha;
    private int hora;
    private Butaca [][] butaca;
    private int filas, butacasPorFila;
    private int cantidad;
    
    public Funcion(String unTitulo, String unaFecha, int unaHora, int N, int M){
        this.titulo = unTitulo;
        this.fecha = unaFecha;
        this.hora = unaHora;
        this.butaca = new Butaca[N][M];
        this.filas = N;
        this.butacasPorFila = M;
        this.cantidad = 0;
        
        for (int i = 0; i < N; i++) {
            for (int j = 0; j < M; j++) {
                this.butaca[i][j] = new Butaca(i + 1, j + 1);
         }
    }
    }    
    
    public double ocuparButaca(int B, int F){
        butaca[F-1][B-1].setEstado(true);
        cantidad++;
        return butaca[F-1][B-1].getPrecio();
    }
    
    public void desocuparButacas(int F){
        for(int i = 0; i < butacasPorFila; i++){
            butaca[F-1][i].setEstado(false);
        }
    }
    
    public String representacionButaca(int B){
        String aux = "";
        
        for(int i = 0;i < filas; i++){
            if(butaca[i][B] != null){
                aux += "Butaca numero " + B + " de la fila: " + (i+1);
                aux += "descriptor: " + butaca[i][B-1].getDescriptor() + "\n" +
                        "precio: " + butaca[i][B-1].getPrecio() + "\n" +
                        "estado: " + butaca[i][B-1].isEstado() + "\n";
            }
        }
        
        return aux;
    }
    
    public String obtenerDatos(){
        String aux = "";
        
        for(int i = 0; i < filas; i++){
                   aux += "fila nro: " + (i+1) + "\n";
                   for(int j = 0; j < butacasPorFila; j++){
                       aux += "butaca nro: " + (j+1) + "\n";
                       aux += "descriptor: " + butaca[i][j].getDescriptor() + "\n" +
                               "precio: " + butaca[i][j].getPrecio() + "\n" +
                               "estado: " + butaca[i][j].isEstado() + "\n";
                   }
               }
        
        return aux;
    }
    
    public String representacionFuncion(){
        String aux;
        
        aux = "titulo: " + getTitulo() + "fecha: " + getFecha() + "hora: " + getHora() + "representacion de butacas: " + "\n" + obtenerDatos();
                
               
        
        return aux;
    }

    public String getTitulo() {
        return titulo;
    }

    public String getFecha() {
        return fecha;
    }

    public int getHora() {
        return hora;
    }
}
