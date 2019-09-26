package sis.neg;

import java.sql.SQLException;
import javax.naming.NamingException;
import sis.obj.*;
import java.util.*;
import java.rmi.*;
import sis.dat.DatComboClasificion;
import java.util.Map.Entry;
import org.apache.log4j.Logger;

public class NegClasificacion {

    public NegClasificacion() {
    }

    public static final String[] clasificacionNomina = {"Semanal", "Quincenal", "Mensual"};
    public static final String[] clasificacionNominaFiltros = {"Semanal", "Quincenal", "Mensual", "Catorcenal"};
    public static final String[] clasificacionNominaCompleta = {"No definida", "Semanal", "Quincenal", "Mensual", "Catorcenal"};

    public static final String[] clasificacionContrato = {"Confianza", "Sindicalizados", "Base",
        "Eventual"};
    public static final String[] clasificacionParticipante = {"Socio", "No Socio"};
    public static final String[] clasificacionPuesto = {"Directivo", "Empleado", "Operarios", "Tecnicos", "Administrativo", "Jefes", "Funcionarios"};

    public void crearAccesoRegionesYSucursales(int idGrupo, int plan) throws NamingException, SQLException, RemoteException {
        Vector info = new Vector();

        int usuario = 0;
        info = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().obtenerRegionesYSucursales(idGrupo);

        sis.ejb.EjbUsuariosRemote ejbUsuarios = new sis.ejb.AccesoEJB().inicializaEjbUsuarios();
        Hashtable usuariosExistentes = ejbUsuarios.obtenerUsuariosPorRegion(idGrupo);

        for (int i = 0; i < info.size(); i++) {
            ObjClasificacion oc = (ObjClasificacion) info.get(i);
            usuario = ejbUsuarios.obtenerMaxId() + 1;//para obtener el id que nos deberá regresar y ponerlo como login

            ObjUsuario objUsuario = new ObjUsuario();
            objUsuario.setLogin(sis.neg.NegLogin.generaLoginParticipante("" + usuario, oc.getRegion(), idGrupo));
            objUsuario.setPassword(sis.neg.NegPassword.getPassword(5));
            objUsuario.setTipo(sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION);
            if (oc.getSucursal().length() > 1) {
                objUsuario.setNombre(oc.getRegion() + "-" + oc.getSucursal());
                if (!usuariosExistentes.containsKey(oc.getRegion() + "-" + oc.getSucursal())) {
                    ejbUsuarios.insertaUsuarioConPermisoAGrupo(objUsuario, idGrupo, plan);
                }
            } else {
                objUsuario.setNombre(oc.getRegion());
                if (!usuariosExistentes.containsKey(oc.getRegion())) {
                    ejbUsuarios.insertaUsuarioConPermisoAGrupo(objUsuario, idGrupo, plan);
                }
            }

            oc.setLogin(objUsuario.getLogin());
            oc.setPassword(objUsuario.getPassword());
        }
    }

    public String obtieneClasificacionParticipante(ObjSaldosMovimientosFA osmfa, String paramClasificacion) {
        String clasificacion = "";

        if (osmfa != null) {
            if (osmfa.region != null) {
                if ((!osmfa.region.equals("0") | (osmfa.region.equals("-")))) {
                    clasificacion += paramClasificacion.charAt(2) == '1' ? " >> Region: " + osmfa.region : "";
                }
            }
            if (osmfa.sucursal != null) {
                if (!osmfa.sucursal.equals("0") | osmfa.sucursal.equals("-")) {
                    clasificacion += paramClasificacion.charAt(3) == '1' ? " >> Sucursal: " + osmfa.sucursal : "";
                }
            }
            if (osmfa.nomina != null) {
                if (!osmfa.nomina.equals("0") | osmfa.nomina.equals("-")) {
                    try {
                        clasificacion += paramClasificacion.charAt(4) == '1'
                                ? " >> Nomina: "
                                + clasificacionNomina[Integer.parseInt(osmfa.nomina) - 1]
                                : "";
                    } catch (Exception e) {
                    }
                }
            }
            if (osmfa.contrato != null) {
                if (!osmfa.contrato.equals("0") | osmfa.contrato.equals("-")) {
                    try {
                        clasificacion += paramClasificacion.charAt(5) == '1'
                                ? " >> Contrato: "
                                + clasificacionContrato[Integer.parseInt(osmfa.contrato) - 1]
                                : "";
                    } catch (Exception e) {
                    }
                }
            }
            if (osmfa.tipoParticipante != null) {
                if (!osmfa.tipoParticipante.equals("0") | osmfa.tipoParticipante.equals("-")) {
                    try {
                        clasificacion += paramClasificacion.charAt(6) == '1'
                                ? " >> Tipo de Participante: "
                                + clasificacionParticipante[Integer.parseInt(osmfa.tipoParticipante) - 1] : "";
                    } catch (Exception e) {
                    }
                }
            }
        }
        return clasificacion;
    }

