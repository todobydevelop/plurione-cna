package sis.neg;

import java.sql.*;
import java.util.*;
import sis.obj.ObjBitacora;
import java.rmi.RemoteException;
import sis.obj.ObjBitacoraDescripcion;
import sis.obj.ObjBitacoraArchivos;
import javax.naming.NamingException;


public class NegBitacora {

	public NegBitacora() {
	}

	public static boolean insertaBitacora(int idUsuario, int tipoMovimiento, int tipoUsuario, int idGrupo, long hora, String plan) throws
		RemoteException {
		int idBitacora = 0;
		try {
			ObjBitacora objBitacora = new ObjBitacora();
			objBitacora.setIdUsuario(idUsuario);
			objBitacora.setHora(hora);
			objBitacora.setTipoMovimiento(tipoMovimiento);
			objBitacora.setTipoUsuario(tipoUsuario);
			objBitacora.setIdGrupo(idGrupo);
			objBitacora.setPlan(plan);
			idBitacora = new sis.ejb.AccesoEJB().inicializaEjbBitacora().insertaBitacora(objBitacora);
		}  catch (Exception ex) {
		}
		if (idBitacora == 0)
			return false;
		else
			return true;
	}

	public static boolean insertaBitacora(int idUsuario, int tipoMovimiento, int tipoUsuario, int idGrupo, long hora, double monto, String descripcion, long horaInicioCliente, long horaInicioReal,String plan) throws
		RemoteException, NamingException {
		int idBitacora=0;
		boolean exito1 = false;
		try {
			ObjBitacora objBitacora = new ObjBitacora();
			objBitacora.setIdUsuario(idUsuario);
			objBitacora.setHora(hora);
			objBitacora.setTipoMovimiento(tipoMovimiento);
			objBitacora.setTipoUsuario(tipoUsuario);
			objBitacora.setIdGrupo(idGrupo);
			objBitacora.setPlan(plan);

			idBitacora = new sis.ejb.AccesoEJB().inicializaEjbBitacora().insertaBitacora(objBitacora);

			ObjBitacoraDescripcion objBitacoraDescripcion = new ObjBitacoraDescripcion();
			objBitacoraDescripcion.setIdBitacora(idBitacora);
			objBitacoraDescripcion.setMonto(monto);
			objBitacoraDescripcion.setDescripcion(descripcion);
			objBitacoraDescripcion.setHoraInicioCliente(horaInicioCliente);
			objBitacoraDescripcion.setHoraInicioReal(horaInicioReal);

			exito1 = new sis.ejb.AccesoEJB().inicializaEjbBitacoraDescripcion().insertaBitacoraDescripcion(objBitacoraDescripcion);

		} catch (SQLException ex) {
		}
		return exito1;
	}

	public static boolean insertaBitacora(int idUsuario, int tipoMovimiento, int tipoUsuario, int idGrupo, long hora, double monto, String descripcion, long horaInicioCliente, long horaInicioReal, String nombreDeArchivo, byte[] archivoEnBytes,String plan) throws
		RemoteException, NamingException {
		int idBitacora=0;
		boolean exito1 = false;
		boolean exito2 = false;
		try {

			ObjBitacora objBitacora = new ObjBitacora();
			objBitacora.setIdUsuario(idUsuario);
			objBitacora.setHora(hora);
			objBitacora.setTipoMovimiento(tipoMovimiento);
			objBitacora.setTipoUsuario(tipoUsuario);
			objBitacora.setIdGrupo(idGrupo);
			objBitacora.setPlan(plan);
			idBitacora = new sis.ejb.AccesoEJB().inicializaEjbBitacora().insertaBitacora(objBitacora);

			if(idBitacora==0) return false;


			ObjBitacoraDescripcion objBitacoraDescripcion = new ObjBitacoraDescripcion();
			objBitacoraDescripcion.setIdBitacora(idBitacora);
			objBitacoraDescripcion.setMonto(monto);
			objBitacoraDescripcion.setDescripcion(descripcion);
			objBitacoraDescripcion.setHoraInicioCliente(horaInicioCliente);
			objBitacoraDescripcion.setHoraInicioReal(horaInicioReal);

			exito1 = new sis.ejb.AccesoEJB().inicializaEjbBitacoraDescripcion().insertaBitacoraDescripcion(objBitacoraDescripcion);

			ObjBitacoraArchivos objBitacoraArchivos = new ObjBitacoraArchivos();
			objBitacoraArchivos.setIdBitacora(idBitacora);
			objBitacoraArchivos.setNombreArchivo(nombreDeArchivo);
			objBitacoraArchivos.setArchivo(archivoEnBytes);

			exito2 = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos().insertaBitacoraArchivos (objBitacoraArchivos);
		} catch (SQLException ex) {
		}
		return exito1 & exito2;
	}

