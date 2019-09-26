package sis.neg;

import sis.obj.*;
import java.util.*;
import sis.ejb.EjbMensajesRemote;

public class NegMensajes {
	public NegMensajes() {
	}

	public boolean ingresarMensaje(int idGrupo, String mensaje, String descripcion, String fechaInicio, String fechaFin, int plan) {
		boolean validar = true;
		try {

            EjbMensajesRemote emr = new sis.ejb.AccesoEJB().inicializaEjbMensajes();
			int idMensaje = emr.obtieneUltimoMensaje();

			ObjMensaje objMensaje = new ObjMensaje();
			objMensaje.setIdMensaje(idMensaje + 1);
			objMensaje.setIdGrupo(idGrupo);
			objMensaje.setPlan(plan);
			objMensaje.setMensaje(mensaje);
			objMensaje.setDescripcion(descripcion);
			objMensaje.setFechaInicio(HerramientasFecha.obtenInicioDia(HerramientasFecha.convierteCadenaCortaALong(fechaInicio)));
			objMensaje.setFechaFin(HerramientasFecha.obtenFinDia(HerramientasFecha.convierteCadenaCortaALong(fechaFin)));

			emr.agregarMensaje(objMensaje);
		} catch (Exception e) {
			e.printStackTrace();
			validar = false;
			return validar;
		}
		return validar;
	}

	public Vector obtieneMensajesValidos(int idGrupo, int plan) {
		Vector mensajes = new Vector();
		Vector mensajesValidos = new Vector();
		try {
			long fecha = (new Date()).getTime();
			mensajes = new sis.ejb.AccesoEJB().inicializaEjbMensajes().obtieneMensajesCliente(idGrupo, plan);
			for (int i = 0; i < mensajes.size(); i++) {
				ObjMensaje objMensaje = new ObjMensaje();
				objMensaje = (ObjMensaje) mensajes.elementAt(i);
				if ( (fecha >= objMensaje.getFechaInicio()) & (fecha <= objMensaje.getFechaFin())) {
					mensajesValidos.addElement(objMensaje);
				}
			}
		} catch (Exception e) {
			e.printStackTrace();

		}
		return mensajesValidos;
	}
}