    public Hashtable obtieneClasificacionParticipanteSeg(ObjSaldosMovimientosFA osmfa, String paramClasificacion, int idGrupo, Hashtable parametros, int numeroSegmentosS) throws RemoteException {
        Hashtable resultadoFinal = new Hashtable();

        if (numeroSegmentosS > 0) {
            resultadoFinal = new sis.ejb.AccesoEJB().inicializaEjbGrupos().obtenerEtiquetasDeCodigo("", idGrupo, numeroSegmentosS, osmfa);
        } else {
            resultadoFinal.put("msgSegmento", "");
            resultadoFinal.put("osmfaFinal", osmfa);
        }
        return resultadoFinal;
    }

    public String obtieneClasificacionPartiComprobacion(ObjSaldosMovimientosFA osmfa, String paramClasificacion) {
        String clasificacion = "";
        if (osmfa != null) {
            if (osmfa.region != null) {
                if ((!osmfa.region.equals("0") | (osmfa.region.equals("-")))) {
                    clasificacion += paramClasificacion.charAt(2) == '1' ? osmfa.region + "-" : "";
                }
            }
            if (osmfa.sucursal != null) {
                if (!osmfa.sucursal.equals("0") | osmfa.sucursal.equals("-")) {
                    clasificacion += paramClasificacion.charAt(3) == '1' ? osmfa.sucursal : "";
                }
            } else {
                clasificacion = clasificacion.substring(0, (clasificacion.length() - 1));
            }

            if (clasificacion.charAt(clasificacion.length() - 1) == '-') {
                clasificacion = clasificacion.substring(0, (clasificacion.length() - 1));
            }

        }

        return clasificacion;
    }

    public String obtieneClasificacionParticipante(ObjReportePrestamosTotales osmfa,
            String paramClasificacion) {
        String clasificacion = "";
        if (osmfa != null) {
            if (osmfa.getRegion() != null) {
                if ((!osmfa.getRegion().equals("0") | (osmfa.getRegion().equals("-")))) {
                    clasificacion += paramClasificacion.charAt(2) == '1'
                            ? " >> Region: " + osmfa.getRegion() : "";
                }
            }
            if (osmfa.getSucursal() != null) {
                if (!osmfa.getSucursal().equals("0") | osmfa.getSucursal().equals("-")) {
                    clasificacion += paramClasificacion.charAt(3) == '1'
                            ? " >> Sucursal: " + osmfa.getSucursal() : "";
                }
            }
            if (osmfa.getNomina() != null) {
                if (!osmfa.getNomina().equals("0") | osmfa.getNomina().equals("-")) {
                    try {
                        clasificacion += paramClasificacion.charAt(4) == '1'
                                ? " >> Nomina: "
                                + clasificacionNomina[Integer.parseInt(osmfa.getNomina()) - 1]
                                : "";
                    } catch (Exception e) {
                    }
                }
            }
            if (osmfa.getContrato() != null) {
                if (!osmfa.getContrato().equals("0") | osmfa.getContrato().equals("-")) {
                    try {
                        clasificacion += paramClasificacion.charAt(5) == '1'
                                ? " >> Contrato: "
                                + clasificacionContrato[Integer.parseInt(osmfa.getContrato()) - 1]
                                : "";
                    } catch (Exception e) {
                    }
                }
            }
            if (osmfa.getTipoParticipante() != null) {
                if (!osmfa.getTipoParticipante().equals("0") | osmfa.getTipoParticipante().equals("-")) {
                    try {
                        clasificacion += paramClasificacion.charAt(6) == '1'
                                ? " >> Tipo de Participante: "
                                + clasificacionParticipante[Integer.parseInt(osmfa.getTipoParticipante()) - 1] : "";
                    } catch (Exception e) {
                    }
                }
            }
        }
        return clasificacion;
    }

