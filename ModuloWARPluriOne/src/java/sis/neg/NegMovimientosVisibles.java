package sis.neg;

import sis.obj.ObjParametro;
import java.util.Vector;

public class NegMovimientosVisibles {
	public NegMovimientosVisibles() {
	}

	public String actualizarParametros(int idGrupo, String plan,Vector movimientosQueSeVen) {
		try {
			new sis.ejb.AccesoEJB().inicializaEjbMovimientosVisibles().actualizarMovimientosVisibles(idGrupo,plan,movimientosQueSeVen);

		} catch (Exception e) {
			e.printStackTrace();
			return e.getMessage();
		}
		return "";
	}
}