	public Map obtenerTiposMovimiento() {
		Map tipoMovimiento = new HashMap();
		tipoMovimiento.put(new Integer(1), "Acceso al Sistema ");
		tipoMovimiento.put(new Integer(2), "Empresas. Agregar una Empresa");
		tipoMovimiento.put(new Integer(3), "Empresas. Modificar una Empresa");
		tipoMovimiento.put(new Integer(4), "  Empresas. Eliminar una Empresa");
		tipoMovimiento.put(new Integer(5), " Operacion. Aportacion realizada");
		tipoMovimiento.put(new Integer(6),
						   " Operacion. Dispersion de Intereses Diaria");
		tipoMovimiento.put(new Integer(7),
						   " Operacion. Dispersion de Intereses de Aportacion por Archivo");
		tipoMovimiento.put(new Integer(8),
						   " Operacion. Dispersion de Intereses de Prestamo por Archivo");
		tipoMovimiento.put(new Integer(9), " Operacion. Solicitar Prestamo");
		tipoMovimiento.put(new Integer(10),
						   " Operacion. Solicitar Prestamo CSV");
		tipoMovimiento.put(new Integer(11),
						   " Operacion. Verificacion de solicitud de prestamo");
		tipoMovimiento.put(new Integer(12), " Reportes. Estado de cuenta");
		tipoMovimiento.put(new Integer(13),
						   " Reportes. Estado de cuenta General");
		tipoMovimiento.put(new Integer(14), " Reportes. Reportes Individuales");
		tipoMovimiento.put(new Integer(15),
						   " Indices y valores. Modificar parametros");
		tipoMovimiento.put(new Integer(16), " Fondos. Agregar Fondo");
		tipoMovimiento.put(new Integer(17), " Fondos. Modificar Fondo");
		tipoMovimiento.put(new Integer(18), " Fondos. Eliminar Fondo");
		tipoMovimiento.put(new Integer(19),
						   " Fondos. Asignacion de Movimientos a Fondo");
		tipoMovimiento.put(new Integer(20),
						   " Usuarios. Creacion de un Superusuario");
		tipoMovimiento.put(new Integer(21),
						   " Usuarios. Modificacion de un Superusuario");
		tipoMovimiento.put(new Integer(22),
						   " Usuarios. Eliminacion de un Superusuario");
		tipoMovimiento.put(new Integer(23),
						   " Usuarios. Creacion de un Ejecutivo de Cuenta");
		tipoMovimiento.put(new Integer(24),
						   " Usuarios. Modificacion de un Ejecutivo de Cuenta");
		tipoMovimiento.put(new Integer(25),
						   " Usuarios. Eliminacion de un Ejecutivo de Cuenta");
		tipoMovimiento.put(new Integer(26),
						   " Usuarios. Asignacion de permisos a un Ejecutivo de Cuenta");
		tipoMovimiento.put(new Integer(27),
						   " Usuarios. Creacion de un Cliente tipo A");
		tipoMovimiento.put(new Integer(28),
						   " Usuarios. Modificacion de un Cliente tipo A");
		tipoMovimiento.put(new Integer(29),
						   " Usuarios. Eliminacion de un Cliente tipo A");
		tipoMovimiento.put(new Integer(30),
						   " Usuarios. Asignacion de permisos a un Cliente tipo A");
		tipoMovimiento.put(new Integer(31),
						   " Usuarios. Creacion de un Cliente tipo B");
		tipoMovimiento.put(new Integer(32),
						   " Usuarios. Modificacion de un Cliente tipo B");
		tipoMovimiento.put(new Integer(33),
						   " Usuarios. Eliminacion de un Cliente tipo B");
		tipoMovimiento.put(new Integer(34),
						   " Usuarios. Asignacion de permisos a un Cliente tipo B");
		tipoMovimiento.put(new Integer(35), " Modificacion de datos personales");
		tipoMovimiento.put(new Integer(36),
						   " Operacion. Liquidacion de Participantes");
		tipoMovimiento.put(new Integer(37),
						   " Operacion. Liberar Movimientos en Transito");
		tipoMovimiento.put(new Integer(38),
						   " Reglas. Modificacion de Reglas del Plan");
		tipoMovimiento.put(new Integer(39),
						   " Reglas. Modificacion de Reglas de los Intereses");
		tipoMovimiento.put(new Integer(40), " Corporativo. Agregar");
		tipoMovimiento.put(new Integer(41), " Corporativo. Modificar");
		tipoMovimiento.put(new Integer(42), " Corporativo. Modificar Miembros");
		tipoMovimiento.put(new Integer(43), " Corporativo. Eliminar");
		tipoMovimiento.put(new Integer(44),
						   " Reglas. Modificacion de Reglas del Fondo");
		tipoMovimiento.put(new Integer(45), " Reglas. Definicion de Valores");
		tipoMovimiento.put(new Integer(46), " Reglas. Definicion de Prestamos");
		tipoMovimiento.put(new Integer(47),
						   " Consulta. Reporte Resumen de Empresas FA");
		tipoMovimiento.put(new Integer(48),
						   " Consulta. Reporte Resumen de Empresas PP");
		tipoMovimiento.put(new Integer(49),
						   " Consulta. Reporte Resumen de Control de Empresas  FA");
		tipoMovimiento.put(new Integer(50),
						   " Consulta. Reporte Resumen de Control de  Empresas  PP");
		tipoMovimiento.put(new Integer(51),
						   " Consulta. Reporte Resumen Comercial de Empresas FA");
		tipoMovimiento.put(new Integer(52),
						   " Consulta. Reporte Resumen Comercial de Empresas PP");
		tipoMovimiento.put(new Integer(53),
						   " Reglas. Definicion de Otros Parametros");
		tipoMovimiento.put(new Integer(54),
						   " Consulta. Resumen Estado de Cuenta Participante PP");
		tipoMovimiento.put(new Integer(55),
						   " Consulta. Estado de Cuenta Participante PP");
		tipoMovimiento.put(new Integer(56),
						   " Consulta. Detalle de Movimientos Participante PP");
		tipoMovimiento.put(new Integer(57),
						   " Consulta. Resumen Estado de Cuenta Participante FA");
		tipoMovimiento.put(new Integer(58),
						   " Consulta. Estado de Cuenta Participante FA");
		tipoMovimiento.put(new Integer(59),
						   " Consulta. Detalle de Movimientos Participante FA");
		tipoMovimiento.put(new Integer(60),
						   " Consulta. Estado de Cuenta Empresa Resumen Pensiones");
		tipoMovimiento.put(new Integer(61),
						   " Consulta. Estado de Cuenta Empresa Pensiones");
		tipoMovimiento.put(new Integer(62),
						   " Consulta. Detalle de Movimientos Empresa Pensiones");
		tipoMovimiento.put(new Integer(63),
						   " Consulta. Resumen Estado de Cuenta Participante Pensiones");
		tipoMovimiento.put(new Integer(64),
						   " Consulta. Estado de Cuenta Participante Pensiones");
		tipoMovimiento.put(new Integer(65),
						   " Consulta. Estado de Cuenta Empresa Resumen FA");
		tipoMovimiento.put(new Integer(66),
						   " Consulta. Estado de Cuenta Empresa FA");
		tipoMovimiento.put(new Integer(67),
						   " Consulta. Detalle de Movimientos Empresa Pensiones");
		tipoMovimiento.put(new Integer(68),
						   " Consulta. Pagina Resumen de Estado de Cuenta Participante FA");
		tipoMovimiento.put(new Integer(69),
						   " Consulta. Pagina Estado de Cuenta Participante FA");
		tipoMovimiento.put(new Integer(70),
						   " Consulta. Pagina Reporte de Finiquito Participante FA");
		tipoMovimiento.put(new Integer(71), " Operacion. Solicitar Retiro");
		tipoMovimiento.put(new Integer(72),
						   " Operacion. Solicitar Retiro de la Empresa");
		tipoMovimiento.put(new Integer(73),
						   " Operacion. Solicitar Retiro del Participante");
		tipoMovimiento.put(new Integer(74),
						   " Operacion. Actualizacion de Indices");
		tipoMovimiento.put(new Integer(75), " Operacion. Deshacer Movimientos");
		tipoMovimiento.put(new Integer(76),
						   "Operacion. Liquidacion de Participantes por Archivo");
		tipoMovimiento.put(new Integer(77), "Operacion. Prepago");
		tipoMovimiento.put(new Integer(78), "Operacion. Prepago por Archivo");
		tipoMovimiento.put(new Integer(79),
						   "Reglas. Modificacion de Reglas de las Liquidaciones");
		tipoMovimiento.put(new Integer(80),
						   "Reglas. Modificacion de Reglas de los Retiros");
		tipoMovimiento.put(new Integer(81),
						   "Consulta. Detalle de Movimientos Cliente PP");
		tipoMovimiento.put(new Integer(82),
						   "Consulta. Detalle de Movimientos Cliente FA");
		tipoMovimiento.put(new Integer(83),
						   "Consulta. Estado de Cuenta Cliente FA");
		tipoMovimiento.put(new Integer(84),
						   "Consulta. Estado de Cuenta Cliente Pensiones");
		tipoMovimiento.put(new Integer(85),
						   "Modificacion de datos personales (Participantes)");
		tipoMovimiento.put(new Integer(86),
						   "Consulta. Consulta de Carta de Bienvenida");

		return tipoMovimiento;
	}

