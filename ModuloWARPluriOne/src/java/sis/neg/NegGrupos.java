package sis.neg;

import sis.obj.*;
import sis.neg.*;
import sis.mbd.MbdUsuarios;
import java.util.*;
import java.rmi.*;
import javax.naming.*;
import java.sql.SQLException;
import sis.dat.DatInformacionUsuario;
import sis.ejb.*;

public class NegGrupos {
	public NegGrupos() {}

	public Vector buscaGrupo(String nombre, int anioVigencia) {
		Vector nombreGrupos = new Vector();
		try {
			nombreGrupos = new sis.ejb.AccesoEJB().inicializaEjbGrupos().
						   buscaGrupo(nombre, anioVigencia);

		} catch (Exception e) {
			e.printStackTrace();
		}
		return nombreGrupos;
	}

        public Vector buscaGrupoVec(String nombre, String plan) {
		Vector nombreGrupos = new Vector();
		try {
			nombreGrupos = new sis.ejb.AccesoEJB().inicializaEjbGrupos().
						   buscaGrupoVec(nombre, plan);

		} catch (Exception e) {
			e.printStackTrace();
		}
		return nombreGrupos;
	}

	public String altaGrupo(String nombre, String imagen, String banco,String cuenta, int anioVigencia, int idUsuarioFA, int idUsuarioPP,String plan, String seValidaraContrato) {
		try {
			ObjGrupo objGrupoAux = new ObjGrupo();
			ObjUsuario objUsuarioAux = new ObjUsuario();
			objGrupoAux.setNombre(nombre);
			objGrupoAux.setPassword(NegPassword.generaPasswordParticipante());
                        objGrupoAux.setAnioVigencia(anioVigencia);
			objGrupoAux.setEstatus(1);

			int idGrupoAux = new sis.ejb.AccesoEJB().inicializaEjbGrupos().
							 insertaGrupo(objGrupoAux);
			objGrupoAux.setIdGrupo(idGrupoAux);
                        objGrupoAux.setLogin(NegLogin.generaLoginGrupo(nombre,idGrupoAux));


			/**
			 *  para dar de alta al primer usuario clienteA para el nuevo grupo  Demian
			 * */
			objUsuarioAux.setLogin(objGrupoAux.getLogin());
			objUsuarioAux.setPassword(objGrupoAux.getPassword());
			objUsuarioAux.setNombre(objGrupoAux.getNombre());
			objUsuarioAux.setDireccionCorreo("sincorreo@corporativo-ag.com.mx");
			objUsuarioAux.setTelefono("55");
			objUsuarioAux.setTipo(3);
			int idUsuarioInsertado = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().
					insertaUsuarioConPermisoAGrupo(objUsuarioAux,
				objGrupoAux.getIdGrupo(), Integer.valueOf(plan).intValue());
			/*----------------*/

                        //Insertando la clave de operación al crear el primer usuario
                        DatInformacionUsuario datInformacionUsuario = new DatInformacionUsuario();
                        datInformacionUsuario.setIdUsuario(idUsuarioInsertado);
                        datInformacionUsuario.setClaveOperacion(NegPassword.generaPasswordParticipante());
                        boolean claveAgregada = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().insertaInformacionUsuario(datInformacionUsuario);

                        sis.ejb.EjbParametrosRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParametros();

			epr.fijarParametrosDefault(idGrupoAux, imagen, banco, cuenta, plan);
			//	sis.ejb.AccesoEJB.ejbParametrosRemote.crearTablasNuevas(idGrupoAux);

                        ObjParametro objValidaraContrato = new ObjParametro();
			objValidaraContrato.setIdGrupo(idGrupoAux);
			objValidaraContrato.setTipo(161);
			objValidaraContrato.setValor(seValidaraContrato);

                        epr.actualizarParametro(objValidaraContrato);

			if (!(idUsuarioFA == 0)) {
				ObjPermisoGrupo objPermisoGrupo = new ObjPermisoGrupo();
				objPermisoGrupo.setIdUsuario(idUsuarioFA);
				objPermisoGrupo.setIdGrupo(idGrupoAux);
				objPermisoGrupo.setPlan(Integer.parseInt(plan));
				new sis.ejb.AccesoEJB().inicializaEjbPermisosGrupo().
					insertaPermiso(objPermisoGrupo);
			}
			if (!(idUsuarioPP == 0)) {
				ObjPermisoGrupo objPermisoGrupo = new ObjPermisoGrupo();
				objPermisoGrupo.setIdUsuario(idUsuarioPP);
				objPermisoGrupo.setIdGrupo(idGrupoAux);
				objPermisoGrupo.setPlan(Integer.parseInt(plan));
				new sis.ejb.AccesoEJB().inicializaEjbPermisosGrupo().
					insertaPermiso(objPermisoGrupo);
			}
		} catch (Exception e) {
			e.printStackTrace();
			return e.getMessage();
		}
		return null;
	}