    public ObjSaldosMovimientosFA completaClasificacionParticipante(ObjSaldosMovimientosFA osmfa) {

        if (osmfa != null) {
            if (osmfa.region != null) {
                if (osmfa.region.equals("0") | osmfa.region.equals("-")) {
                    osmfa.region = "";
                }
            } else {
                osmfa.region = "";
            }
            /*
		if(osmfa.sucursal!=null){
			if (osmfa.sucursal.equals("0")|osmfa.sucursal.equals("-")) {
				osmfa.sucursal = "";
			}
		}else{
                osmfa.sucursal = "";
        }
		if(osmfa.nomina!=null){
			if (osmfa.nomina.equals("0")|osmfa.nomina.equals("-")){
				osmfa.nomina = "";
			}
		}else{
                osmfa.nomina = "";
        }
		if(osmfa.contrato!=null){
		if (osmfa.contrato.equals("0")|osmfa.contrato.equals("-")) {
                osmfa.contrato = "";
			}
		}else{
                osmfa.contrato = "";
        }
		if(osmfa.tipoParticipante!=null){
			if (osmfa.tipoParticipante.equals("0")|osmfa.tipoParticipante.equals("-")) {
				osmfa.tipoParticipante = "";
			}
		}else{
                osmfa.tipoParticipante = "";
        }
             * */
        }
        return osmfa;
    }

    public ArrayList getDescripcionClasificacion(int idGrupo, int tipo) {
        ArrayList arrayDescripcion = new ArrayList();
        try {

            arrayDescripcion = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().getDescripcionClasificacion(idGrupo, tipo);

        } catch (RemoteException ex) {
            Logger.getLogger(NegClasificacion.class).error(ex.getMessage());
        }
        return arrayDescripcion;
    }

    /**
     * By Marco Alvarado - Obtiene el nombre de la clasificación
	 *
     */
    public ArrayList getDescripcionClasificacionConCatalogo(int idGrupo, int tipo) {
        ArrayList arrayDescripcion = new ArrayList();
        try {

            arrayDescripcion = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().getDescripcionClasificacionConCatalogo(idGrupo, tipo);

        } catch (RemoteException ex) {
            Logger.getLogger(NegClasificacion.class).error(ex.getMessage());
        }
        return arrayDescripcion;
    }

    /**
     * By Marco Alvarado - Obtiene el nombre de la clasificación
	 *
     */
    public ArrayList getDescripcionClasificacionConCodigo(int idGrupo, int tipo) {
        ArrayList arrayCodigo = new ArrayList();
        try {

            arrayCodigo = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().getDescripcionClasificacionConCodigo(idGrupo, tipo);

        } catch (RemoteException ex) {
            Logger.getLogger(NegClasificacion.class).error(ex.getMessage());
        }
        return arrayCodigo;
    }

