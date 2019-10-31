package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import sis.obj.ObjParticipante;
import java.util.Vector;
import sis.obj.ObjParticipanteCuenta;
import javax.naming.NamingException;
import sis.dat.*;
import java.util.Hashtable;
import sis.obj.ObjGrupo;
import java.util.ArrayList;
import sis.obj.ObjDeposito;

/**
 * <p>Title: </p>
 * <p>Description: </p>
 * <p>Copyright: Copyright (c) 2006</p>
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbParticipantesRemote extends EJBObject {


         public Vector [] traerSeccionParticipantesYcuentasDeUnGrupoFiltroIDS(int idGrupo, String plan, int pagInicio, int pagFinal,String consultaIdsParticipante) throws SQLException, NamingException, RemoteException;
    
	public ObjParticipante buscaParticipante(int idParticipante) throws
		SQLException, NamingException, RemoteException;

	public ObjParticipante buscaParticipantePorCuenta(int idCuenta) throws
		SQLException, NamingException, RemoteException;

	public ObjParticipante buscaParticipantePorClave(String claveParticipante,
		int idGrupo) throws SQLException, NamingException, RemoteException;
        
	public ObjParticipante buscaIdParticipanteYCuentaPorClave(String claveParticipante,
		int idGrupo) throws SQLException, NamingException, RemoteException;

	public boolean buscaClaveParticipante(String claveParticipante, int idGrupo) throws
		SQLException, NamingException, RemoteException;

	public boolean buscaParticipante(String login) throws SQLException,
		NamingException, RemoteException;

	public boolean buscaIdParticipante(String id) throws SQLException,
		NamingException, RemoteException;

	public boolean buscaIdParticipanteActivo(String id, String patronClasificacion) throws SQLException,
		NamingException, RemoteException;

	public boolean buscaClaveParticipante(int clave, int idGrupo) throws
		SQLException, NamingException, RemoteException;

	public String traeLogin(int idParticipante) throws SQLException,
		NamingException, RemoteException;

        public Hashtable traerLosBancos() throws SQLException, NamingException,RemoteException;
        
        public Hashtable traerLosBancosPorNombre() throws SQLException, NamingException,RemoteException;
        
	public boolean existeOtroLoginIgual(String login, int idParticipante) throws
		SQLException, NamingException, RemoteException;

	public ObjParticipante buscaParticipante(String login, String password) throws
		SQLException, NamingException, RemoteException;
        
        public ObjParticipante buscaParticipanteConGrupo(String login, String password, String idGrupo) throws
		SQLException, NamingException, RemoteException;

	public Vector traerTodosLosParticipantes() throws SQLException,
		NamingException, RemoteException;

	public Vector traerTodosLosParticipantes(String[] lista) throws
		SQLException, NamingException, RemoteException;

	public Vector traerListaParticipantesGrupoPaginado(int idGrupo, String plan,
		int pagina, int tamanioDePagina, String orden, String estatus) throws SQLException,
		NamingException, RemoteException;

	public Vector traerListaParticipantesGrupoPaginado(int idGrupo, String plan,
		int pagina, int tamanioDePagina, String criterioDeBusqueda,
		String criterio, String orden, String estatus ) throws SQLException, NamingException,
		RemoteException;

	public Vector traerTodosLosParticipantesDeUnGrupo(int idGrupo, String plan) throws
		SQLException, NamingException, RemoteException;

	public Vector[] traerTodosLosParticipantesYcuentasDeUnGrupoFiltro(int
		idGrupo, String plan, ArrayList arrayIds) throws SQLException,
		NamingException, RemoteException;

	public Vector[] traerTodosLosParticipantesYcuentasDeUnGrupo(int idGrupo,
		String plan) throws SQLException, NamingException, RemoteException;

	public Vector[] traerSeccionParticipantesYcuentasDeUnGrupoFiltro(int
		idGrupo, String plan, int pagInicio, int pagFinal, ArrayList arrayIds) throws
		SQLException, NamingException, RemoteException;

	public Vector[] traerSeccionParticipantesYcuentasDeUnGrupo(int idGrupo,
		String plan, int pagInicio, int pagFinal, String patronClasificacion) throws SQLException,
		NamingException, RemoteException;

	public Vector traerListaParticipantesSeleccionadaPorId(Vector participantes,
		int idGrupo) throws SQLException, NamingException, RemoteException;

	public Vector traerListaParticipantesPorIdConInfMov(Vector participantes,
		int idGrupo, int tipo) throws SQLException, NamingException,
		RemoteException;

	public Vector traerListaParticipantesGrupo(int idGrupo, String plan) throws
		SQLException, NamingException, RemoteException;

	public Vector traerTodosLosParticipantesActivosDeUnGrupo(int idGrupo,
		String plan) throws SQLException, NamingException, RemoteException;
        
	public Vector getClavesActivasDeUnGrupo(int idGrupo, String plan) throws SQLException, NamingException, RemoteException;

        public Vector traerTodosLosParticipantesActivosDeUnGrupoPorClaveASC(int idGrupo,
		String plan) throws SQLException, NamingException, RemoteException;

	public Vector traerTodosLosParticipantesActivosDeUnGrupoPorLetra(int
		idGrupo, String plan, String letra) throws SQLException,
		NamingException, RemoteException;

	public Vector traerTodosLosParticipantesActivosDeUnGrupoPorClave(int
		idGrupo, String plan, String clave) throws SQLException,
		NamingException, RemoteException;

	public Vector traerTodosLosParticipantesActivosDeUnGrupoConOrden(int
		idGrupo, String plan, String orden, String patronClasificacion) throws SQLException,
		NamingException, RemoteException;

	public Vector traerTodosLosParticipantesActivosDeUnGrupoPaginado(int
		idGrupo, String plan, int pagina, int tamanioDePagina, String orden) throws
		SQLException, NamingException, RemoteException;

	public Vector traerListaParticipantesActivos(int idGrupo, String plan) throws
		SQLException, NamingException, RemoteException;

	public Vector traerTodosLosParticipantesConPrestamo(int estatusPrestamo,
		int idGrupo, String plan) throws SQLException, NamingException,
		RemoteException;

        public Vector traerTodosLosParticipantesEliminadosDeUnGrupo(int idGrupo,
		String plan) throws SQLException, NamingException, RemoteException;

	public String actualizaParticipante(ObjParticipante objParticipante) throws
		SQLException, NamingException, RemoteException;

	public void eliminaParticipante(int idParticipante) throws SQLException,
		NamingException, RemoteException;

	public Vector obtenParticipantes(int idGrupo, int plan) throws SQLException,
		NamingException, RemoteException;

	public Vector obtenParticipante(int idParticipante, String plan) throws
		SQLException, NamingException, RemoteException;

	public int obtenNumeroParticipantes(int idGrupo, String plan) throws
		SQLException, NamingException, RemoteException;

	public Vector obtenIdCuentas(Vector participantes) throws SQLException,
		NamingException, RemoteException;

	public void cambiarParticipantesAGrupo(String[] lista, String idGrupoNuevo) throws
		SQLException, NamingException, RemoteException;

	public int numeroParticipantesActivos(int idGrupo, String plan) throws SQLException, NamingException, RemoteException;

        public int numeroParticipantesActivosAFecha(int idGrupo,String plan,long fecha) throws SQLException, NamingException, RemoteException;

	public boolean buscaClaveParticipante2(String claveParticipante) throws
		SQLException, NamingException, RemoteException;

	public boolean siEncontroPagina(int idGrupo, String plan, int pagina,
									int tamanioDePagina) throws SQLException,
		NamingException, RemoteException;

	public int traerNumeroDePaginas(int tamanioDePagina, int idGrupo,
									String plan) throws SQLException,
		NamingException, RemoteException;

	public int traerNumeroDePaginas(int tamanioDePagina, int idGrupo,
									String plan, String criterioDeBusqueda,
									String criterio) throws SQLException,
		NamingException, RemoteException;

	public ObjParticipanteCuenta buscaParticipanteConCuenta(String
		claveParticipante, int idGrupo, String plan, String identificador) throws
		SQLException, NamingException, RemoteException;

	public int buscaIdParticipantePorClave(String claveParticipante,
										   int idGrupo, String plan) throws
		SQLException, NamingException, RemoteException;

	public ObjParticipante buscaObjParticipantePorClave(String
		claveParticipante, int idGrupo, String plan) throws SQLException,
		NamingException, RemoteException;

	public boolean buscaClaveParticipante(String claveParticipante, int idGrupo,
										  String plan) throws SQLException,
		NamingException, RemoteException;

	public boolean buscaClaveParticipanteActivo(String claveParticipante, int idGrupo, String plan, String patronClasificacion) throws
		SQLException, NamingException, RemoteException;

	public boolean buscaClaveParticipante(int clave, int idGrupo, String plan) throws
		SQLException, NamingException, RemoteException;

	public Vector traerTodosLosParticipantesConPrestamoConOrdenYRef(int
		estatusPrestamo, int idGrupo, String plan, String orden) throws
		SQLException, NamingException, RemoteException;

        public Vector traerTodosLosParticipantesConPrestamoConOrden(int
		estatusPrestamo, int idGrupo, String plan, String orden) throws
		SQLException, NamingException, RemoteException;

	public Vector traerParticipantesDeUnGrupoUltimaAportacion(int idGrupo,
		String plan) throws SQLException, NamingException, RemoteException;

	public ObjParticipante buscaParticipante(int idGrupo, String idEmpleado,
											 boolean buscarPorClave) throws
		SQLException, NamingException, RemoteException;

	public ObjParticipante buscaObjParticipante(int idGrupo, String idEmpleado,
												String plan,
												boolean buscarPorClave) throws
		SQLException, NamingException, RemoteException;

	public ObjParticipante buscaObjParticipantePorId(String idParticipante,
		int idGrupo, String plan) throws SQLException, NamingException,
		RemoteException;
        
	public String buscaNombreParticipantePorId(String idParticipante,
		int idGrupo, String plan) throws SQLException, NamingException,
		RemoteException;

	public Vector buscaParticipantesConCuenta(int idGrupo, String plan) throws
		SQLException, NamingException, RemoteException;

	public Vector buscaParticipantesVirtuales(int idGrupo) throws SQLException,
		NamingException, RemoteException;

	public DatClasificacionParticipante traeDatClasificacionParticipante(int
		idParticipante) throws SQLException, NamingException, RemoteException;

	public Hashtable traeDatClasificacionParticipante(ObjGrupo objGrupo) throws
		SQLException, NamingException, RemoteException;

    public Hashtable traeInformacionParticipantePorGrupo(int idGrupo) throws SQLException, NamingException, RemoteException;

    public DatInformacionParticipante traeInformacionParticipante(int idParticipante) throws SQLException, NamingException, RemoteException;

	public Vector traerTodosParticipantesGrupoPaginado(int idGrupo, String plan,
		int pagina, int tamanioDePagina, String orden, String estatus) throws SQLException,
		NamingException, RemoteException;

	public Vector traerTodosParticipantesGrupoPaginado(int idGrupo, String plan,
		int pagina, int tamanioDePagina, String criterioDeBusqueda,
		String criterio, String orden, String estatus) throws SQLException, NamingException,
		RemoteException;

	public int traerNumeroDePaginasDepositosExtraordinarios(int tamanioDePagina,
		int idGrupo, String plan) throws SQLException, NamingException,
		RemoteException;

	public boolean revisionClasificaciones(int tipo) throws SQLException,
		NamingException, RemoteException;

	public boolean revisionClasificaciones(int tipo, int idGrupo, String plan) throws
		SQLException, NamingException, RemoteException;

	public boolean actualizaInformacionParticipantes(ArrayList participantes,
		int idGrupo) throws SQLException, NamingException, RemoteException;

	public ArrayList getDescripcionClasificacion(int idGrupo, int tipo) throws
		RemoteException;
       
        /**
	 * By Marco Alvarado
         * - Obtiene el nombre de la clasificación
	 * */
	public ArrayList getDescripcionClasificacionConCatalogo(int idGrupo, int tipo) throws
		RemoteException;
        /**
	 * By Marco Alvarado
         * - Obtiene el codigo de la clasificación
	 * */
	public ArrayList getDescripcionClasificacionConCodigo(int idGrupo, int tipo) throws
		RemoteException;

	public ArrayList getIdParticipantesConFiltro(String query) throws
		RemoteException;

    public Hashtable obtenBeneficiosAdquiridosParticipanteAfecha(int idParticipante,long fechaLiq)
            throws RemoteException;
      
    public Vector traerTodosParticipantesGrupoSegmentado(int idGrupo, String plan, String criterioDeBusqueda, String criterio, String orden, long fechaInicio, long fechaFin, String[] tiposMov, double montoMinimo, double montoMaximo, double saldoMinimo, double saldoMaximo) throws SQLException, NamingException, RemoteException;
    
    public Vector traerTodosLosParticipantesActivosDeUnaLista(int idGrupo, String plan, ArrayList arrayIds, int pagina, int tamanioDePagina) throws SQLException, NamingException, RemoteException;

    public String verificaParticipantes(Vector participantes, int idGrupo) throws RemoteException;
    
    public boolean actualizarParticipantes(Vector participantes) throws RemoteException;
    
    public boolean ingresaActualizaFechasDeIngreso(ArrayList participantes, int idGrupo, String plan, int[] tipos) throws SQLException, NamingException, RemoteException;
    public boolean ingresaActualizaInfoParticipantes(ArrayList participantes, int idGrupo, String plan, int[] tipos) throws SQLException, NamingException, RemoteException;
    public boolean eliminaFechasDeIngreso(ArrayList participantes, int idGrupo, String plan, int[] tipos) throws SQLException, NamingException, RemoteException;
    public String buscaInformacionDeParticipante(String claveParticipante, int idGrupo, String plan, int idTipo) throws SQLException, NamingException, RemoteException;
    public ArrayList buscaDescuentosDeParticipantes(int idGrupo) throws SQLException, NamingException, RemoteException;
    public boolean actualizaInformacionParticipante(int idParticipante, int idTipo, String valor) throws SQLException, NamingException, RemoteException;
    
    public boolean actualizaClabeYBanco(ArrayList participantes, int idGrupo) throws SQLException, NamingException, RemoteException;
    
    public DatInformacionParticipante buscaClabeYBancoParticipante(int idParticipante) throws SQLException, NamingException, RemoteException;
    
    public boolean actualizaClabeYBanco(DatInformacionParticipante datInformacionParticipante, boolean insertar) throws SQLException, NamingException, RemoteException;

    public boolean existeBanco(String banco) throws SQLException, NamingException, RemoteException;

    public Vector traerTodosLosBancos() throws SQLException, NamingException, RemoteException;

    public Hashtable traerBancos() throws SQLException, NamingException, RemoteException;

    public Vector participantesBaseDePrestamos(int idGrupo, String plan) throws SQLException, NamingException, RemoteException;

    public boolean actualizaAccesoParticipantes(int idGrupo, String datosID[], String datosLogin[], String datosPassword[], String cambioEstatus[]) throws NamingException, SQLException, RemoteException;

    public int[] buscaIdParticipantesActivos(int idParticipante,int idGrupo) throws SQLException, NamingException, RemoteException;

    public Vector buscaParticipantesDependientesXPrestamo(int idparticipante, int idGrupo) throws SQLException, NamingException, RemoteException;

    public Hashtable traerClabeEInformacionParticipante(Vector participantes) throws SQLException, NamingException, RemoteException;

    public Hashtable traerTodosLosParticipantesDeUnGrupo(int idGrupo, String plan, String estatus) throws SQLException, NamingException, RemoteException;

    public boolean actualizarIdentificadoresParticipantes(Hashtable participantes, int idGrupo) throws SQLException, NamingException, RemoteException;

    	public Vector [] traerSeccionParticipantesYcuentasDeUnGrupoFiltroN(int idGrupo, String plan, int pagInicio, int pagFinal,ArrayList arrayIds,String consultaIds) throws SQLException, NamingException , RemoteException;

        public Vector traerTodosLosParticipantesActivosDeUnaListaN(int idGrupo, String plan, ArrayList arrayIds, int pagina, int tamanioDePagina,String consultaIds) throws SQLException, NamingException , RemoteException;

        public Hashtable traerClaverPorIdCuenta(int idGrupo, String plan) throws SQLException, NamingException, RemoteException;

        public Vector obtenerRegionesYSucursales(int idGrupo) throws NamingException, SQLException, RemoteException;
        
        public String verificaEliminarParticipantes(Vector participantes, int idGrupo)
                throws RemoteException;

        public Vector obtieneEliminarParticipantes(Vector participantes, int idGrupo)
                throws RemoteException;

        public boolean actualizaEliminarParticipantes(Vector participantes, int idGrupo)
                throws RemoteException;

        public boolean recuperarParticipantesEliminados(Vector participantes, int idGrupo)
                throws RemoteException;

    public int obtenNumeroParticipantesDeSegmento(int idGrupo, String plan, String patronClasificacion) throws SQLException, NamingException,RemoteException;

    public Vector traerListaParticipantesGrupoPaginadoSeg(int idGrupo, String plan, int pagina, int tamanioDePagina, String orden, String estatus,String patronClasificacion) throws SQLException, NamingException,RemoteException;

    public Vector traerListaParticipantesGrupoPaginadoSeg(int idGrupo, String plan, int pagina, int tamanioDePagina, String criterioDeBusqueda, String criterio, String orden,String estatus,String patronClasificacion) throws SQLException, NamingException,RemoteException;

    public int traerNumeroDePaginasSeg(int tamanioDePagina, int idGrupo, String plan,String patronClasificacion) throws SQLException, NamingException,RemoteException;

    public int traerNumeroDePaginasSeg(int tamanioDePagina, int idGrupo, String plan, String criterioDeBusqueda, String criterio,String patronClasificacion) throws SQLException, NamingException,RemoteException;

    public Vector traerTodosLosParticipantesDeUnGrupoSeg(int idGrupo, String plan, String patronClasificacion) throws SQLException, NamingException,RemoteException;

    public ArrayList getDescripcionClasificacionSeg(int idGrupo,int tipo)throws RemoteException;

    public String obtenerDatosSegmento(int idGrupo, int idTipo, String codigo)throws RemoteException;

    public boolean actualizaInfoPrestamosUniversal(DatValCalculadoraUniversal datValCalculadoraUniversal, int idGrupo, String plan) throws SQLException, NamingException,RemoteException;

    public DatValCalculadoraUniversal obtenerValoresCalculadoraUniversal(int idParticipante) throws SQLException, NamingException, RemoteException;

    public Vector traerTodosLosParticipantesDeUnGrupoEstatus(int idGrupo, String plan,String estatus) throws SQLException, NamingException, RemoteException;

    public Vector traerParticipantesActDeUnGrupo(int idGrupo, String plan) throws SQLException, NamingException, RemoteException;

    public Hashtable traerNombreBancos(int idGrupo) throws SQLException,NamingException,RemoteException;
    
    public Vector traerParticipantesActDeUnGrupoSeg(int idGrupo, String plan, String patronClasificacion) throws SQLException, NamingException, RemoteException;

    public ObjParticipante buscaParticipanteAgregaCuenta(int idParticipante) throws SQLException, NamingException, RemoteException;

    public boolean asignaMenorFechaUnificacion(int idParticipanteAnterior,int idParticipanteNuevo) throws NamingException,SQLException, RemoteException;
    
        public Hashtable buscaParticipantesActivosporId(int idGrupo,String plan) throws SQLException, NamingException, RemoteException;
        
        public Hashtable buscaParticipantesActivosporClave(int idGrupo,String plan) throws SQLException, NamingException, RemoteException;
    
    public Hashtable buscaObjParticipantes(int idGrupo, String plan, boolean buscarPorClave) throws SQLException, NamingException, RemoteException;
    
    public Hashtable buscaObjParticipantesPorClave(int idGrupo, String plan) throws SQLException, NamingException, RemoteException;
    
    public Hashtable buscaObjParticipantesPorId(int idGrupo, String plan) throws SQLException, NamingException, RemoteException;

    public boolean actualizaInfoAdicional(Vector participantes) throws SQLException, NamingException, RemoteException;
    
    public boolean eliminaInfoAdicional(Vector participantes) throws SQLException, NamingException, RemoteException;

    public Vector traeInformacionParticipante(int idGrupo, int plan) throws SQLException, NamingException, RemoteException;
    
    public boolean actualizaInfoAdicionalEdpecifica(int idParticipante, int id_tipo, String valor) throws SQLException, NamingException, RemoteException;
    
    public boolean actualizarContrasenia(int idParticipante, String contraseniaNueva)throws RemoteException;

    public boolean reiniciarContrasenia(int idParticipante,int idGrupo) throws SQLException, NamingException, RemoteException;

    public boolean insertaDeposito(ObjDeposito objDeposito) throws SQLException, NamingException, RemoteException;
    
    public Vector getDepositos(int idGrupo, String plan, long fechaInicial, long fechaFinal) throws SQLException, NamingException, RemoteException;
    
    public boolean ingresaActualizaInfoOrdinarios(ArrayList participantes, int idGrupo, String plan, int[] tipos) throws SQLException, NamingException, RemoteException;
    
    public String obtenerValorBanco(int idParticipante) throws SQLException, NamingException, RemoteException;
    
    public String obtenerClabeParticipante(int idParticipante) throws SQLException, NamingException, RemoteException;
    
    public Vector[] traerSeccionParticipantesYcuentasDeUnGrupoFiltroIDS_Orden(int idGrupo, String plan, int pagInicio, int pagFinal, String consultaIdsParticipante,String orden) throws SQLException, NamingException, RemoteException;

    public Vector [] traerSeccionParticipantesYcuentasDeUnGrupoFiltroN_Orden(int idGrupo, String plan, int pagInicio, int pagFinal,ArrayList arrayIds,String consultaIds,String orden) throws SQLException, NamingException, RemoteException;
    
    public Vector [] traerSeccionParticipantesYcuentasDeUnGrupo_Orden(int idGrupo, String plan, int pagInicio, int pagFinal, String patronClasificacion,String orden) throws SQLException, NamingException, RemoteException;

    public Vector [] traerTodosLosParticipantesYcuentasDeUnGrupo_Orden(int idGrupo, String plan,String orden) throws SQLException, NamingException, RemoteException;

    public Vector [] traerSeccionParticipantesYcuentasDeUnGrupoFiltro_Orden(int idGrupo, String plan, int pagInicio, int pagFinal,ArrayList arrayIds,String orden) throws SQLException, NamingException, RemoteException;
    
    public boolean actualizaAguinaldo(ArrayList participantes, int idGrupo) throws SQLException, NamingException, RemoteException;
    
    public ArrayList getDescripcionSucursalConCatalogo(int idGrupo, String region) throws RemoteException;
        
    public ArrayList getDescripcionSucursalConCodigo(int idGrupo, String region) throws RemoteException;
    
    public void nuevosTiposInformacionParticipante() throws SQLException, NamingException,RemoteException;
    
    public boolean actualizaClabeYBancoSeparado(ArrayList participantes, int idGrupo, boolean esClave) throws SQLException, NamingException,RemoteException;
        
    public String verificaRecuperarParticipantes(Vector participantes, int idGrupo) throws RemoteException;
    
    public Hashtable mapaClasificacionesPorDescripcion(int idGrupo,int tipo) throws RemoteException;
        
}