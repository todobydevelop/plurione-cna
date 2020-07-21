package sis.neg;

import sis.neg.*;
import sis.obj.*;
import java.util.*;
import javax.servlet.http.*;
import sis.ejb.*;

public class NegEntrar {

	public NegEntrar() {}

	/*DESHABILITAR PARA MONEX 8 y HABILITAR PARA LOCAL Y MONEX 11*/

//	public ObjUsuario verificar(String log, String pas, HttpSession session) throws Exception {
//
//		if (log != null && pas != null) {
//			ObjUsuario objUsuario = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(log,pas);
//			ObjGrupo objGrupo = null;
//			if (objUsuario != null) {
//				Hashtable permisos = new sis.ejb.AccesoEJB().inicializaEjbPermisos().buscaPermisos(objUsuario.getIdUsuario());
//				session.setAttribute("ObjUsuario", objUsuario);
//				session.setAttribute("permisos", permisos);
//
//				if (objUsuario.getTipo() == 2 || objUsuario.getTipo() == 10) {
//					Hashtable permisosPlan = new sis.ejb.AccesoEJB().inicializaEjbPermisosGrupo().obtenPlanesQuePuedeManejar(objUsuario.getIdUsuario());
//					session.setAttribute("permisosPlan", permisosPlan);
//				}
//				if (objUsuario.getTipo() == 3 || objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION) {
//					Hashtable permisosPlan = new sis.ejb.AccesoEJB().inicializaEjbPermisosGrupo().obtenPlanesQuePuedeManejar(objUsuario.getIdUsuario());
//					objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().traerGrupoParaUsuarioCliente(objUsuario);
//					session.setAttribute("permisosPlan", permisosPlan);
//					session.setAttribute("ObjGrupo", objGrupo);
//                                        if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION){
//                                            //Verifica que clasificaciones ha determinado el analista que se utilizarán en la empresa
//
//                                            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
//                                            //int nivelesClasificacion = new sis.neg.NegClasificacion().obtenerLimiteClasificacion(objGrupo.getIdGrupo(), parametros);
//                                            String patronClasificacion = new sis.ejb.AccesoEJB().inicializaEjbGrupos().obtenerPatronSegmentacion(objGrupo.getIdGrupo(),objUsuario.getIdUsuario());
//                                            //System.out.println("patronClasificacion: " + patronClasificacion);
//                                            session.setAttribute("PatronClasificacion", patronClasificacion);
//                                        }
//				}
//				if (objUsuario.getTipo() == 5|| objUsuario.getTipo() == 6)
//				{
//					session.setAttribute("ObjGrupo", objGrupo);
//				}
//                                if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_CORPORATIVO){
//					session.setAttribute("ObjGrupo", objGrupo);
//                                        //Se busca a que idCorporativo se pertenece por medio de objUsuario.getNombre();
//                                        Hashtable empEnCorporativo = new sis.ejb.AccesoEJB().inicializaEjbRelacionCorporativos().obtenerEmpresasPorPlan(Integer.parseInt(objUsuario.getNombre()));
//                                        session.setAttribute("empEnCorporativo", empEnCorporativo);
//				}
//
//			}
//
//			if (objGrupo != null)
//				sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 1,1,objGrupo.getIdGrupo(), new Date().getTime(),"0");
//			return objUsuario;
//		} else {
//			ObjUsuario objUsuario = (ObjUsuario) session.getAttribute("ObjUsuario");
//			if (objUsuario != null) {
//				Hashtable permisos = new sis.ejb.AccesoEJB().inicializaEjbPermisos().buscaPermisos(objUsuario.getIdUsuario());
//				session.setAttribute("permisos", permisos);
//			}
//			return objUsuario;
//		}
//	}

	/*HABILITA PARA MONEX*/

	public ObjUsuario verificar(String log, String pas, HttpSession session) throws Exception {
		if (log != null) {

			log = sis.neg.HerramientasStrings.eliminaCaracteresInseguros(log);

			ObjUsuario objUsuario = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().validaUsuario(log);
			ObjGrupo objGrupo = null;
			if (objUsuario != null) {
				Hashtable permisos = new sis.ejb.AccesoEJB().inicializaEjbPermisos().buscaPermisos(objUsuario.getIdUsuario());
				session.setAttribute("ObjUsuario", objUsuario);
				session.setAttribute("permisos", permisos);

				if (objUsuario.getTipo() == 2) {
					Hashtable permisosPlan = new sis.ejb.AccesoEJB().inicializaEjbPermisosGrupo().obtenPlanesQuePuedeManejar(objUsuario.getIdUsuario());
					session.setAttribute("permisosPlan", permisosPlan);
				}
				if (objUsuario.getTipo() == 3) {
					Hashtable permisosPlan = new sis.ejb.AccesoEJB().inicializaEjbPermisosGrupo().obtenPlanesQuePuedeManejar(objUsuario.getIdUsuario());
					objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().traerGrupoParaUsuarioCliente(objUsuario);
					session.setAttribute("permisosPlan", permisosPlan);
					session.setAttribute("ObjGrupo", objGrupo);
				}

			}
			if (objGrupo != null)
				sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 1,1,objGrupo.getIdGrupo(), new Date().getTime(),"SP");
			return objUsuario;
		} else {
			ObjUsuario objUsuario = (ObjUsuario) session.getAttribute("ObjUsuario");
			if (objUsuario != null) {
				Hashtable permisos = new sis.ejb.AccesoEJB().inicializaEjbPermisos().buscaPermisos(objUsuario.getIdUsuario());
				session.setAttribute("permisos", permisos);
			}
			return objUsuario;
		}
	}

}