    public ArrayList getDatosCombo(int idGrupo, int tipo) throws SQLException, NamingException, RemoteException {

        ArrayList arrayDescripcion = new ArrayList();

        ArrayList arrayDescripcionConCatalogo = new ArrayList();
        ArrayList arrayDescripcionConCodigo = new ArrayList();
        ArrayList arrayDatosCombo = new ArrayList();

        Hashtable parametrosDeEmpresa = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
        String segmentacionCodigos = (String) parametrosDeEmpresa.get("185");
        sis.ejb.EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();

        arrayDescripcion = new sis.neg.NegClasificacion().getDescripcionClasificacion(idGrupo, tipo);

        // arrayDescripcionRegion=new sis.neg.NegClasificacion().getDescripcionClasificacionRegion(idGrupo,tipo);
        arrayDescripcionConCatalogo = new sis.neg.NegClasificacion().getDescripcionClasificacionConCatalogo(idGrupo, tipo);
        arrayDescripcionConCodigo = new sis.neg.NegClasificacion().getDescripcionClasificacionConCodigo(idGrupo, tipo);
        ArrayList arrayAux = null;
        if (segmentacionCodigos.equals("Si")) {
            arrayAux = arrayDescripcionConCatalogo;
        } else {
            arrayAux = arrayDescripcion;
        }
        for (int dato = 0; dato < arrayAux.size(); dato++) {
            DatComboClasificion datosCombo;
            datosCombo = new DatComboClasificion();
            switch (tipo) {
                case 1:

                    if (segmentacionCodigos.equals("Si")) {
                        //    datosCombo.setCampo(epr.obtenerDatosSegmento(idGrupo, 1, (String)arrayDescripcion.get(dato)));
                        datosCombo.setCampo((String) arrayDescripcionConCatalogo.get(dato));
                        datosCombo.setValor((String) arrayDescripcionConCodigo.get(dato));
                    } else {

                        datosCombo.setCampo((String) arrayAux.get(dato));
                        datosCombo.setValor((String) arrayAux.get(dato));
                    }
                    arrayDatosCombo.add(datosCombo);
                    break;
                case 2:
                    datosCombo = new DatComboClasificion();
                    if (segmentacionCodigos.equals("Si")) {
                        //    datosCombo.setCampo(epr.obtenerDatosSegmento(idGrupo, 2, (String)arrayDescripcion.get(dato)));
                        datosCombo.setCampo((String) arrayDescripcionConCatalogo.get(dato));
                        datosCombo.setValor((String) arrayDescripcionConCatalogo.get(dato));
                    } else {
                        System.out.println("SUCURSAL " + arrayAux.get(dato));
                        datosCombo.setCampo((String) arrayAux.get(dato));
                        datosCombo.setValor((String) arrayAux.get(dato));
                    }
                    arrayDatosCombo.add(datosCombo);
                    break;
                case 3:
                    for (int i = 0; i < NegClasificacion.clasificacionNomina.length; i++) {
                        if (arrayAux.get(dato).equals(String.valueOf(i + 1))) {

                            datosCombo.setCampo(NegClasificacion.clasificacionNomina[i]);
                            datosCombo.setValor((String) arrayAux.get(dato));
                            arrayDatosCombo.add(datosCombo);
                        }
                    }
                    break;
                case 4:
                    for (int i = 0; i < NegClasificacion.clasificacionContrato.length; i++) {
                        if (arrayAux.get(dato).equals(String.valueOf(i + 1))) {
                            datosCombo = new DatComboClasificion();
                            datosCombo.setCampo(NegClasificacion.clasificacionContrato[i]);
                            datosCombo.setValor((String) arrayAux.get(dato));
                            arrayDatosCombo.add(datosCombo);
                        }
                    }
                    break;
                case 5:

                    for (int i = 0; i < NegClasificacion.clasificacionParticipante.length; i++) {
                        if (arrayAux.get(dato).equals(String.valueOf(i + 1))) {
                            datosCombo = new DatComboClasificion();
                            datosCombo.setCampo(NegClasificacion.clasificacionParticipante[i]);
                            datosCombo.setValor((String) arrayAux.get(dato));
                            arrayDatosCombo.add(datosCombo);
                        }
                    }
                    break;
//TODO activar para clasificacion 6o parametro
                /*
									case 6:
									for(int i=0;i<NegClasificacion.clasificacionPuesto.length;i++)
									if(arrayDescripcion.get(dato).equals(String.valueOf(i+1))){
										datosCombo=new DatComboClasificion();
										datosCombo.setCampo(NegClasificacion.clasificacionPuesto[i]);
										datosCombo.setValor((String)arrayDescripcion.get(dato));
										arrayDatosCombo.add(datosCombo);
									}
									break;*/
            }

        }
        return arrayDatosCombo;
    }