	public String modificaGrupo(int idGrupo, int idUsuario, int idUsuarioFA,
								int idUsuarioPP, String nombre,
								String nombreImagen, String banco,int anioVigencia,
								String cuenta, String plan, String validarContrato) {
		try {
			NegBitacora.insertaBitacora(idUsuario, 3, 1, idGrupo,
										new Date().getTime(), -999,
										"nombre:" + nombre + ",idUsuarioFA:" +
										idUsuarioFA + ",idUsuarioPP:" +
										idUsuarioPP + ",nombreImagen:" +
										nombreImagen + ",banco:" + banco +
										",cuenta:" + cuenta, -999, -999, plan);
			ObjGrupo objGrupoAux = new ObjGrupo();
			objGrupoAux.setIdGrupo(idGrupo);
			objGrupoAux.setNombre(nombre);
			objGrupoAux.setLogin("-");
			objGrupoAux.setPassword("-");
            objGrupoAux.setAnioVigencia(anioVigencia);
			objGrupoAux.setEstatus(1);
			new sis.ejb.AccesoEJB().inicializaEjbGrupos().modificaGrupo(
				objGrupoAux);

			Vector parametros = new Vector();

			ObjParametro objParametroImagen = new ObjParametro();
			objParametroImagen.setIdGrupo(idGrupo);
			objParametroImagen.setTipo(1);
			objParametroImagen.setValor(nombreImagen);

                        ObjParametro objParametroBanco = new ObjParametro();
			objParametroBanco.setIdGrupo(idGrupo);
			objParametroBanco.setTipo(6);
			objParametroBanco.setValor(banco);

			ObjParametro objParametroCuenta = new ObjParametro();
			objParametroCuenta.setIdGrupo(idGrupo);
			objParametroCuenta.setTipo(7);
			objParametroCuenta.setValor(cuenta);

			ObjParametro objValidarContrato = new ObjParametro();
			objValidarContrato.setIdGrupo(idGrupo);
			objValidarContrato.setTipo(161);
			objValidarContrato.setValor(validarContrato);

			parametros.addElement(objParametroImagen);
			parametros.addElement(objParametroBanco);
			parametros.addElement(objParametroCuenta);
                        parametros.addElement(objValidarContrato);

			new sis.ejb.AccesoEJB().inicializaEjbParametros().actualizarParametros(parametros);


				new sis.ejb.AccesoEJB().inicializaEjbPermisosGrupo().
					actualizaEjecutivoEnCero(objGrupoAux.getIdGrupo(),NegConstantes.TiposDeUsuarios.ANALISTA);

				//new sis.ejb.AccesoEJB().inicializaEjbPermisosGrupo().borraPermisosDeECParaUnGupo(objGrupoAux.getIdGrupo());
 
				if (idUsuarioFA != 0) {
					ObjPermisoGrupo objPermisoGrupoFA = new ObjPermisoGrupo();
					objPermisoGrupoFA.setIdUsuario(idUsuarioFA);
					objPermisoGrupoFA.setIdGrupo(objGrupoAux.
												 getIdGrupo());
					objPermisoGrupoFA.setPlan(Integer.parseInt(plan));
					new sis.ejb.AccesoEJB().inicializaEjbPermisosGrupo().
						insertaPermiso(
							objPermisoGrupoFA);
				}
				if (idUsuarioPP != 0) {
					ObjPermisoGrupo objPermisoGrupoPP = new ObjPermisoGrupo();
					objPermisoGrupoPP.setIdUsuario(idUsuarioPP);
					objPermisoGrupoPP.setIdGrupo(objGrupoAux.getIdGrupo());
					objPermisoGrupoPP.setPlan(2);
					new sis.ejb.AccesoEJB().inicializaEjbPermisosGrupo().
						insertaPermiso(
							objPermisoGrupoPP);
				}
			
		} catch (Exception e) {
			e.printStackTrace();
			return e.getMessage();
		}
		return null;
	}

	/*********************************************************************************/
	/* Obtiene el login de la compania de acuerdo a las companias existentes */
	/*********************************************************************************/
	public String generaLoginEmpresa(String nombre) throws Exception {
		String cadena = nombre.toUpperCase() + "000"; // Pasa el nombre de la compania a mayusculas y completa a 4 caracteres
		int contador = 0;
		Vector nombreGrupos = new sis.ejb.AccesoEJB().inicializaEjbGrupos().
							  obtenerNombreGrupos();
		for (int i = 0; i < nombreGrupos.size(); i++) {
			String nombreAux = ((String) (nombreGrupos.elementAt(i))).
							   toUpperCase() + "000"; // Transforma el nombre a mayusculas
			if (cadena.substring(0, 4).equals(nombreAux.substring(0, 4))) {
				contador++; // Compara las primeras 4 letras, si son iguales incrementa el contador
			}
		}
		if (contador < 10) {
			return cadena.substring(0, 4) + "0" + contador; // Si el numero de ocurrencias < 10 le concatena un cero y lo adiciona a los 4 primeros caracteres
		} else {
			return cadena.substring(0, 4) + contador; // De lo contrario lo adiciona directamente
		}
	}

