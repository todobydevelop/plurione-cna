package sis.neg;

import sis.obj.*;
import sis.mbd.*;

public class NegDocumentos {
	public NegDocumentos() {
	}

	public boolean ingresarDocumento(int idGrupo, String nombreArchivo, String descripcion, int plan) {
		try {
			int i = 0;
			MbdDocumentos mbdDocumentos = new MbdDocumentos();
			if (mbdDocumentos.obtieneUltimoDocumento() <= 0) {
				i = 1;
			} else {
				i = mbdDocumentos.obtieneUltimoDocumento()+1;
			}
			ObjDocumento objDocumento = new ObjDocumento();
			objDocumento.setIdDocumento(i);
			objDocumento.setIdGrupo(idGrupo);
			objDocumento.setPlan(plan);
			objDocumento.setNombreArchivo(nombreArchivo);
			objDocumento.setDescripcion(descripcion);

			new sis.ejb.AccesoEJB().inicializaEjbDocumentos().agregarDocumento(objDocumento);
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
		return true;
	}
}