    public ArrayList getDatosComboFiltrosClasificacion(int idGrupo, int tipo) throws SQLException, NamingException, RemoteException {

        ArrayList arrayDescripcion = new ArrayList();
        ArrayList arrayDescripcionRegion = new ArrayList();
        ArrayList arrayDescripcionConCatalogo = new ArrayList();
        ArrayList arrayDescripcionConCodigo = new ArrayList();
        ArrayList arrayDatosCombo = new ArrayList();

        Hashtable parametrosDeEmpresa = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
        String segmentacionCodigos = (String) parametrosDeEmpresa.get("185");
        sis.ejb.EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();

        arrayDescripcion = new sis.neg.NegClasificacion().getDescripcionClasificacion(idGrupo, tipo);

        // arrayDescripcionRegion=new sis.neg.NegClasificacion().getDescripcionClasificacionRegion(idGrupo,tipo);
        arrayDescripcionConCatalogo = new sis.neg.NegClasificacion().getDescripcionClasificacionConCatalogo(idGrupo, tipo);
        arrayDescripcionConCodigo = new sis.neg.NegClasificacion().getDescripcionClasificacionConCodigo(idGrupo, tipo);
        ArrayList arrayAux = null;

//                    arrayAux = arrayDescripcionConCatalogo;
        arrayAux = arrayDescripcionConCatalogo;

        for (int dato = 0; dato < arrayAux.size(); dato++) {
            DatComboClasificion datosCombo;
            datosCombo = new DatComboClasificion();
            switch (tipo) {
                case 1:

                    if (segmentacionCodigos.equals("Si")) {
                        //    datosCombo.setCampo(epr.obtenerDatosSegmento(idGrupo, 1, (String)arrayDescripcion.get(dato)));
                        datosCombo.setCampo((String) arrayDescripcionConCatalogo.get(dato));
                        datosCombo.setValor((String) arrayDescripcionConCodigo.get(dato));
                    } else {

                        datosCombo.setCampo((String) arrayAux.get(dato));
                        datosCombo.setValor((String) arrayDescripcionConCodigo.get(dato));
                    }
                    arrayDatosCombo.add(datosCombo);
                    break;
                case 2:
                    datosCombo = new DatComboClasificion();
                    if (segmentacionCodigos.equals("Si")) {
                        //    datosCombo.setCampo(epr.obtenerDatosSegmento(idGrupo, 2, (String)arrayDescripcion.get(dato)));
                        datosCombo.setCampo((String) arrayDescripcionConCatalogo.get(dato));
                        datosCombo.setValor((String) arrayDescripcionConCodigo.get(dato));
                    } else {
                        datosCombo.setCampo((String) arrayAux.get(dato));
                        datosCombo.setValor((String) arrayDescripcionConCodigo.get(dato));
                    }
                    arrayDatosCombo.add(datosCombo);
                    break;
                case 3:
                    for (int i = 0; i < NegClasificacion.clasificacionNominaFiltros.length; i++) {
                        if (arrayAux.get(dato).equals(String.valueOf(i + 1))) {

                            datosCombo.setCampo(NegClasificacion.clasificacionNominaFiltros[i]);
                            datosCombo.setValor((String) arrayDescripcionConCodigo.get(dato));
                            arrayDatosCombo.add(datosCombo);
                        }
                    }
                    break;
                case 4:
                    for (int i = 0; i < NegClasificacion.clasificacionContrato.length; i++) {
                        if (arrayAux.get(dato).equals(String.valueOf(i + 1))) {
                            datosCombo = new DatComboClasificion();
                            datosCombo.setCampo(NegClasificacion.clasificacionContrato[i]);
                            datosCombo.setValor((String) arrayDescripcionConCodigo.get(dato));
                            arrayDatosCombo.add(datosCombo);
                        }
                    }
                    break;
                case 5:

                    for (int i = 0; i < NegClasificacion.clasificacionParticipante.length; i++) {
                        if (arrayAux.get(dato).equals(String.valueOf(i + 1))) {
                            datosCombo = new DatComboClasificion();
                            datosCombo.setCampo(NegClasificacion.clasificacionParticipante[i]);
                            datosCombo.setValor((String) arrayDescripcionConCodigo.get(dato));
                            arrayDatosCombo.add(datosCombo);
                        }
                    }
                    break;
//TODO activar para clasificacion 6o parametro
                /*
									case 6:
									for(int i=0;i<NegClasificacion.clasificacionPuesto.length;i++)
									if(arrayDescripcion.get(dato).equals(String.valueOf(i+1))){
										datosCombo=new DatComboClasificion();
										datosCombo.setCampo(NegClasificacion.clasificacionPuesto[i]);
										datosCombo.setValor((String)arrayDescripcion.get(dato));
										arrayDatosCombo.add(datosCombo);
									}
									break;*/
            }

        }
        return arrayDatosCombo;
    }

    public ArrayList getDatosSucursalPorRegion(int idGrupo, String region) throws SQLException, NamingException, RemoteException {

        ArrayList arrayDescripcion = new ArrayList();
        ArrayList arrayDescripcionRegion = new ArrayList();
        ArrayList arrayDescripcionConCatalogo = new ArrayList();
        ArrayList arrayDescripcionConCodigo = new ArrayList();
        ArrayList arrayDatosCombo = new ArrayList();

        Hashtable parametrosDeEmpresa = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
        String segmentacionCodigos = (String) parametrosDeEmpresa.get("185");
        sis.ejb.EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();

        arrayDescripcion = new sis.neg.NegClasificacion().getDescripcionClasificacion(idGrupo, 1);

        // arrayDescripcionRegion=new sis.neg.NegClasificacion().getDescripcionClasificacionRegion(idGrupo,tipo);
        arrayDescripcionConCatalogo = new sis.neg.NegClasificacion().getDescripcionSucursalConCatalogo(idGrupo, region);
        arrayDescripcionConCodigo = new sis.neg.NegClasificacion().getDescripcionSucursalConCodigo(idGrupo, region);
        ArrayList arrayAux = null;

//                    arrayAux = arrayDescripcionConCatalogo;
        arrayAux = arrayDescripcionConCatalogo;

        for (int dato = 0; dato < arrayAux.size(); dato++) {
            DatComboClasificion datosCombo;
            datosCombo = new DatComboClasificion();
                    datosCombo = new DatComboClasificion();
                    if (segmentacionCodigos.equals("Si")) {
                        //    datosCombo.setCampo(epr.obtenerDatosSegmento(idGrupo, 2, (String)arrayDescripcion.get(dato)));
                        datosCombo.setCampo((String) arrayDescripcionConCatalogo.get(dato));
                        datosCombo.setValor((String) arrayDescripcionConCodigo.get(dato));
                    } else {
                        datosCombo.setCampo((String) arrayAux.get(dato));
                        datosCombo.setValor((String) arrayDescripcionConCodigo.get(dato));
                    }
                    arrayDatosCombo.add(datosCombo);

        }
        return arrayDatosCombo;
    }

