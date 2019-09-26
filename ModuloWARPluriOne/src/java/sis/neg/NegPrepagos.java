package sis.neg;

import sis.dat.*;
import sis.ejb.*;
import java.util.*;
import sis.obj.*;
import java.sql.*;
import javax.naming.NamingException;
import java.rmi.RemoteException;

public class NegPrepagos {
	public NegPrepagos() {
	}

	public Vector listaParticipantesPrepagoValido(String path) {
		Vector elementoPrepago = HerramientasArchivo.obtenElementosArchivoPrepago(path);
		DatPrepago datPrepago = new DatPrepago();
		Vector participantesValidos = new Vector();
		try {

			for (int i = 0; i < elementoPrepago.size(); i++) {
				datPrepago = (DatPrepago) elementoPrepago.elementAt(i);
					participantesValidos.addElement(datPrepago.getIdParticipante());

			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return participantesValidos;

	}

	public Hashtable prepagoPorCSV(int idGrupo, String path, String plan, int referencia) throws SQLException, NamingException, RemoteException {
		Hashtable resultado = new Hashtable();
		Vector participantesNormal = new Vector();
		Vector participantesExcedido = new Vector();
		Vector participantesSinPrestamo = new Vector();
		Vector elementoPrepago = new Vector();

                if(referencia == 0){
                    elementoPrepago = HerramientasArchivo.obtenElementosArchivoPrepago(path);
                }else{
                    elementoPrepago = HerramientasArchivo.obtenElementosArchivoPrepagoConIDRef(path);
                }


		Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
		sis.ejb.EjbPrepagosRemote ejbMr = new sis.ejb.AccesoEJB().inicializaEjbPrepagos();

		try {
			for (int i = 0; i < elementoPrepago.size(); i++) {
				double montoPrestamo = 0;
                                DatPrepago datPrepago = (DatPrepago) elementoPrepago.elementAt(i);
                                if(referencia == 0){
                                    //System.out.println("AA: " );
                                    montoPrestamo = ejbMr.verificaPrestamosParticipante(datPrepago.getIdParticipante(), idGrupo, plan,parametros,0,0);
                                }else{
                                    //System.out.println("BB: " );
                                    montoPrestamo = ejbMr.verificaPrestamosParticipante(datPrepago.getIdParticipante(), idGrupo, plan,parametros,datPrepago.getIdReferencia(),1);
                                }

				ObjPrepago objPrepago = new ObjPrepago();
				objPrepago.setIdGrupo(idGrupo);
				ObjParticipanteCuenta opc = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipanteConCuenta(datPrepago.getIdParticipante(), idGrupo, plan,(String) parametros.get("82"));
				objPrepago.setIdCuenta(opc.getIdCuenta());
                                objPrepago.setIdReferencia(datPrepago.getIdReferencia());
				objPrepago.setNombre(opc.getNombre());
				objPrepago.setClaveParticipante(opc.getClave());
				objPrepago.setFecha(HerramientasFecha.convierteCadenaCortaALong(datPrepago.getFecha()));
				objPrepago.setMontoCapital(datPrepago.getMontoCapital());
				objPrepago.setMontoIntereses(datPrepago.getMontoIntereses());
				objPrepago.setSaldoPrestamo(montoPrestamo);
                                objPrepago.setIdParticipante(opc.getIdParticipante());
                                objPrepago.setFechaIngresoAlPlan(opc.getFechaIngreso());

                                     ////////////////////if(referencia == 0){
                                //System.out.println("montoPrestamo: " + montoPrestamo);
                                //System.out.println("2: " + datPrepago.getMontoCapital()+datPrepago.getMontoIntereses());

                                if ((montoPrestamo>0) & ((montoPrestamo - (datPrepago.getMontoCapital()+datPrepago.getMontoIntereses())) >=0)) {
					participantesNormal.addElement(objPrepago);
				} else if((montoPrestamo>0) & ((montoPrestamo - (datPrepago.getMontoCapital()+datPrepago.getMontoIntereses())) <0)){
					participantesExcedido.addElement(objPrepago);
				} else {
					participantesSinPrestamo.addElement(objPrepago);
				}
				    
                                     ////////////////////}else{

                                    ////////////////////participantesNormal.addElement(objPrepago);

                                     ////////////////////}

			}

			resultado.put("participantesNormal", participantesNormal);
			resultado.put("participantesExcedido", participantesExcedido);
			resultado.put("participantesSinPrestamo", participantesSinPrestamo);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return resultado;
	}

    public Vector prepagoRetroactivoPorCSV(int idGrupo, String path, String plan) throws SQLException, NamingException, RemoteException {
        Vector resultado = new Vector();
        Vector elementoPrepago = HerramientasArchivo.obtenElementosArchivoPrepagoRetroactivos(path);

        try{

           Hashtable idCuentas = new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerIdCuentasActivas(idGrupo, plan);

            for (int i=0; i<elementoPrepago.size(); i++){
                DatPrepago datPrepago = (DatPrepago) elementoPrepago.elementAt(i);

		ObjPrepago objPrepago = new ObjPrepago();
		objPrepago.setIdGrupo(idGrupo);

		objPrepago.setIdCuenta(Integer.parseInt((String)idCuentas.get(datPrepago.getIdParticipante())));
                objPrepago.setMontoCapital(datPrepago.getMontoCapital());
		objPrepago.setMontoIntereses(datPrepago.getMontoIntereses());
                objPrepago.setFecha(sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(datPrepago.getFecha()));
                objPrepago.setFechaNueva(sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(datPrepago.getFechaNueva()));
                resultado.add(objPrepago);
            }
	}catch (Exception e){
            e.printStackTrace();
	}
	return resultado;
    }
        
	public Hashtable prepagoPorLista(int idGrupo, Vector lista, String plan, int validarReferencia) throws SQLException, NamingException, RemoteException {
		Hashtable resultado = new Hashtable();
		Vector participantesNormal = new Vector();
		Vector participantesExcedido = new Vector();
                Vector participantesSinPrestamo = new Vector();

		Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
		sis.ejb.EjbPrepagosRemote ejbMr = new sis.ejb.AccesoEJB().inicializaEjbPrepagos();

		try {
			for (int i = 0; i < lista.size(); i++) {
				ObjPrepago prepagoLista = (ObjPrepago)lista.elementAt(i);
				double montoPrestamo = 0;
                                if(validarReferencia == 0){
                                    montoPrestamo = ejbMr.verificaPrestamosParticipanteLista(prepagoLista.getClaveParticipante(), idGrupo, plan,0,0);
                                }else{
                                    montoPrestamo = ejbMr.verificaPrestamosParticipanteLista(prepagoLista.getClaveParticipante(), idGrupo, plan,prepagoLista.getIdReferencia(),1);
                                }


				ObjPrepago objPrepago = new ObjPrepago();
				objPrepago.setIdGrupo(idGrupo);
				ObjParticipanteCuenta opc = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipanteConCuenta(prepagoLista.getClaveParticipante(), idGrupo, plan,"claveParticipante");
				objPrepago.setIdCuenta(opc.getIdCuenta());
				objPrepago.setNombre(opc.getNombre());
				objPrepago.setClaveParticipante(opc.getClave());
				objPrepago.setFecha(prepagoLista.getFecha());
				objPrepago.setMontoCapital(prepagoLista.getMontoCapital());
				objPrepago.setMontoIntereses(prepagoLista.getMontoIntereses());
				objPrepago.setSaldoPrestamo(montoPrestamo);
                                objPrepago.setIdReferencia(prepagoLista.getIdReferencia());

				if (montoPrestamo >= (prepagoLista.getMontoCapital()+prepagoLista.getMontoIntereses())) {
					participantesNormal.addElement(objPrepago);
				} else if(montoPrestamo < (prepagoLista.getMontoCapital()+prepagoLista.getMontoIntereses()) & montoPrestamo>0){
					participantesExcedido.addElement(objPrepago);
				} else {
                                    participantesSinPrestamo.addElement(objPrepago);
                                }
			}

			resultado.put("participantesNormal", participantesNormal);
			resultado.put("participantesExcedido", participantesExcedido);
                        resultado.put("participantesSinPrestamo", participantesSinPrestamo);

		} catch (Exception e) {
			e.printStackTrace();
		}
		return resultado;
	}

	//Selene 09-05-07
	//Descripcion: Agregar este metodo
	public Hashtable prepagoPorArchivoAportacion(int idGrupo, Vector lista, String plan) throws
		SQLException, NamingException {
		Hashtable resultado = new Hashtable();
		Vector participantesNormal = new Vector();
		Vector participantesExcedido = new Vector();
		Vector participantesSinPrestamo = new Vector();

		try {
			Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
			sis.ejb.EjbPrepagosRemote ejbMr = new sis.ejb.AccesoEJB().inicializaEjbPrepagos();

			for (int i = 0; i < lista.size(); i++) {
				DatAportacionFA datAportacionFA = (DatAportacionFA) lista.elementAt(i);
                                //TODOTODO
				double montoPrestamo = ejbMr.verificaPrestamosParticipante(datAportacionFA.getClave(), idGrupo, plan,parametros,11111,0);

				ObjPrepago objPrepago = new ObjPrepago();
				objPrepago.setIdGrupo(idGrupo);
				objPrepago.setNombre(datAportacionFA.getNombre());
				objPrepago.setClaveParticipante(datAportacionFA.getClave());
				objPrepago.setMontoCapital(datAportacionFA.getPrepago());
				objPrepago.setMontoIntereses(0);
				objPrepago.setSaldoPrestamo(montoPrestamo);


				if ((montoPrestamo>0) & ((montoPrestamo - (datAportacionFA.getPrepago())) >=0)) {
					participantesNormal.addElement(objPrepago);
				} else if((montoPrestamo>0) & ((montoPrestamo - (datAportacionFA.getPrepago())) <0)){
					participantesExcedido.addElement(objPrepago);
				} else {
					participantesSinPrestamo.addElement(objPrepago);
				}
/*
				if (montoPrestamo > (datAportacionFA.getPrepago())) {
					participantesNormal.addElement(objPrepago);
				} else if(montoPrestamo < (datAportacionFA.getPrepago()) & montoPrestamo>0){
					participantesExcedido.addElement(objPrepago);
				} else {
					participantesSinPrestamo.addElement(objPrepago);
				}
*/
			}

			resultado.put("participantesNormal", participantesNormal);
			resultado.put("participantesExcedido", participantesExcedido);
			resultado.put("participantesSinPrestamo", participantesSinPrestamo);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return resultado;
	}

	public Hashtable prepagoPorArchivoAportacionArrayList(int idGrupo, ArrayList lista, String plan) throws
		SQLException, NamingException {
		Hashtable resultado = new Hashtable();
		ArrayList participantesNormal = new ArrayList();
		ArrayList participantesExcedido = new ArrayList();
		ArrayList participantesSinPrestamo = new ArrayList();

		try {
			Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
			sis.ejb.EjbPrepagosRemote ejbMr = new sis.ejb.AccesoEJB().inicializaEjbPrepagos();

			for (int i = 0; i < lista.size(); i++) {
				DatAportacionFA datAportacionFA = (DatAportacionFA) lista.get(i);
                                //TODOTODO
				double montoPrestamo = ejbMr.verificaPrestamosParticipante(datAportacionFA.getClave(), idGrupo, plan,parametros,11111,0);

				ObjPrepago objPrepago = new ObjPrepago();
				objPrepago.setIdGrupo(idGrupo);
				objPrepago.setNombre(datAportacionFA.getNombre());
				objPrepago.setClaveParticipante(datAportacionFA.getClave());
				objPrepago.setMontoCapital(datAportacionFA.getPrepago());
				objPrepago.setMontoIntereses(0);
				objPrepago.setSaldoPrestamo(montoPrestamo);


				if ((montoPrestamo>0) & ((montoPrestamo - (datAportacionFA.getPrepago())) >=0)) {
					participantesNormal.add(objPrepago);
				} else if((montoPrestamo>0) & ((montoPrestamo - (datAportacionFA.getPrepago())) <0)){
					participantesExcedido.add(objPrepago);
				} else {
					participantesSinPrestamo.add(objPrepago);
				}
/*
				if (montoPrestamo > (datAportacionFA.getPrepago())) {
					participantesNormal.addElement(objPrepago);
				} else if(montoPrestamo < (datAportacionFA.getPrepago()) & montoPrestamo>0){
					participantesExcedido.addElement(objPrepago);
				} else {
					participantesSinPrestamo.addElement(objPrepago);
				}
*/
			}

			resultado.put("participantesNormal", participantesNormal);
			resultado.put("participantesExcedido", participantesExcedido);
			resultado.put("participantesSinPrestamo", participantesSinPrestamo);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return resultado;
	}
}
