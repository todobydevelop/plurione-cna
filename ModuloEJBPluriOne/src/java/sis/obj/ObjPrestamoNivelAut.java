/*
    Autor: Jose Antonio Hernandez
    Descripcion: objeto que sirve para mostrar, lainformcion de los prestamos
                   con nivel de autorizaciones.
 */
package sis.obj;


public class ObjPrestamoNivelAut implements java.io.Serializable {
    
    private String claveParticipante;
    private int idprestamo;
    private String idTipoPrestamo;
    private int idUsuarioN1;
    private String motivo_N1;
    private int idUsuarioN2;
    private String motivo_N2;
    private int idUsuarioN3;
    private String motivo_N3;
    private long fechaSolicitud;

    public String getClaveParticipante() {
        return claveParticipante;
    }

    public void setClaveParticipante(String claveParticipante) {
        this.claveParticipante = claveParticipante;
    }

    public int getIdprestamo() {
        return idprestamo;
    }

    public void setIdprestamo(int idprestamo) {
        this.idprestamo = idprestamo;
    }

    public String getIdTipoPrestamo() {
        return idTipoPrestamo;
    }

    public void setIdTipoPrestamo(String idTipoPrestamo) {
        this.idTipoPrestamo = idTipoPrestamo;
    }

    public int getIdUsuarioN1() {
        return idUsuarioN1;
    }

    public void setIdUsuarioN1(int idUsuarioN1) {
        this.idUsuarioN1 = idUsuarioN1;
    }

    public String getMotivo_N1() {
        return motivo_N1;
    }

    public void setMotivo_N1(String motivo_N1) {
        this.motivo_N1 = motivo_N1;
    }

    public int getIdUsuarioN2() {
        return idUsuarioN2;
    }

    public void setIdUsuarioN2(int idUsuarioN2) {
        this.idUsuarioN2 = idUsuarioN2;
    }

    public String getMotivo_N2() {
        return motivo_N2;
    }

    public void setMotivo_N2(String motivo_N2) {
        this.motivo_N2 = motivo_N2;
    }

    public int getIdUsuarioN3() {
        return idUsuarioN3;
    }

    public void setIdUsuarioN3(int idUsuarioN3) {
        this.idUsuarioN3 = idUsuarioN3;
    }

    public String getMotivo_N3() {
        return motivo_N3;
    }

    public void setMotivo_N3(String motivo_N3) {
        this.motivo_N3 = motivo_N3;
    }

    public long getFechaSolicitud() {
        return fechaSolicitud;
    }

    public void setFechaSolicitud(long fechaSolicitud) {
        this.fechaSolicitud = fechaSolicitud;
    }
    
}
