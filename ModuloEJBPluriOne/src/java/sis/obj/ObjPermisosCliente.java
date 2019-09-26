package sis.obj;

public class ObjPermisosCliente implements java.io.Serializable{
	//Fondo de Ahorro
	public boolean reporteResumenDeEstadoDeCuentaFA;
	public boolean reporteFiniquitoFA;
	public boolean reporteEstadoDeCuentaFA;
	public boolean reporteDetalleDeMovimientosFA;
	public boolean reportesIndividualesFA;
	//Plan de Pension
	public boolean reporteResumenDeEstadoDeCuentaPP;
	public boolean reporteFiniquitoPP;
	public boolean reporteEstadoDeCuentaPP;
	public boolean reporteDetalleDeMovimientosPP;
	public boolean reportesIndividualesPP;
	//Usuarios
	public boolean agregarUsuarios;
	public boolean crearUsuarios;
	public boolean modificarUsuarios;
	public boolean eliminarUsuarios;
	public boolean asignarPermisosUsuarios;
	//Datos Personales
	public boolean modificarDatosPersonales;

	public ObjPermisosCliente() {
	}

	public static void main(String[] args) {
		ObjPermisosCliente objpermisoscliente = new ObjPermisosCliente();
	}
}
