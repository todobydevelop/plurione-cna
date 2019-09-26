package sis.obj;

public class ObjAutorizacionPrestamos implements java.io.Serializable {
    private int idPrestamo;
    private long fecha;
    private int idUsuarioClienteN1;
    private int estatusPrestamoN1;
    private String motivoN1;
    
    private int idUsuarioClienteN2;
    private int estatusPrestamoN2;
    private String motivoN2;
    
    private int idUsuarioClienteN3;
    private int estatusPrestamoN3;
    private String motivoN3;

    public int getIdPrestamo() {
        return idPrestamo;
    }

    public void setIdPrestamo(int idPrestamo) {
        this.idPrestamo = idPrestamo;
    }

    public long getFecha() {
        return fecha;
    }

    public void setFecha(long fecha) {
        this.fecha = fecha;
    }

    public int getIdUsuarioClienteN1() {
        return idUsuarioClienteN1;
    }

    public void setIdUsuarioClienteN1(int idUsuarioClienteN1) {
        this.idUsuarioClienteN1 = idUsuarioClienteN1;
    }

    public int getEstatusPrestamoN1() {
        return estatusPrestamoN1;
    }

    public void setEstatusPrestamoN1(int estatusPrestamoN1) {
        this.estatusPrestamoN1 = estatusPrestamoN1;
    }

    public String getMotivoN1() {
        return motivoN1;
    }

    public void setMotivoN1(String motivoN1) {
        this.motivoN1 = motivoN1;
    }

    public int getIdUsuarioClienteN2() {
        return idUsuarioClienteN2;
    }

    public void setIdUsuarioClienteN2(int idUsuarioClienteN2) {
        this.idUsuarioClienteN2 = idUsuarioClienteN2;
    }

    public int getEstatusPrestamoN2() {
        return estatusPrestamoN2;
    }

    public void setEstatusPrestamoN2(int estatusPrestamoN2) {
        this.estatusPrestamoN2 = estatusPrestamoN2;
    }

    public String getMotivoN2() {
        return motivoN2;
    }

    public void setMotivoN2(String motivoN2) {
        this.motivoN2 = motivoN2;
    }

    public int getIdUsuarioClienteN3() {
        return idUsuarioClienteN3;
    }

    public void setIdUsuarioClienteN3(int idUsuarioClienteN3) {
        this.idUsuarioClienteN3 = idUsuarioClienteN3;
    }

    public int getEstatusPrestamoN3() {
        return estatusPrestamoN3;
    }

    public void setEstatusPrestamoN3(int estatusPrestamoN3) {
        this.estatusPrestamoN3 = estatusPrestamoN3;
    }

    public String getMotivoN3() {
        return motivoN3;
    }

    public void setMotivoN3(String motivoN3) {
        this.motivoN3 = motivoN3;
    }  
}