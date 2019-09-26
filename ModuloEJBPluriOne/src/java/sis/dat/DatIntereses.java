package sis.dat;


public class DatIntereses implements java.io.Serializable {
	public DatIntereses() {
	}

	public double getMontoParticipanteVoluntaria() {
		return montoParticipanteVoluntaria;
	}

	public double getMontoParticipante() {
		return montoParticipante;
	}

	public double getMontoEmpresa() {
		return montoEmpresa;
	}

	public String getIdParticipante() {
		return idParticipante;
	}

        public int getIdPrestamo() {
		return idPrestamo;
	}

	public double getMontoPrestamos() {
		return montoPrestamos;
	}

	public double getMontoIntRepartidosPrestamos() {
		return montoIntRepartidosPrestamos;
	}

	public double getMontoPrestamosSinRepartir() {
		return montoPrestamosSinRepartir;
	}

	public void setIdParticipante(String idParticipante) {
		this.idParticipante = idParticipante;
	}

        public void setIdPrestamo(int idPrestamo) {
		this.idPrestamo = idPrestamo;
	}

	public void setMontoEmpresa(double montoEmpresa) {
		this.montoEmpresa = montoEmpresa;
	}

	public void setMontoParticipante(double montoParticipante) {
		this.montoParticipante = montoParticipante;
	}

	public void setMontoParticipanteVoluntaria(double montoParticipanteVoluntaria) {
		this.montoParticipanteVoluntaria = montoParticipanteVoluntaria;
	}

	public void setMontoPrestamos(double montoPrestamos) {
		this.montoPrestamos = montoPrestamos;
	}

	public void setMontoIntRepartidosPrestamos(double
											   montoIntRepartidosPrestamos) {
		this.montoIntRepartidosPrestamos = montoIntRepartidosPrestamos;
	}

	public void setMontoPrestamosSinRepartir(double montoPrestamosSinRepartir) {
		this.montoPrestamosSinRepartir = montoPrestamosSinRepartir;
	}

	String idParticipante;
        int idPrestamo;
	double montoEmpresa;
	double montoParticipante;
	double montoParticipanteVoluntaria;
	double montoPrestamos;
	double montoIntRepartidosPrestamos;
	double montoPrestamosSinRepartir;
}