    public ArrayList getIdParticipantesConFiltro(int idGrupo, Map parametrosFiltro) {
        ArrayList idsParticipantesFitrados = new ArrayList();
        StringBuffer query = new StringBuffer();
        Hashtable parametroHash = new Hashtable();
        Set set = parametrosFiltro.entrySet();
        Iterator iter = set.iterator();
        while (iter.hasNext()) {
            Entry n = (Entry) iter.next();
            String valor[] = (String[]) n.getValue();
            String nombreParametro = n.getKey().toString();
            parametroHash.put(nombreParametro, valor);
        }
        String region[] = (String[]) parametroHash.get("selectClasificacion1");
        String sucursal[] = (String[]) parametroHash.get("selectClasificacion2");
        String nomina[] = (String[]) parametroHash.get("selectClasificacion3");
        String contrato[] = (String[]) parametroHash.get("selectClasificacion4");
        String participante[] = (String[]) parametroHash.get("selectClasificacion5");
        //TODO activar para clasificacion 6o parametro
        //String puesto[]=(String[])parametroHash.get("selectClasificacion6");
        String seleccionado = getCombosSelecionados(parametroHash);
        String SELECT = "SELECT DISTINCT(c.idparticipante) FROM CLASIFICACIONPARTICIPANTE c,PARTICIPANTES p WHERE "
                + " (c.idparticipante=p.idparticipante"
                + " AND c.idgrupo=p.idgrupo "
                + " AND c.estadoderegistro=1 "
                + " AND p.estadoderegistro=1 "
                + " AND c.idgrupo=" + idGrupo + ")";
        String INTERSECT = " INTERSECT " + SELECT + " AND ";
        StringBuffer queryEjecutar = new StringBuffer();
        int numUnos = 0;
        int numUnosC = 0;
        for (int i = 0; i < seleccionado.length(); i++) {
            if (seleccionado.charAt(i) == '1') {
                numUnos = numUnos + 1;
            }
        }
        numUnosC = numUnos;
        if (numUnosC == 0) {
            query.append(SELECT);
        } else if (numUnosC == 1) {//movi
            query.append(SELECT + " AND ");
        }

        if (seleccionado.charAt(0) == '1') {
            if (numUnos >= 1 & numUnosC != 1) {
                query.append(INTERSECT);
                numUnos--;
            }
            query.append(generaQueryClasificacionTipo(1, region));
        }
        if (seleccionado.charAt(1) == '1') {
            if (numUnos >= 1 & numUnosC != 1) {
                query.append(INTERSECT);
                numUnos--;
            }
            query.append(generaQueryClasificacionTipo(2, sucursal));
        }
        if (seleccionado.charAt(2) == '1') {
            if (numUnos >= 1 & numUnosC != 1) {
                query.append(INTERSECT);
                numUnos--;
            }
            query.append(generaQueryClasificacionTipo(3, nomina));
        }
        if (seleccionado.charAt(3) == '1') {
            if (numUnos >= 1 & numUnosC != 1) {
                query.append(INTERSECT);
                numUnos--;
            }
            query.append(generaQueryClasificacionTipo(4, contrato));
        }
        if (seleccionado.charAt(4) == '1') {
            if (numUnos >= 1 & numUnosC != 1) {
                query.append(INTERSECT);
                numUnos--;
            }
            query.append(generaQueryClasificacionTipo(5, participante));
        }
//TODO activar para clasificacion 6o parametro
/*if (seleccionado.charAt(5) == '1') {
	if (numUnos >=1 & numUnosC != 1) {
		query.append(INTERSECT);
		numUnos--;
	}
	query.append(generaQueryClasificacionTipo(6, puesto));
}*/

        if (numUnosC == 1) {
            queryEjecutar = new StringBuffer(query.toString());
        } else if (numUnosC == 0) {
            queryEjecutar = new StringBuffer(query.toString());
        } else {
            queryEjecutar = new StringBuffer(query.toString().substring(10, query.toString().length()));
        }
        try {
            idsParticipantesFitrados = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().
                    getIdParticipantesConFiltro(queryEjecutar.toString());
        } catch (RemoteException ex) {
            Logger.getLogger(NegClasificacion.class).error(ex.getMessage());
        }
        return idsParticipantesFitrados;
    }