	public ArrayList getListaObjGrupos() {
		ArrayList listaObjGrupos = new ArrayList();
		try {
			listaObjGrupos = new ArrayList(new sis.ejb.AccesoEJB().
										   inicializaEjbGrupos().
										   traerTodosLosGrupos());
			return listaObjGrupos;
		} catch (RemoteException ex) {
			System.out.println("Error:" + ex.getMessage());
		} catch (NamingException ex) {
			System.out.println("Error:" + ex.getMessage());
		} catch (SQLException ex) {
			System.out.println("Error:" + ex.getMessage());
		}
		return listaObjGrupos;
	}

	public boolean AplicarMigracionClasificacion(ArrayList idsGrupo) {
		boolean aplico = false;
		try {
			aplico=new sis.ejb.AccesoEJB().inicializaEjbGrupos().
				AplicarMigracionClasificacion(idsGrupo);
		} catch (RemoteException ex) {
		}
		return aplico;
	}

	public boolean AplicarClasificacionDefault() {
		boolean aplico = false;
		String query = "select DISTINCT g.IDGRUPO from grupos g where g.IDGRUPO not in(Select DISTINCT  p.IDGRUPO from participantes p "
					   + "where p.IDPARTICIPANTE "
					   + " in(select DISTINCT t.IDPARTICIPANTE "
					   + " from CLASIFICACIONPARTICIPANTE t "
					   + " where t.ESTADODEREGISTRO=1"
					   + "))"
					   + " AND g.ESTADODEREGISTRO=1 order by g.IDGRUPO desc";

		return aplico;
	}
    public Vector obtenBeneficiosAdquiridos(int idGrupo){
        Vector BA = new Vector();
        try{
            BA = new sis.ejb.AccesoEJB().inicializaEjbGrupos().obtenBeneficiosAdquiridos(idGrupo);
        }catch(Exception e){
            e.printStackTrace();
        }
        return BA;
    }
    public Vector obtenBeneficiosAdquiridosPorTipo(int idGrupo,int tipo){
        Vector BA = new Vector();
        try{
            BA = new sis.ejb.AccesoEJB().inicializaEjbGrupos().obtenBeneficiosAdquiridosPorTipo(idGrupo,tipo);
        }catch(Exception e){
            e.printStackTrace();
        }
        return BA;
    }
    public String agregarBeneficiosAdquiridos(Vector a){
        String resultado = null;
        try{
            resultado = new sis.ejb.AccesoEJB().inicializaEjbGrupos().agregarBeneficiosAdquiridos(a);
        }catch(Exception e){
            e.printStackTrace();
        }
        return "";
    }

    public boolean eliminarBeneficioAdquirido(int idGrupo, int tipoMovimiento){
        boolean exito = false;
        try{
            exito= new sis.ejb.AccesoEJB().inicializaEjbGrupos().eliminarBeneficioAdquirido(idGrupo,tipoMovimiento);
        }catch(Exception e){
            e.printStackTrace();
        }
        return exito;
    }

    public String verificaGrupoLigadoAContrato(String contrato, String nombreEmpresa){
        String mensaje = null;

        try{
            if(!new sis.ejb.AccesoEJB().inicializaEjbGrupos().verificaGrupoLigadoAContrato(contrato,nombreEmpresa)){
                mensaje = "No coincide el número de contrato con el nombre de la Empresa. Verificar.";
            }
        }catch(Exception e){
            e.printStackTrace();
        }
        return mensaje;
    }

    //APARTADO CLASIFICACION
    public void eliminarSubNivelesClasificacion(int idGrupo, int id, int idUsuario, int tipo) throws SQLException, NamingException, RemoteException{
        EjbGruposRemote ejbGruposRemote = new sis.ejb.AccesoEJB().inicializaEjbGrupos();
        //System.out.println("Eliminacion de: "+id+" - "+idUsuario);
        Vector subNivelesClasificacion = ejbGruposRemote.verificaSubNivelClasificacion(idGrupo, id);
        boolean exito = false;
        if (subNivelesClasificacion.size()>0){
            ObjClasificacion objClasificacionAux = new ObjClasificacion();
            for (int i=0; i<subNivelesClasificacion.size(); i++){
                objClasificacionAux = (ObjClasificacion) (subNivelesClasificacion.elementAt(i));
                //System.out.println("Nodo Subsecuente: "+objClasificacionAux.getId()+" - "+objClasificacionAux.getIdUsuario());
                exito = ejbGruposRemote.eliminarNivelClasificacion(idGrupo, objClasificacionAux.getId(), objClasificacionAux.getIdUsuario(), tipo);
                if (exito){
                    this.eliminarSubNivelesClasificacion(idGrupo, objClasificacionAux.getId(), objClasificacionAux.getIdUsuario(), tipo);
                }
            }
        }
    }
    
