package sis.obj;

public class ObjPermisosEjecutivoDeCuenta implements java.io.Serializable {

	//Empresas
	public boolean seleccionDeGrupo;
	public boolean agregarGrupo;
	public boolean modificarGrupo;
	public boolean eliminarGrupo;

	//Corporativos
	public boolean agregarCorporativo;
	public boolean modificarCorporativo;
	public boolean asignarMiembrosCorporativo;
	public boolean eliminarCorporativo;

	//Operacion
	public boolean aportar;
	public boolean calcularIntereses;
	public boolean prestamos;
	public boolean retiros;
	public boolean prepagos;
	public boolean liquidacionDeParticipantes;
	public boolean movimientosEnTransito;
	public boolean datosDeParticipantes;
	public boolean cambiosEntreEmpresas;

	//Reglas
	public boolean parametrosDeLaEmpresa;
	public boolean reglasDelFondo;
	public boolean reglasDeLosIntereses;
	public boolean reglasDeLosPrestamos;
	public boolean reglasDeLosReportes;
	public boolean parametrosAdicionales;
	//Indices
	public boolean salarioMinimoYRelacionados;
	//Reportes
	public boolean resumenDeMovimientosDeGrupos;
	public boolean resumenDeControlDeGrupos;
	public boolean resumenComercialDeGrupos;
	public boolean resumenDeEstadoDeCuenta;
	public boolean estadoDeCuentaF1;
	public boolean estadoDeCuentaF2;
	public boolean detalleDeMovientos;
	public boolean reportesIndividuales;
	//Fondos
	public boolean agregarFondo;
	public boolean modificarFondo;
	public boolean eliminarFondo;
	public boolean asignarMovimientos;
	//Usuarios
	public boolean agregarSuperUsuario;
	public boolean modificarSuperUsuario;
	public boolean eliminarSuperUsuario;

	public boolean agregarEjecutivoDeCuenta;
	public boolean modificarEjecutivoDeCuenta;
	public boolean eliminarEjecutivoDeCuenta;
	public boolean asignarEjecutivoDeCuenta;

	public boolean agregarClientesA;
	public boolean modificarClientesA;
	public boolean eliminarClientesA;
	public boolean asignarClientesA;

	public boolean agregarClientesB;
	public boolean modificarClientesB;
	public boolean eliminarClientesB;
	public boolean asignarClientesB;

	//Personales
	public boolean modificarDatosPersonales;
	//Bitacora
	public boolean accesoABitacora;
	//Ayuda


	public ObjPermisosEjecutivoDeCuenta() {
	}

}
