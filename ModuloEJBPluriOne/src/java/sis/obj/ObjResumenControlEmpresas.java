package sis.obj;

public class ObjResumenControlEmpresas implements java.io.Serializable{
    private String analista = "";
    private String promotor = "";
    private String sucursal = "";
    private int contratoMonex;
    private String nombreEmpresa = "";
    private String observaciones = "";
    private String contactoDeEmpresa = "";
    private String correoElectronico = "";
    private String telefono = "";
    private String cartaCompromiso = "";
    private String cartaRecursos = "";
    private String cartaISR = "";
    private String estatutos = "";
    private String layout = "";
    private String logo = "";
    private String liquidado = "";
    private String renovado = "";
    private long fechaInicioFondo;
    private long fechaFinFondo;

    public ObjResumenControlEmpresas() {
    }

    public void setPromotor(String promotor) {
        this.promotor = promotor;
    }

    public void setSucursal(String sucursal) {
        this.sucursal = sucursal;
    }

    public void setContratoMonex(int contratoMonex) {
        this.contratoMonex = contratoMonex;
    }

    public void setNombreEmpresa(String nombreEmpresa) {
        this.nombreEmpresa = nombreEmpresa;
    }

    public void setObservaciones(String observaciones) {
        this.observaciones = observaciones;
    }

    public void setContactoDeEmpresa(String contactoDeEmpresa) {
        this.contactoDeEmpresa = contactoDeEmpresa;
    }

    public void setCorreoElectronico(String correoElectronico) {
        this.correoElectronico = correoElectronico;
    }

    public void setTelefono(String telefono) {
        this.telefono = telefono;
    }

    public void setCartaCompromiso(String cartaCompromiso) {
        this.cartaCompromiso = cartaCompromiso;
    }

    public void setCartaRecursos(String cartaRecursos) {
        this.cartaRecursos = cartaRecursos;
    }

    public void setCartaISR(String cartaISR) {
        this.cartaISR = cartaISR;
    }

    public void setEstatutos(String estatutos) {
        this.estatutos = estatutos;
    }

    public void setLayout(String layout) {
        this.layout = layout;
    }

    public void setLogo(String logo) {
        this.logo = logo;
    }

    public void setLiquidado(String liquidado) {
        this.liquidado = liquidado;
    }

    public void setRenovado(String renovado) {
        this.renovado = renovado;
    }

    public void setFechaInicioFondo(long fechaInicioFondo) {
        this.fechaInicioFondo = fechaInicioFondo;
    }

    public void setFechaFinFondo(long fechaFinFondo) {
        this.fechaFinFondo = fechaFinFondo;
    }

    public void setAnalista(String analista) {
        this.analista = analista;
    }


    public String getPromotor() {
        return promotor;
    }

    public String getSucursal() {
        return sucursal;
    }

    public int getContratoMonex() {
        return contratoMonex;
    }

    public String getNombreEmpresa() {
        return nombreEmpresa;
    }

    public String getObservaciones() {
        return observaciones;
    }

    public String getContactoDeEmpresa() {
        return contactoDeEmpresa;
    }

    public String getCorreoElectronico() {
        return correoElectronico;
    }

    public String getTelefono() {
        return telefono;
    }

    public String getCartaCompromiso() {
        return cartaCompromiso;
    }

    public String getCartaRecursos() {
        return cartaRecursos;
    }

    public String getCartaISR() {
        return cartaISR;
    }

    public String getEstatutos() {
        return estatutos;
    }

    public String getLayout() {
        return layout;
    }

    public String getLogo() {
        return logo;
    }

    public String getRenovado() {
        return renovado;
    }

    public String getLiquidado() {
        return liquidado;
    }

    public long getFechaInicioFondo() {
        return fechaInicioFondo;
    }

    public long getFechaFinFondo() {
        return fechaFinFondo;
    }

    public String getAnalista() {
        return analista;
    }
}
