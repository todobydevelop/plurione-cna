package sis.dat;

public class DatInformacionPagos implements java.io.Serializable {
    private int idPrestamo;
    private int pagos;

    public int getIdPrestamo() {
        return idPrestamo;
    }

    public void setIdPrestamo(int idPrestamo) {
        this.idPrestamo = idPrestamo;
    }

    public int getPagos() {
        return pagos;
    }

    public void setPagos(int pagos) {
        this.pagos = pagos;
    }
    
    
}