    public boolean definirNivelClasificacionIndividual(EjbGruposRemote ejbGruposRemote, ObjGrupo objGrupoN, String plan, String codigo, String descripcion, int idTipoClasificacion, int idDependencia) throws SQLException, NamingException, RemoteException{
        boolean resultado = false;
        EjbUsuariosRemote ejbUsuariosRemote = new sis.ejb.AccesoEJB().inicializaEjbUsuarios();
        ObjClasificacion objClasificacionAux = new ObjClasificacion();
        int idUsuario = 0;
        boolean exitoUsuario = false;
        boolean exitoClasificacion = false;
        String tempLogin = "tempLogin";
        String tempPassword = "";
        Random randomGenerator = new Random();
        for (int i=1; i<=6; i++){
          int randomInt = randomGenerator.nextInt(9);
          tempPassword = tempPassword + randomInt;
        }
        ObjUsuario objUsuarioClasificacion = new ObjUsuario();
        objUsuarioClasificacion.setLogin(tempLogin);
        objUsuarioClasificacion.setPassword(tempPassword);
        objUsuarioClasificacion.setNombre("Usuario de "+objGrupoN.getNombre());
        objUsuarioClasificacion.setDireccionCorreo("sincorreo@corporativo-ag.com.mx");
        objUsuarioClasificacion.setTelefono("55");
        objUsuarioClasificacion.setTipo(NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION);
        objUsuarioClasificacion.setPasswordEliminarEmpresa(Integer.toString(objGrupoN.getIdGrupo()));
        idUsuario = ejbUsuariosRemote.insertaUsuarioConPermisoAGrupo(objUsuarioClasificacion, objGrupoN.getIdGrupo(), Integer.parseInt(plan));
        if (idUsuario!=0){
            tempLogin = "uc".concat(Integer.toString(objGrupoN.getIdGrupo()))+"t".concat(Integer.toString(idTipoClasificacion))+"id".concat(Integer.toString(idUsuario));
            objUsuarioClasificacion.setLogin(tempLogin);
            exitoUsuario = ejbUsuariosRemote.actualizaUsuario(idUsuario, objUsuarioClasificacion);
            objClasificacionAux.setIdGrupo(objGrupoN.getIdGrupo());
            objClasificacionAux.setIdTipoClasificacion(idTipoClasificacion);
            objClasificacionAux.setCodigo(codigo);
            objClasificacionAux.setDescripcion(descripcion);
            objClasificacionAux.setIdUsuario(idUsuario);
            objClasificacionAux.setIdDependencia(idDependencia);
            exitoClasificacion = ejbGruposRemote.insertaClasificacion(objClasificacionAux);
            if (exitoUsuario && exitoClasificacion){
                resultado = true;
            } else {
                resultado = false;
            }
        }
        return resultado;
    }