	public Map obtenerTiposMovimiento(int tipoUsuario) {
		Map tipoMovimiento = new HashMap();
		try {
		Hashtable permisosAux = new sis.ejb.AccesoEJB().
									inicializaEjbPermisos().
									buscaPermisosReporte();
		if(permisosAux.get(tipoUsuario+"1") != null) tipoMovimiento.put(new Integer(1), "Acceso al Sistema ");
		if(permisosAux.get(tipoUsuario+"2") != null) tipoMovimiento.put(new Integer(2), "Empresas. Agregar una Empresa");
		if(permisosAux.get(tipoUsuario+"3") != null) tipoMovimiento.put(new Integer(3), "Empresas. Modificar una Empresa");
		if(permisosAux.get(tipoUsuario+"4") != null) tipoMovimiento.put(new Integer(4), "  Empresas. Eliminar una Empresa");
		if(permisosAux.get(tipoUsuario+"5") != null) tipoMovimiento.put(new Integer(5), " Operacion. Aportacion realizada");
		if(permisosAux.get(tipoUsuario+"6") != null) tipoMovimiento.put(new Integer(6),
						   " Operacion. Dispersion de Intereses Diaria");
		if(permisosAux.get(tipoUsuario+"7") != null) tipoMovimiento.put(new Integer(7),
						   " Operacion. Dispersion de Intereses de Aportacion por Archivo");
		if(permisosAux.get(tipoUsuario+"8") != null) tipoMovimiento.put(new Integer(8),
						   " Operacion. Dispersion de Intereses de Prestamo por Archivo");
		if(permisosAux.get(tipoUsuario+"9") != null) tipoMovimiento.put(new Integer(9), " Operacion. Solicitar Prestamo");
		if(permisosAux.get(tipoUsuario+"10") != null) tipoMovimiento.put(new Integer(10),
						   " Operacion. Solicitar Prestamo CSV");
		if(permisosAux.get(tipoUsuario+"11") != null) tipoMovimiento.put(new Integer(11),
						   " Operacion. Verificacion de solicitud de prestamo");
		if(permisosAux.get(tipoUsuario+"12") != null) tipoMovimiento.put(new Integer(12), " Reportes. Estado de cuenta");
		if(permisosAux.get(tipoUsuario+"13") != null) tipoMovimiento.put(new Integer(13),
						   " Reportes. Estado de cuenta General");
		if(permisosAux.get(tipoUsuario+"14") != null) tipoMovimiento.put(new Integer(14), " Reportes. Reportes Individuales");
		if(permisosAux.get(tipoUsuario+"15") != null) tipoMovimiento.put(new Integer(15),
						   " Indices y valores. Modificar parametros");
		if(permisosAux.get(tipoUsuario+"16") != null) tipoMovimiento.put(new Integer(16), " Fondos. Agregar Fondo");
		if(permisosAux.get(tipoUsuario+"17") != null) tipoMovimiento.put(new Integer(17), " Fondos. Modificar Fondo");
		if(permisosAux.get(tipoUsuario+"18") != null) tipoMovimiento.put(new Integer(18), " Fondos. Eliminar Fondo");
		if(permisosAux.get(tipoUsuario+"19") != null) tipoMovimiento.put(new Integer(19),
						   " Fondos. Asignacion de Movimientos a Fondo");
		if(permisosAux.get(tipoUsuario+"20") != null) tipoMovimiento.put(new Integer(20),
						   " Usuarios. Creacion de un Superusuario");
		if(permisosAux.get(tipoUsuario+"21") != null) tipoMovimiento.put(new Integer(21),
						   " Usuarios. Modificacion de un Superusuario");
		if(permisosAux.get(tipoUsuario+"22") != null) tipoMovimiento.put(new Integer(22),
						   " Usuarios. Eliminacion de un Superusuario");
		if(permisosAux.get(tipoUsuario+"23") != null) tipoMovimiento.put(new Integer(23),
						   " Usuarios. Creacion de un Ejecutivo de Cuenta");
		if(permisosAux.get(tipoUsuario+"24") != null) tipoMovimiento.put(new Integer(24),
						   " Usuarios. Modificacion de un Ejecutivo de Cuenta");
		if(permisosAux.get(tipoUsuario+"25") != null) tipoMovimiento.put(new Integer(25),
						   " Usuarios. Eliminacion de un Ejecutivo de Cuenta");
		if(permisosAux.get(tipoUsuario+"26") != null) tipoMovimiento.put(new Integer(26),
						   " Usuarios. Asignacion de permisos a un Ejecutivo de Cuenta");
		if(permisosAux.get(tipoUsuario+"27") != null) tipoMovimiento.put(new Integer(27),
						   " Usuarios. Creacion de un Cliente tipo A");
		if(permisosAux.get(tipoUsuario+"28") != null) tipoMovimiento.put(new Integer(28),
						   " Usuarios. Modificacion de un Cliente tipo A");
		if(permisosAux.get(tipoUsuario+"29") != null) tipoMovimiento.put(new Integer(29),
						   " Usuarios. Eliminacion de un Cliente tipo A");
		if(permisosAux.get(tipoUsuario+"30") != null) tipoMovimiento.put(new Integer(30),
						   " Usuarios. Asignacion de permisos a un Cliente tipo A");
		if(permisosAux.get(tipoUsuario+"31") != null) tipoMovimiento.put(new Integer(31),
						   " Usuarios. Creacion de un Cliente tipo B");
		if(permisosAux.get(tipoUsuario+"32") != null) tipoMovimiento.put(new Integer(32),
						   " Usuarios. Modificacion de un Cliente tipo B");
		if(permisosAux.get(tipoUsuario+"33") != null) tipoMovimiento.put(new Integer(33),
						   " Usuarios. Eliminacion de un Cliente tipo B");
		if(permisosAux.get(tipoUsuario+"34") != null) tipoMovimiento.put(new Integer(34),
						   " Usuarios. Asignacion de permisos a un Cliente tipo B");
		if(permisosAux.get(tipoUsuario+"35") != null) tipoMovimiento.put(new Integer(35), " Modificacion de datos personales");
		if(permisosAux.get(tipoUsuario+"36") != null) tipoMovimiento.put(new Integer(36),
						   " Operacion. Liquidacion de Participantes");
		if(permisosAux.get(tipoUsuario+"37") != null) tipoMovimiento.put(new Integer(37),
						   " Operacion. Liberar Movimientos en Transito");
		if(permisosAux.get(tipoUsuario+"38") != null) tipoMovimiento.put(new Integer(38),
						   " Reglas. Modificacion de Reglas del Plan");
		if(permisosAux.get(tipoUsuario+"39") != null) tipoMovimiento.put(new Integer(39),
						   " Reglas. Modificacion de Reglas de los Intereses");
		if(permisosAux.get(tipoUsuario+"40") != null) tipoMovimiento.put(new Integer(40), " Corporativo. Agregar");
		if(permisosAux.get(tipoUsuario+"41") != null) tipoMovimiento.put(new Integer(41), " Corporativo. Modificar");
		if(permisosAux.get(tipoUsuario+"42") != null) tipoMovimiento.put(new Integer(42), " Corporativo. Modificar Miembros");
		if(permisosAux.get(tipoUsuario+"43") != null) tipoMovimiento.put(new Integer(43), " Corporativo. Eliminar");
		if(permisosAux.get(tipoUsuario+"44") != null) tipoMovimiento.put(new Integer(44),
						   " Reglas. Modificacion de Reglas del Fondo");
		if(permisosAux.get(tipoUsuario+"45") != null) tipoMovimiento.put(new Integer(45), " Reglas. Definicion de Valores");
		if(permisosAux.get(tipoUsuario+"46") != null) tipoMovimiento.put(new Integer(46), " Reglas. Definicion de Prestamos");
		if(permisosAux.get(tipoUsuario+"47") != null) tipoMovimiento.put(new Integer(47),
						   " Consulta. Reporte Resumen de Empresas FA");
		if(permisosAux.get(tipoUsuario+"48") != null) tipoMovimiento.put(new Integer(48),
						   " Consulta. Reporte Resumen de Empresas PP");
		if(permisosAux.get(tipoUsuario+"49") != null) tipoMovimiento.put(new Integer(49),
						   " Consulta. Reporte Resumen de Control de Empresas  FA");
		if(permisosAux.get(tipoUsuario+"50") != null) tipoMovimiento.put(new Integer(50),
						   " Consulta. Reporte Resumen de Control de  Empresas  PP");
		if(permisosAux.get(tipoUsuario+"51") != null) tipoMovimiento.put(new Integer(51),
						   " Consulta. Reporte Resumen Comercial de Empresas FA");
		if(permisosAux.get(tipoUsuario+"52") != null) tipoMovimiento.put(new Integer(52),
						   " Consulta. Reporte Resumen Comercial de Empresas PP");
		if(permisosAux.get(tipoUsuario+"53") != null) tipoMovimiento.put(new Integer(53),
						   " Reglas. Definicion de Otros Parametros");
		if(permisosAux.get(tipoUsuario+"54") != null) tipoMovimiento.put(new Integer(54),
						   " Consulta. Resumen Estado de Cuenta Participante PP");
		if(permisosAux.get(tipoUsuario+"55") != null) tipoMovimiento.put(new Integer(55),
						   " Consulta. Estado de Cuenta Participante PP");
		if(permisosAux.get(tipoUsuario+"56") != null) tipoMovimiento.put(new Integer(56),
						   " Consulta. Detalle de Movimientos Participante PP");
		if(permisosAux.get(tipoUsuario+"57") != null) tipoMovimiento.put(new Integer(57),
						   " Consulta. Resumen Estado de Cuenta Participante FA");
		if(permisosAux.get(tipoUsuario+"58") != null) tipoMovimiento.put(new Integer(58),
						   " Consulta. Estado de Cuenta Participante FA");
		if(permisosAux.get(tipoUsuario+"59") != null) tipoMovimiento.put(new Integer(59),
						   " Consulta. Detalle de Movimientos Participante FA");
		if(permisosAux.get(tipoUsuario+"60") != null) tipoMovimiento.put(new Integer(60),
						   " Consulta. Estado de Cuenta Empresa Resumen Pensiones");
		if(permisosAux.get(tipoUsuario+"61") != null) tipoMovimiento.put(new Integer(61),
						   " Consulta. Estado de Cuenta Empresa Pensiones");
		if(permisosAux.get(tipoUsuario+"62") != null) tipoMovimiento.put(new Integer(62),
						   " Consulta. Detalle de Movimientos Empresa Pensiones");
		if(permisosAux.get(tipoUsuario+"63") != null) tipoMovimiento.put(new Integer(63),
						   " Consulta. Resumen Estado de Cuenta Participante Pensiones");
		if(permisosAux.get(tipoUsuario+"64") != null) tipoMovimiento.put(new Integer(64),
						   " Consulta. Estado de Cuenta Participante Pensiones");
		if(permisosAux.get(tipoUsuario+"65") != null) tipoMovimiento.put(new Integer(65),
						   " Consulta. Estado de Cuenta Empresa Resumen FA");
		if(permisosAux.get(tipoUsuario+"66") != null) tipoMovimiento.put(new Integer(66),
						   " Consulta. Estado de Cuenta Empresa FA");
		if(permisosAux.get(tipoUsuario+"67") != null) tipoMovimiento.put(new Integer(67),
						   " Consulta. Detalle de Movimientos Empresa Pensiones");
		if(permisosAux.get(tipoUsuario+"68") != null) tipoMovimiento.put(new Integer(68),
						   " Consulta. Pagina Resumen de Estado de Cuenta Participante FA");
		if(permisosAux.get(tipoUsuario+"69") != null) tipoMovimiento.put(new Integer(69),
						   " Consulta. Pagina Estado de Cuenta Participante FA");
		if(permisosAux.get(tipoUsuario+"70") != null) tipoMovimiento.put(new Integer(70),
						   " Consulta. Pagina Reporte de Finiquito Participante FA");
		if(permisosAux.get(tipoUsuario+"71") != null) tipoMovimiento.put(new Integer(71), " Operacion. Solicitar Retiro");
		if(permisosAux.get(tipoUsuario+"72") != null) tipoMovimiento.put(new Integer(72),
						   " Operacion. Solicitar Retiro de la Empresa");
		if(permisosAux.get(tipoUsuario+"73") != null) tipoMovimiento.put(new Integer(73),
						   " Operacion. Solicitar Retiro del Participante");
		if(permisosAux.get(tipoUsuario+"74") != null) tipoMovimiento.put(new Integer(74),
						   " Operacion. Actualizacion de Indices");
		if(permisosAux.get(tipoUsuario+"75") != null) tipoMovimiento.put(new Integer(75), " Operacion. Deshacer Movimientos");
		if(permisosAux.get(tipoUsuario+"76") != null) tipoMovimiento.put(new Integer(76),
						   "Operacion. Liquidacion de Participantes por Archivo");
		if(permisosAux.get(tipoUsuario+"77") != null) tipoMovimiento.put(new Integer(77), "Operacion. Prepago");
		if(permisosAux.get(tipoUsuario+"78") != null) tipoMovimiento.put(new Integer(78), "Operacion. Prepago por Archivo");
		if(permisosAux.get(tipoUsuario+"79") != null) tipoMovimiento.put(new Integer(79),
						   "Reglas. Modificacion de Reglas de las Liquidaciones");
		if(permisosAux.get(tipoUsuario+"80") != null) tipoMovimiento.put(new Integer(80),
						   "Reglas. Modificacion de Reglas de los Retiros");
		if(permisosAux.get(tipoUsuario+"81") != null) tipoMovimiento.put(new Integer(81),
						   "Consulta. Detalle de Movimientos Cliente PP");
		if(permisosAux.get(tipoUsuario+"82") != null) tipoMovimiento.put(new Integer(82),
						   "Consulta. Detalle de Movimientos Cliente FA");
		if(permisosAux.get(tipoUsuario+"83") != null) tipoMovimiento.put(new Integer(83),
						   "Consulta. Estado de Cuenta Cliente FA");
		if(permisosAux.get(tipoUsuario+"84") != null) tipoMovimiento.put(new Integer(84),
						   "Consulta. Estado de Cuenta Cliente Pensiones");
		if(permisosAux.get(tipoUsuario+"85") != null) tipoMovimiento.put(new Integer(85),
						   "Modificacion de datos personales (Participantes)");
		if(permisosAux.get(tipoUsuario+"86") != null) tipoMovimiento.put(new Integer(86),
						   "Consulta. Consulta de Carta de Bienvenida");
	} catch (RemoteException ex) {
		ex.printStackTrace();
	} catch (NamingException ex) {
		ex.printStackTrace();
	} catch (SQLException ex) {
		ex.printStackTrace();
		}
		return tipoMovimiento;
	}
}


