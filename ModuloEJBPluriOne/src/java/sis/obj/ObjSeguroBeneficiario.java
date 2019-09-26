package sis.obj;

public class ObjSeguroBeneficiario implements java.io.Serializable {

	private int idCuenta;
	private int idParticipante;
	private int tipoDeRegistro;
	private int tipo;
	private int edad;
	private String aseguradora;
	private String descripcion;
	private String poliza;
	private String formaDePago;
	private double monto;
	private long inicioVigencia;
	private long finVigencia;

	public ObjSeguroBeneficiario() {
	}

	//metodos set
	public void setTipoDeRegistro(int tipoDeRegistro){
		this.tipoDeRegistro = tipoDeRegistro;
	}

	public void setTipo(int tipo){
		this.tipo = tipo;
	}

	public void setAseguradora(String aseguradora){
		this.aseguradora = aseguradora;
	}

	public void setPoliza(String poliza){
		this.poliza = poliza;
	}

	public void setMonto(double monto){
		this.monto = monto;
	}

	public void setDescripcion(String descripcion) {
		this.descripcion = descripcion;
	}

	public void setEdad(int edad) {
		this.edad = edad;
	}

	public void setIdCuenta(int idCuenta) {
		this.idCuenta = idCuenta;
	}

	public void setIdParticipante(int idParticipante) {
		this.idParticipante = idParticipante;
	}

	public void setFormaDePago(String formaDePago) {
		this.formaDePago = formaDePago;
	}

	public void setFinVigencia(long finVigencia) {
		this.finVigencia = finVigencia;
	}

	public void setInicioVigencia(long inicioVigencia) {
		this.inicioVigencia = inicioVigencia;
	}


	//metodos get
public int getTipoDeRegistro(){
	return tipoDeRegistro;
}

public int getTipo(){
	return tipo;
}

public String getAseguradora(){
	return aseguradora;
}

public String getPoliza(){
	return poliza;
}

public double getMonto(){
	return monto;
}

	public String getDescripcion() {
		return descripcion;
	}

	public int getEdad() {
		return edad;
	}

	public int getIdCuenta() {
		return idCuenta;
	}

	public int getIdParticipante() {
		return idParticipante;
	}

	public String getFormaDePago() {
		return formaDePago;
	}

	public long getFinVigencia() {
		return finVigencia;
	}

	public long getInicioVigencia() {
		return inicioVigencia;
	}

}