    public Hashtable getIdParticipantesConFiltroNuevo(int idGrupo, Map parametrosFiltro) {
        Hashtable resultado = new Hashtable();
        ArrayList idsParticipantesFitrados = new ArrayList();
        StringBuffer query = new StringBuffer();
        Hashtable parametroHash = new Hashtable();
        Set set = parametrosFiltro.entrySet();
        Iterator iter = set.iterator();
        while (iter.hasNext()) {
            Entry n = (Entry) iter.next();
            String valor[] = (String[]) n.getValue();
            String nombreParametro = n.getKey().toString();
            parametroHash.put(nombreParametro, valor);
        }
        String region[] = (String[]) parametroHash.get("selectClasificacion1");
        String sucursal[] = (String[]) parametroHash.get("selectClasificacion2");
        //String nomina[]=(String[])parametroHash.get("selectClasificacion3");
        //String contrato[]=(String[])parametroHash.get("selectClasificacion4");
        //String participante[]=(String[])parametroHash.get("selectClasificacion5");
        //TODO activar para clasificacion 6o parametro
        //String puesto[]=(String[])parametroHash.get("selectClasificacion6");
        String seleccionado = getCombosSelecionados(parametroHash);
        String SELECT = "SELECT DISTINCT(c.idparticipante) FROM CLASIFICACIONPARTICIPANTE c,PARTICIPANTES p WHERE "
                + " (c.idparticipante=p.idparticipante"
                + " AND c.idgrupo=p.idgrupo "
                + " AND c.estadoderegistro=1 "
                + " AND p.estadoderegistro=1 "
                + " AND c.idgrupo=" + idGrupo + ")";
        String INTERSECT = " INTERSECT " + SELECT + " AND ";
        StringBuffer queryEjecutar = new StringBuffer();
        int numUnos = 0;
        int numUnosC = 0;
        for (int i = 0; i < seleccionado.length(); i++) {
            if (seleccionado.charAt(i) == '1') {
                numUnos = numUnos + 1;
            }
        }
        numUnosC = numUnos;
        if (numUnosC == 0) {
            query.append(SELECT);
        } else if (numUnosC == 1) {//movi
            query.append(SELECT + " AND ");
        }

        if (seleccionado.charAt(0) == '1') {
            if (numUnos >= 1 & numUnosC != 1) {
                query.append(INTERSECT);
                numUnos--;
            }
            query.append(generaQueryClasificacionTipo(1, region));
        }
        if (seleccionado.charAt(1) == '1') {
            if (numUnos >= 1 & numUnosC != 1) {
                query.append(INTERSECT);
                numUnos--;
            }
            query.append(generaQueryClasificacionTipo(2, sucursal));
        }
//	if(seleccionado.charAt(2)=='1'){
//		if(numUnos>=1&numUnosC!=1){
//		query.append(INTERSECT);
//		numUnos--;
//		}
//		query.append(generaQueryClasificacionTipo(3,nomina));
//	}
//	if(seleccionado.charAt(3)=='1'){
//		if(numUnos>=1&numUnosC!=1){
//		query.append(INTERSECT);
//		numUnos--;
//		}
//		query.append(generaQueryClasificacionTipo(4,contrato));
//	}
//	if(seleccionado.charAt(4)=='1'){
//	if(numUnos>=1&numUnosC!=1){
//	query.append(INTERSECT);
//	numUnos--;
//	}
//	query.append(generaQueryClasificacionTipo(5,participante));
//}
//TODO activar para clasificacion 6o parametro
/*if (seleccionado.charAt(5) == '1') {
	if (numUnos >=1 & numUnosC != 1) {
		query.append(INTERSECT);
		numUnos--;
	}
	query.append(generaQueryClasificacionTipo(6, puesto));
}*/

        if (numUnosC == 1) {
            queryEjecutar = new StringBuffer(query.toString());
        } else if (numUnosC == 0) {
            queryEjecutar = new StringBuffer(query.toString());
        } else {
            queryEjecutar = new StringBuffer(query.toString().substring(10, query.toString().length()));
        }
        try {
            idsParticipantesFitrados = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().
                    getIdParticipantesConFiltro(queryEjecutar.toString());
        } catch (RemoteException ex) {
            Logger.getLogger(NegClasificacion.class).error(ex.getMessage());
        }

        resultado.put("idsParticipantesFitrados", idsParticipantesFitrados);
        resultado.put("queryEjecutar", queryEjecutar.toString());

        return resultado;
    }

