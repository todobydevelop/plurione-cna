package sis.neg;

import sis.dat.*;
import java.util.*;
import sis.obj.*;
import java.sql.*;

public class NegLiquidacion {
	public NegLiquidacion() {
	}

	public Hashtable retiroPorCSV(int idGrupo, String path, String plan) throws SQLException {
		Hashtable participantes = new Hashtable();
		HerramientasFecha herramientasFecha = new HerramientasFecha();
		Vector elementoLiquidacion = new Vector();
        if("2".equals(plan))
            elementoLiquidacion = HerramientasArchivo.obtenElementosArchivoLiquidacionPP(path);
        else
            elementoLiquidacion = HerramientasArchivo.obtenElementosArchivoLiquidacion(path);

		Vector conIntereses = new Vector();
		Vector sinIntereses = new Vector();

		try {
			for (int i = 0; i < elementoLiquidacion.size(); i++) {
				DatLiquidacion datLiquidacion = (DatLiquidacion)
				elementoLiquidacion.elementAt(i);
				sis.obj.ObjLiquidacion objLiquidacion = new sis.obj.ObjLiquidacion();
				objLiquidacion.setTipo(datLiquidacion.getTipo());
				objLiquidacion.setIdGrupo(idGrupo);
				objLiquidacion.setClaveParticipante(datLiquidacion.getIdParticipante());
				objLiquidacion.setFecha(herramientasFecha.convierteCadenaCortaALong(datLiquidacion.getFecha()));
				objLiquidacion.setMonto(datLiquidacion.getMonto());
				objLiquidacion.setTipoLiquidacion(datLiquidacion.getTipoLiquidacion());
				objLiquidacion.setCobrarComision(datLiquidacion.getCobrarComision());
				if(datLiquidacion.getTipo().equals("1")){
					conIntereses.addElement(objLiquidacion);
				}else{
					sinIntereses.addElement(objLiquidacion);
				}
			}

			participantes.put("conIntereses",conIntereses);
			participantes.put("sinIntereses",sinIntereses);

		} catch (Exception e) {
			e.printStackTrace();
		}
		return participantes;
	}
}
