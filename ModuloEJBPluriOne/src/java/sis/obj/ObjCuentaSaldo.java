package sis.obj;

public class ObjCuentaSaldo implements java.io.Serializable {
	public ObjCuentaSaldo(int idCuenta, double saldo, double interesesRecibidosPorPrestamo) {
		this.idCuenta = idCuenta;
		this.saldo = saldo;
		this.interesesRecibidosPorPrestamo = interesesRecibidosPorPrestamo;
	}

	public int getIdCuenta() {
		return idCuenta;
	}

	public double getSaldo() {
		return saldo;
	}

	public double getInteresesRecibidosPorPrestamo() {
		return interesesRecibidosPorPrestamo;
	}

	public void setIdCuenta(int idCuenta) {
		this.idCuenta = idCuenta;
	}

	public void setSaldo(double saldo) {
		this.saldo = saldo;
	}

	public void setInteresesRecibidosPorPrestamo(double
												 interesesRecibidosPorPrestamo) {
		this.interesesRecibidosPorPrestamo = interesesRecibidosPorPrestamo;
	}

	private int idCuenta;
	private double saldo;
	private double interesesRecibidosPorPrestamo;
}