    public String generaQueryClasificacionTipo(int tipo, String parametro[]) {
        StringBuffer queryDinamicoParametro = new StringBuffer();
        /*si tra mas de dos  seleccionados*/
        if (parametro != null) {

            if (parametro.length >= 2) {
                queryDinamicoParametro.append("((");
                for (int i = 0; i < parametro.length; i++) {
                    queryDinamicoParametro.append(" c.descripcion='" + parametro[i] + "' ");
                    if (i == parametro.length - 1) {
                        continue;
                    } else if (i < parametro.length) {
                        queryDinamicoParametro.append(" or ");
                    }
                }
                queryDinamicoParametro.append(")");
                queryDinamicoParametro.append("and c.tipo=" + tipo + ")");
            } else {
                if (!parametro[0].equals("0")) {
                    queryDinamicoParametro.append("(c.descripcion='" + parametro[0] + "' ");
                    queryDinamicoParametro.append("and c.tipo=" + tipo + ")");
                }
            }
        }
        return queryDinamicoParametro.toString();
    }

    public String getCombosSelecionados(Hashtable parametroHash) {
        String combos = "";
        String region[] = (String[]) parametroHash.get("selectClasificacion1");
        String sucursal[] = (String[]) parametroHash.get("selectClasificacion2");
//String nomina[]=(String[])parametroHash.get("selectClasificacion3");
//String contrato[]=(String[])parametroHash.get("selectClasificacion4");
//String participante[]=(String[])parametroHash.get("selectClasificacion5");
//TODO activar para clasificacion 6o parametro
//String puesto[]=(String[])parametroHash.get("selectClasificacion6");
        if (!region[0].equals("0")) {
            combos += "1";
        } else {
            combos += "0";
        }
        if (!sucursal[0].equals("0")) {
            combos += "1";
        } else {
            combos += "0";
        }
//if(!nomina[0].equals("0")){combos+="1";}else{combos+="0";}
//if(!contrato[0].equals("0")){combos+="1";}else{combos+="0";}
//if(!participante[0].equals("0")){combos+="1";}else{combos+="0";}
//TODO activar para clasificacion 6o parametro
//if(!puesto[0].equals("0")){combos+="1";}else{combos+="0";}

        return combos;
    }

    /**
     *
     * @param idGrupo
     * @param parametros
     * @return resultado
     *
     * Este método determina cuantos niveles de segmentación serán tomados en
     * cuanta para los accesos de los clientes
     */
    public int obtenerLimiteClasificacion(int idGrupo, Hashtable parametros) {
        int resultado = 0;

        String segmentos = "000000";
        if (!parametros.get("93").equals("No")) {
            segmentos = ((String) parametros.get("93")).substring(2, 8);
        }

        if (segmentos.charAt(5) == '1') {
            resultado = 6;
        } else if (segmentos.charAt(4) == '1') {
            resultado = 5;
        } else if (segmentos.charAt(3) == '1') {
            resultado = 4;
        } else if (segmentos.charAt(2) == '1') {
            resultado = 3;
        } else if (segmentos.charAt(1) == '1') {
            resultado = 2;
        } else if (segmentos.charAt(0) == '1') {
            resultado = 1;
        }
        return resultado;
    }

    public String obtenerPatronClasificacion(int idGrupo, Hashtable parametros) {
        String resultado = "";

        return resultado;
    }

    public ArrayList getDescripcionSucursalConCatalogo(int idGrupo, String region) {
        ArrayList arrayDescripcion = new ArrayList();
        try {

            arrayDescripcion = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().getDescripcionSucursalConCatalogo(idGrupo, region);

        } catch (RemoteException ex) {
            Logger.getLogger(NegClasificacion.class).error(ex.getMessage());
        }
        return arrayDescripcion;
    }

    public ArrayList getDescripcionSucursalConCodigo(int idGrupo, String region) {
        ArrayList arrayCodigo = new ArrayList();
        try {

            arrayCodigo = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().getDescripcionSucursalConCodigo(idGrupo, region);

        } catch (RemoteException ex) {
            Logger.getLogger(NegClasificacion.class).error(ex.getMessage());
        }
        return arrayCodigo;
    }

}
