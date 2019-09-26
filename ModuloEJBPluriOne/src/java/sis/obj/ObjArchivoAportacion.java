/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.obj;

/**
 *
 * @author Cesar
 */
public class ObjArchivoAportacion implements java.io.Serializable {
    private int idArchivo;
    private String nombreArchivo;
    private int numRegistros;
    private int idGrupo;
    private int estatus;
    private long fechaAplicacion;
    private int tipoArchivo;
    private double sumaTotal;
  
    public int getTipoArchivo() {
        return tipoArchivo;
    }

    public void setTipoArchivo(int tipoArchivo) {
        this.tipoArchivo = tipoArchivo;
    }

    public double getSumaTotal() {
        return sumaTotal;
    }

    public void setSumaTotal(double sumaTotal) {
        this.sumaTotal = sumaTotal;
    }

   
   
    
    

    public int getIdArchivo() {
        return idArchivo;
    }

    public void setIdArchivo(int idArchivo) {
        this.idArchivo = idArchivo;
    }

    public String getNombreArchivo() {
        return nombreArchivo;
    }

    public void setNombreArchivo(String nombreArchivo) {
        this.nombreArchivo = nombreArchivo;
    }

    public int getNumRegistros() {
        return numRegistros;
    }

    public void setNumRegistros(int numRegistros) {
        this.numRegistros = numRegistros;
    }

    public int getIdGrupo() {
        return idGrupo;
    }

    public void setIdGrupo(int idGrupo) {
        this.idGrupo = idGrupo;
    }

    public int getEstatus() {
        return estatus;
    }

    public void setEstatus(int estatus) {
        this.estatus = estatus;
    }

    public long getFechaAplicacion() {
        return fechaAplicacion;
    }

    public void setFechaAplicacion(long fechaAplicacion) {
        this.fechaAplicacion = fechaAplicacion;
    }
    
    
}