    //Duplica los valores de un Arbol Completo de la Tabla CLASIFICACION
    public boolean duplicarArbolClasificacion(int idGrupo, ObjGrupo objGrupoN, String plan) throws SQLException, NamingException, RemoteException {
        boolean resultado = false;
        
        EjbGruposRemote ejbGruposRemote = new sis.ejb.AccesoEJB().inicializaEjbGrupos();
        Hashtable htTipoClasificacion = ejbGruposRemote.traerTiposClasificacion();
        ObjTipoClasificacion objTipoClasificacion1 = (ObjTipoClasificacion)htTipoClasificacion.get("1");
        ObjTipoClasificacion objTipoClasificacion2 = (ObjTipoClasificacion)htTipoClasificacion.get("2");
        ObjTipoClasificacion objTipoClasificacion3 = (ObjTipoClasificacion)htTipoClasificacion.get("3");
        ObjTipoClasificacion objTipoClasificacion4 = (ObjTipoClasificacion)htTipoClasificacion.get("4");
        ObjTipoClasificacion objTipoClasificacion5 = (ObjTipoClasificacion)htTipoClasificacion.get("5");
        ObjTipoClasificacion objTipoClasificacion6 = (ObjTipoClasificacion)htTipoClasificacion.get("6");
        Vector nivelUno = ejbGruposRemote.traerNivelesClasificacion(idGrupo, objTipoClasificacion1.getId(), 0);
        if (nivelUno.size()>0){
            boolean nivelBoolean1 = false;
            for (int i1 = 0; i1 < nivelUno.size(); i1++) {
                ObjClasificacion objClasificacion1 = new ObjClasificacion();
                objClasificacion1 = (ObjClasificacion) (nivelUno.elementAt(i1));
                //System.out.println(objClasificacion1.getCodigo()+"-"+objClasificacion1.getDescripcion()+"-"+objClasificacion1.getIdTipoClasificacion()+"-"+objClasificacion1.getIdDependencia());
                nivelBoolean1 = this.definirNivelClasificacionIndividual(ejbGruposRemote, objGrupoN, plan, objClasificacion1.getCodigo(), objClasificacion1.getDescripcion(), objClasificacion1.getIdTipoClasificacion(), objClasificacion1.getIdDependencia());
                ObjClasificacion objClasificacion1N = new ObjClasificacion();
                if (nivelBoolean1){
                    objClasificacion1N = ejbGruposRemote.buscaClasificacion(objGrupoN.getIdGrupo(), objClasificacion1.getCodigo(), objClasificacion1.getDescripcion(), objClasificacion1.getIdTipoClasificacion(), objClasificacion1.getIdDependencia());
                    //System.out.println("objClasificacion1N: "+objClasificacion1N.getId()+"-"+objClasificacion1N.getIdGrupo()+"-"+objClasificacion1N.getCodigo()+"-"+objClasificacion1N.getDescripcion()+"-"+objClasificacion1N.getIdTipoClasificacion()+"-"+objClasificacion1N.getIdDependencia());
                }
                Vector nivelDos = ejbGruposRemote.traerNivelesClasificacion(idGrupo, objTipoClasificacion2.getId(), objClasificacion1.getId());
                if (nivelDos.size()>0){
                    boolean nivelBoolean2 = false;
                    for (int i2 = 0; i2 < nivelDos.size(); i2++) {
                        ObjClasificacion objClasificacion2 = new ObjClasificacion();
                        objClasificacion2 = (ObjClasificacion) (nivelDos.elementAt(i2));
                        //System.out.println(objClasificacion2.getCodigo()+"-"+objClasificacion2.getDescripcion()+"-"+objClasificacion2.getIdTipoClasificacion()+"-"+objClasificacion2.getIdDependencia());
                        nivelBoolean2 = this.definirNivelClasificacionIndividual(ejbGruposRemote, objGrupoN, plan, objClasificacion2.getCodigo(), objClasificacion2.getDescripcion(), objClasificacion2.getIdTipoClasificacion(), objClasificacion1N.getId());
                        ObjClasificacion objClasificacion2N = new ObjClasificacion();
                        if (nivelBoolean2){
                            objClasificacion2N = ejbGruposRemote.buscaClasificacion(objGrupoN.getIdGrupo(), objClasificacion2.getCodigo(), objClasificacion2.getDescripcion(), objClasificacion2.getIdTipoClasificacion(), objClasificacion1N.getId());
                            //System.out.println("objClasificacion2N: "+objClasificacion2N.getId()+"-"+objClasificacion2N.getIdGrupo()+"-"+objClasificacion2N.getCodigo()+"-"+objClasificacion2N.getDescripcion()+"-"+objClasificacion2N.getIdTipoClasificacion()+"-"+objClasificacion2N.getIdDependencia());
                        }
                        Vector nivelTres = ejbGruposRemote.traerNivelesClasificacion(idGrupo, objTipoClasificacion3.getId(), objClasificacion2.getId());
                        if (nivelTres.size()>0){
                            boolean nivelBoolean3 = false;
                            for (int i3 = 0; i3 < nivelTres.size(); i3++) {
                                ObjClasificacion objClasificacion3 = new ObjClasificacion();
                                objClasificacion3 = (ObjClasificacion) (nivelTres.elementAt(i3));
                                //System.out.println(objClasificacion3.getCodigo()+"-"+objClasificacion3.getDescripcion()+"-"+objClasificacion3.getIdTipoClasificacion()+"-"+objClasificacion3.getIdDependencia());
                                nivelBoolean3 = this.definirNivelClasificacionIndividual(ejbGruposRemote, objGrupoN, plan, objClasificacion3.getCodigo(), objClasificacion3.getDescripcion(), objClasificacion3.getIdTipoClasificacion(), objClasificacion2N.getId());
                                ObjClasificacion objClasificacion3N = new ObjClasificacion();
                                if (nivelBoolean3){
                                    objClasificacion3N = ejbGruposRemote.buscaClasificacion(objGrupoN.getIdGrupo(), objClasificacion3.getCodigo(), objClasificacion3.getDescripcion(), objClasificacion3.getIdTipoClasificacion(), objClasificacion2N.getId());
                                    //System.out.println("objClasificacion3N: "+objClasificacion3N.getId()+"-"+objClasificacion3N.getIdGrupo()+"-"+objClasificacion3N.getCodigo()+"-"+objClasificacion3N.getDescripcion()+"-"+objClasificacion3N.getIdTipoClasificacion()+"-"+objClasificacion3N.getIdDependencia());
                                }
                                Vector nivelCuatro = ejbGruposRemote.traerNivelesClasificacion(idGrupo, objTipoClasificacion4.getId(), objClasificacion3.getId());
                                if (nivelCuatro.size()>0){
                                    boolean nivelBoolean4 = false;
                                    for (int i4 = 0; i4 < nivelCuatro.size(); i4++) {
                                        ObjClasificacion objClasificacion4 = new ObjClasificacion();
                                        objClasificacion4 = (ObjClasificacion) (nivelCuatro.elementAt(i4));
                                        //System.out.println(objClasificacion4.getCodigo()+"-"+objClasificacion4.getDescripcion()+"-"+objClasificacion4.getIdTipoClasificacion()+"-"+objClasificacion4.getIdDependencia());
                                        nivelBoolean4 = this.definirNivelClasificacionIndividual(ejbGruposRemote, objGrupoN, plan, objClasificacion4.getCodigo(), objClasificacion4.getDescripcion(), objClasificacion4.getIdTipoClasificacion(), objClasificacion3N.getId());
                                        ObjClasificacion objClasificacion4N = new ObjClasificacion();
                                        if (nivelBoolean4){
                                            objClasificacion4N = ejbGruposRemote.buscaClasificacion(objGrupoN.getIdGrupo(), objClasificacion4.getCodigo(), objClasificacion4.getDescripcion(), objClasificacion4.getIdTipoClasificacion(), objClasificacion3N.getId());
                                            //System.out.println("objClasificacion4N: "+objClasificacion4N.getId()+"-"+objClasificacion4N.getIdGrupo()+"-"+objClasificacion4N.getCodigo()+"-"+objClasificacion4N.getDescripcion()+"-"+objClasificacion4N.getIdTipoClasificacion()+"-"+objClasificacion4N.getIdDependencia());
                                        }
                                        Vector nivelCinco = ejbGruposRemote.traerNivelesClasificacion(idGrupo, objTipoClasificacion5.getId(), objClasificacion4.getId());
                                        if (nivelCinco.size()>0){
                                            boolean nivelBoolean5 = false;
                                            for (int i5 = 0; i5 < nivelCinco.size(); i5++) {
                                                ObjClasificacion objClasificacion5 = new ObjClasificacion();
                                                objClasificacion5 = (ObjClasificacion) (nivelCinco.elementAt(i5));
                                                //System.out.println(objClasificacion5.getCodigo()+"-"+objClasificacion5.getDescripcion()+"-"+objClasificacion5.getIdTipoClasificacion()+"-"+objClasificacion5.getIdDependencia());
                                                nivelBoolean5 = this.definirNivelClasificacionIndividual(ejbGruposRemote, objGrupoN, plan, objClasificacion5.getCodigo(), objClasificacion5.getDescripcion(), objClasificacion5.getIdTipoClasificacion(), objClasificacion4N.getId());
                                                ObjClasificacion objClasificacion5N = new ObjClasificacion();
                                                if (nivelBoolean5){
                                                    objClasificacion5N = ejbGruposRemote.buscaClasificacion(objGrupoN.getIdGrupo(), objClasificacion5.getCodigo(), objClasificacion5.getDescripcion(), objClasificacion5.getIdTipoClasificacion(), objClasificacion4N.getId());
                                                    //System.out.println("objClasificacion5N: "+objClasificacion5N.getId()+"-"+objClasificacion5N.getIdGrupo()+"-"+objClasificacion5N.getCodigo()+"-"+objClasificacion5N.getDescripcion()+"-"+objClasificacion5N.getIdTipoClasificacion()+"-"+objClasificacion5N.getIdDependencia());
                                                }
                                                Vector nivelSeis = ejbGruposRemote.traerNivelesClasificacion(idGrupo, objTipoClasificacion6.getId(), objClasificacion5.getId());
                                                if (nivelSeis.size()>0){
                                                    boolean nivelBoolean6 = false;
                                                    for (int i6 = 0; i6 < nivelSeis.size(); i6++) {
                                                        ObjClasificacion objClasificacion6 = new ObjClasificacion();
                                                        objClasificacion6 = (ObjClasificacion) (nivelSeis.elementAt(i6));
                                                        //System.out.println(objClasificacion6.getCodigo()+"-"+objClasificacion6.getDescripcion()+"-"+objClasificacion6.getIdTipoClasificacion()+"-"+objClasificacion6.getIdDependencia());
                                                        nivelBoolean6 = this.definirNivelClasificacionIndividual(ejbGruposRemote, objGrupoN, plan, objClasificacion6.getCodigo(), objClasificacion6.getDescripcion(), objClasificacion6.getIdTipoClasificacion(), objClasificacion5N.getId());
                                                        ObjClasificacion objClasificacion6N = new ObjClasificacion();
                                                        if (nivelBoolean6){
                                                            objClasificacion6N = ejbGruposRemote.buscaClasificacion(objGrupoN.getIdGrupo(), objClasificacion6.getCodigo(), objClasificacion6.getDescripcion(), objClasificacion6.getIdTipoClasificacion(), objClasificacion5N.getId());
                                                            //System.out.println("objClasificacion6N: "+objClasificacion6N.getId()+"-"+objClasificacion6N.getIdGrupo()+"-"+objClasificacion6N.getCodigo()+"-"+objClasificacion6N.getDescripcion()+"-"+objClasificacion6N.getIdTipoClasificacion()+"-"+objClasificacion6N.getIdDependencia());
                                                        }
                                                    }
                                                } //Termine 6o. Nivel de Clasificacion
                                            }
                                        } //Termine 5o. Nivel de Clasificacion
                                    }
                                } //Termine 4o. Nivel de Clasificacion
                            }
                        } //Termine 3er. Nivel de Clasificacion
                    }
                } //Termine 2o. Nivel de Clasificacion
            }
        } //Termine 1er. Nivel de Clasificacion
        resultado = true;
        
        return resultado;
    }


    //APARTADO CIERRE DE GRUPO
    public boolean cierreDeGrupo(ObjGrupo objGrupo, String plan, String formaSaldos) throws SQLException, NamingException, RemoteException {
        boolean resultado = false;
        boolean resultadoCierreDeGrupo = false;
        boolean resultadoClasificacion = false;

        EjbGruposRemote ejbGruposRemote         = new sis.ejb.AccesoEJB().inicializaEjbGrupos();
        EjbParametrosRemote ejbParametros       = new sis.ejb.AccesoEJB().inicializaEjbParametros();
        EjbPermisosGrupoRemote ejbPermisosGrupo = new sis.ejb.AccesoEJB().inicializaEjbPermisosGrupo();
        EjbFondosRemote ejbFondos = new sis.ejb.AccesoEJB().inicializaEjbFondos();

        NegGrupos negGrupos = new NegGrupos();

        Hashtable parametros = ejbParametros.obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
        String nombreOriginalGrupo = objGrupo.getNombre();

        //Cambia el valor del Parametro Saldos Finales en Reglas de los Reportes
        if (parametros.get("188").equals("No")) {
            ObjParametro objSaldosFinales = new ObjParametro();
            objSaldosFinales.setIdGrupo(objGrupo.getIdGrupo());
            objSaldosFinales.setTipo(188);
            objSaldosFinales.setValor("Si");
            ejbParametros.actualizarParametro(objSaldosFinales);
        }

        //Cambia el nombre del Grupo
        objGrupo.setNombre(nombreOriginalGrupo+" Liquidada "+ HerramientasFecha.obtenAnio(System.currentTimeMillis()));
        ejbGruposRemote.modificaGrupo(objGrupo);

        //Crear un Nuevo Grupo con el nombre Original del Grupo Anterior
        int idAnalista = ejbPermisosGrupo.buscaPermisoParaUsuarioDeGrupo(objGrupo.getIdGrupo(),Integer.parseInt(plan),NegConstantes.TiposDeUsuarios.ANALISTA);
        if(plan.equals("1")||plan.equals("3")||plan.equals("4")){
            negGrupos.altaGrupo(nombreOriginalGrupo,"","","",objGrupo.getAnioVigencia(),idAnalista,0,plan,"");
        }else{
            negGrupos.altaGrupo(nombreOriginalGrupo,"","","",objGrupo.getAnioVigencia(),0,idAnalista,plan,"");
        }

        //Duplicacion de Parametros Comerciales
        Vector vectorGrupoN = ejbGruposRemote.buscaGrupo(nombreOriginalGrupo, objGrupo.getAnioVigencia());
        ObjGrupo objGrupoN = (ObjGrupo)vectorGrupoN.get(0);
        Hashtable parametrosN = ejbParametros.obtenerParametrosDeGrupo(objGrupoN.getIdGrupo());
        Vector parametrosActualizar = new Vector();
        Enumeration keys = parametrosN.keys();
        while( keys.hasMoreElements() ) {
            Object key = keys.nextElement();
            //Object value = parametrosN.get(key);

            ObjParametro objParametro = new ObjParametro();
            objParametro.setIdGrupo(objGrupoN.getIdGrupo());
            objParametro.setTipo(Integer.parseInt(key.toString()));
            //objParametro.setValor(value.toString());
            if (key.toString().equals("187")){ //Modifica SaldosIniciales Nuevo Grupo
                objParametro.setValor("Si");
            } else if (key.toString().equals("188")){ //Modifica SaldosFinales Nuevo Grupo
                objParametro.setValor("No");
            } else {
                objParametro.setValor(parametros.get(key).toString());
            }
            parametrosActualizar.addElement(objParametro);
        }
        ejbParametros.actualizarParametros(parametrosActualizar);

        //Si es una Caja de Ahorro Flexible, se copia la información de las etiquetas que describen los movimientos
        Hashtable parametrosEtiquetas = ejbParametros.obtenerParametrosEtiquetas(objGrupo.getIdGrupo());
        Enumeration keysParamEtiq = parametrosEtiquetas.keys();
        Vector listaEtiquetas = new Vector();

        Object clavePE;
        Object valorPE;

        while(keysParamEtiq.hasMoreElements()){
            clavePE = keysParamEtiq.nextElement();
            valorPE = parametrosEtiquetas.get(clavePE);

            ObjParametro op = new ObjParametro();
            op.setIdGrupo(objGrupoN.getIdGrupo());
            op.setValor(valorPE.toString());
            op.setTipo(Integer.parseInt(clavePE.toString()));
            listaEtiquetas.add(op);
        }

        //Copiarlos al nuevo Grupo
        ejbParametros.registrarParametrosEtiquetas(listaEtiquetas);

        //Copiar Fondos al nuevo grupo y Relacion Fondos
        /*
        Vector fondosOriginal = ejbFondos.obtenFondos(objGrupo.getIdGrupo(),plan);

        for(int s=0; s<fondosOriginal.size(); s++){
            ObjFondo objFondo = (ObjFondo)fondosOriginal.get(s);
            ejbFondos.insertaFondos(objGrupoN.getIdGrupo(),objFondo.getDetalleFondo(),plan);
        }

        Hashtable relacionFondosOriginal = ejbFondos.obtenRelacionFondos(objGrupo.getIdGrupo());
        Enumeration e = relacionFondosOriginal.elements();
        Vector respFondos = new Vector();
        while( e.hasMoreElements() ){
            ObjRelacionFondo objRelacionFondo = (ObjRelacionFondo)e.nextElement();
            respFondos.add(objRelacionFondo);
        }
        
        ejbFondos.actualizaFondos(objGrupoN.getIdGrupo(),plan,respFondos,"A");
        */

        
        //Traer todos los Participantes del Grupo
        Vector participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesActivosDeUnGrupo(objGrupo.getIdGrupo(), plan);
        //System.out.println("participantes.size():"+participantes.size());
        
        /*
        //En caso de tener un conjunto de Participantes Grande, se dividira por Bloques
        if (participantes.size()>100){
            Vector participantesXBloques = new Vector(); //Bloques de 100 Participantes
            int count=1;
            for (int i=0; i<participantes.size(); i++){
                ObjParticipante objParticipanteTemp = (ObjParticipante)participantes.elementAt(i);
                participantesXBloques.add(objParticipanteTemp);
                if (i+1 == (100*count)){ //Duplica Participantes por Bloques de 100
                    System.out.println("Bloque '"+count+"' de '"+participantesXBloques+"' participantes");
                    resultadoCierreDeGrupo = ejbGruposRemote.cierreDeGrupoAportacion_TraspasoIntegro(participantesXBloques, objGrupo.getIdGrupo(), objGrupoN.getIdGrupo(), plan, formaSaldos);
                    participantesXBloques.clear();
                    count++;
                    if (!resultadoCierreDeGrupo){ //En caso que algun bloque no se ejecute satisfactoriamente, se debera salir del for
                        break;
                    }
                }
            }
            
            if (participantesXBloques.size()>0 && resultadoCierreDeGrupo){ //Duplica los Participantes de los Bloques, en caso de haber participantes restantes y haber ingresado bien los Bloques anteriores
                System.out.println("Ultimo Bloque de '"+participantesXBloques+"' participantes Restantes");
                resultadoCierreDeGrupo = ejbGruposRemote.cierreDeGrupoAportacion_TraspasoIntegro(participantesXBloques, objGrupo.getIdGrupo(), objGrupoN.getIdGrupo(), plan, formaSaldos);
            }
        } else {
            System.out.println("No aplica por Bloques, simplemente se ingresan normalmente por ser participantes.size() < 100");
            resultadoCierreDeGrupo = ejbGruposRemote.cierreDeGrupoAportacion_TraspasoIntegro(participantes, objGrupo.getIdGrupo(), objGrupoN.getIdGrupo(), plan, formaSaldos);
        }
        */
        
        //Metodo del Cierre de Grupo al Duplicar valores tomando en cuenta las Tablas participantes, clasificacionParticipante, cuentas, movimientos, prestamos (incluyendo parametro 'formaSaldos' del Cierre)
        resultadoCierreDeGrupo = ejbGruposRemote.cierreDeGrupoAportacion_TraspasoIntegro(participantes, objGrupo.getIdGrupo(), objGrupoN.getIdGrupo(), plan, formaSaldos);
        
        if (resultadoCierreDeGrupo) { //Si no se completa exitosamente el metodo cierreDeGrupoAportacion_TraspasoIntegro(), NO Duplicara el Arbol de la Tabla CLASIFICACION
            //Apartado del Cierre de Grupo para Duplicar los valores de un Arbol Completo de la Tabla CLASIFICACION
            resultadoClasificacion = this.duplicarArbolClasificacion(objGrupo.getIdGrupo(), objGrupoN, plan);
        }
        
        if (resultadoCierreDeGrupo && resultadoClasificacion) {
            resultado = true;
        }
        
        return resultado;
    }//Temina Metodo public void cierreDeGrupo()
    
}
