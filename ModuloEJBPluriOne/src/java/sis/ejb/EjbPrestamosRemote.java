package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import sis.obj.ObjPrestamo;
import java.util.Vector;
import javax.naming.NamingException;
import sis.obj.ObjParticipante;
import java.util.ArrayList;
import java.util.Hashtable;
import sis.obj.ObjAutorizacionPrestamos;
import sis.obj.ObjInformacionPrestamo;
import sis.obj.ObjPrestamoComplemento;

/**
 * <p>Title: </p>
 * <p>Description: </p>
 * <p>Copyright: Copyright (c) 2006</p>
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbPrestamosRemote extends EJBObject {


	public void insertarPrestamos(ObjPrestamo objPrestamo) throws SQLException,
		NamingException, RemoteException;

	public void insertarPrestamos(Vector prestamos) throws SQLException,
		NamingException, RemoteException;

    public int insertarSolicitudPrestamos(ObjPrestamo objPrestamo, int idGrupo) throws SQLException,
		NamingException, RemoteException;

	public void insertarPrestamosEnMovimientos(Vector prestamos, int idGrupo,long fecha, String plan) throws
		SQLException, NamingException, NumberFormatException, RemoteException, Exception;

    public Vector obtenerReporteDePrestamos(int idGrupo, long fechaInicial, long fechaFinal, int tipo, String estatus, String patronDeClasificacion) throws NamingException, SQLException,RemoteException;

    public Vector obtenerReporteDePrestamos(int idGrupo, long fechaInicial, long fechaFinal, int tipo, String estatus, ArrayList idparticipantes, String patronDeClasificacion) throws NamingException, SQLException,RemoteException;

    public Vector obtenerReporteDePrestamos2(int idGrupo, long fechaInicial, long fechaFinal, String plan, String patronClasificacion) throws NamingException, SQLException,RemoteException;

	public double convierteTasa(double valor, String tipo) throws
		RemoteException;

	public void reparteInteresDePrestamosFA(double totalInteresesPrestamo,
											long fecha, int idGrupo,
											String plan,
											Hashtable saldosParticipantes) throws
		SQLException, NamingException, RemoteException;

	public boolean verificaPrestamosParticipante(int idParticipante, long fecha,
												 int estatus, String plan) throws
		SQLException, NamingException, RemoteException;

	public int obtieneNumeroPrestamosTipo(ObjParticipante objParticipante,
										  int estatus, String plan) throws
		SQLException, NamingException, RemoteException;

	public int obtieneNumeroPrestamosCondedidosOEnEspera(ObjParticipante objParticipante, String plan) throws SQLException, NamingException, RemoteException;
                
	public int obtieneNumeroPrestamosCondedidosOEnEspera(ObjParticipante objParticipante, String plan, int idDescripcion) throws SQLException, NamingException, RemoteException;
        
	public Vector listaPrestamosSolicitados(int idGrupo, int estatus,
											String plan) throws SQLException,
		NamingException, RemoteException;

        public Vector listaPrestamosSolicitadosConRef(int idGrupo, int estatus, String plan) throws SQLException, NamingException, RemoteException;
        
        public ObjPrestamo obtenerInformacionPrestamo(int idGrupo, String plan, int folio, int idCuenta, double monto, long fecha) throws SQLException,NamingException, RemoteException;

	public Vector listaPrestamosSolicitadosParticipantes(int idGrupo, int estatus, String plan, String patronDeClasificacion ) throws SQLException, NamingException,
		RemoteException;
	public void actualizarPrestamo(ObjPrestamo objPrestamo) throws SQLException,
		NamingException, RemoteException;

	public int numeroPrestmosEnInternet(int idGrupo) throws SQLException,
		NamingException, RemoteException;

	public void modificarPrestamos(int idCuenta, double tasa, long fecha) throws SQLException,
		NamingException, RemoteException;

	public void eliminarPrestamo(int idCuenta) throws SQLException,
		NamingException, RemoteException;

	public Vector listaObjPrestamosSolicitados(int idGrupo, int estatus,
											   String plan) throws SQLException,
		NamingException, RemoteException;

    public void enviarMail(String host, String from, String to, String cco, String subject, String message, String cc) throws Exception, RemoteException;
    public void enviarMail(String host, String from, String to, String cco, String subject, String message, String cc,String nombreArchivoConRuta,String nombreArchivoVisualizacion) throws Exception, RemoteException;
    public void enviarMail(String host, String from, String to, String cco, String subject, String message, String cc,String nombreArchivoConRuta,String nombreArchivoVisualizacion,String nombreArchivoConRuta2,String nombreArchivoVisualizacion2) throws Exception, RemoteException;
    
    public void enviarMailLocal(String host, String from, String to, String cc, String subject, String message, String cco, String nombreArchivoConRuta,String nombreArchivoVisualizacion) throws Exception, RemoteException;
    public void enviarMailLocal(String host, String from, String to, String cc, String subject, String message, String cco, String nombreArchivoConRuta,String nombreArchivoVisualizacion,String nombreArchivoConRuta2,String nombreArchivoVisualizacion2) throws Exception, RemoteException;



    public void maximoAPrestarPorCSV(int idGrupo, Vector elementos) throws SQLException, NamingException, RemoteException;

    public String eliminarMontosMaximos(int idGrupo) throws SQLException, NamingException, RemoteException;

    public void procesaSolicitudesDePrestamo(Vector objPrestamos,int estatus) throws SQLException, NamingException, RemoteException;

    public Vector listaPrestamosSolicitadosParticipantesConInfo(int idGrupo, int estatus, String plan, String patronDeClasificacion) throws SQLException,NamingException, RemoteException;

    public Vector obtenerInfPrestamoParticipante(int idGrupo,int idParticipante, int estatus) throws SQLException, NamingException, RemoteException;

    public boolean actualizarInfoPrestamos(Vector prestamos) throws SQLException, NamingException, RemoteException;
    
    public Vector obtenPrestamosPorParticipanteYTipo(long fechaInicio, long fechaFin, double montoMinimo, double montoMaximo, double saldoMinimo, double saldoMaximo, double tasaMinima, double tasaMaxima, int pagos, String formaDeposito, String estatus, String tipoNomina, int idGrupo, String plan, String claveParticipante) throws SQLException, RemoteException, NumberFormatException, NamingException, RemoteException;
    
    public int insertarPrestamos(ObjPrestamo objPrestamo, int idGrupo) throws SQLException, NamingException, RemoteException;
    
    public void insertarPrestamos(Vector prestamos, int idGrupo) throws SQLException, NamingException, RemoteException;

    public Vector obtenerPrestamosNivelAut(int idGrupo, long fechaSelecc1, long fechaSelecc2) throws SQLException, 
            NamingException, RemoteException;
    
    public Vector obtenerInfGralPrestamos(int idGrupo,int estatus,String plan,String seleccionTipo,long fechaSeleccionada,long fechaSeleccionada2) throws SQLException, NamingException, RemoteException;

    public Vector obtenerInfGralPrestamosSeg(int idGrupo,int estatus,String plan,String seleccionTipo,long fechaSeleccionada,long fechaSeleccionada2,String patronClasificacion) throws SQLException, NamingException, RemoteException;

    public void asignarIdDePrestamos() throws SQLException, NamingException, RemoteException;

    public void asignarIdDePrestamosAMovs(int idGrupo,int estatus,String plan) throws SQLException, NamingException, RemoteException;

    public Vector insertarPrestamos2(Vector prestamos, int idGrupo) throws SQLException,NamingException, RemoteException;
    public Vector insertarPrestamos3(Vector prestamos, int idGrupo, long fechaAplicacion) throws SQLException,NamingException, RemoteException;

    public int insertarPrestamos2(ObjPrestamo objPrestamo, int idGrupo) throws SQLException,NamingException, RemoteException;

    public Hashtable obtenerIdentificadoresDePrestamos(int idGrupo, String plan) throws SQLException, NamingException, RemoteException;

    public Hashtable obteneDatDescripcionDePrestamos(int idGrupo, String plan) throws SQLException, NamingException, RemoteException;
    
    public int actualizaInformacionDescripciones(ArrayList prestamos) throws SQLException, NamingException, RemoteException;
    public int actualizaInformacionDescripcionesIDAnterior(ArrayList prestamos) throws SQLException, NamingException, RemoteException;

    public Vector obtenerInfGralPrestamos(int idGrupo,int estatus,int idParticipante,String plan, String orden,String tipoPrestamo) throws SQLException, NamingException, RemoteException;
    public Vector obtenerIdsParticipantesConPrestamo(int idGrupo, String plan) throws SQLException, NamingException, RemoteException;
    public Hashtable obtenerIdParticipantesConPrestamo(int idGrupo, String plan) throws SQLException, NamingException, RemoteException;
    public Hashtable obtenerCronoPagoDePrestamos(int idParticipante, int idGrupo, Vector cronograma) throws NamingException, SQLException, RemoteException;

    public Vector obtenerInfPrestamoParticipanteCuenta(int idGrupo,int idCuenta, int estatus) throws SQLException, NamingException, RemoteException;
    
    public Vector obtenerInfPrestamoUltimosRegistros(int idGrupo,int idPlan, int cantidad) throws SQLException, NamingException, RemoteException;

    public ObjInformacionPrestamo obtenerInfPrestamoParticipantePorId(int idGrupo,int idParticipante, int estatus,int idPrestamo) throws SQLException, NamingException, RemoteException;

    public int getNumeroDePagos(int idCuenta, int idPrestamo) throws SQLException, NamingException, RemoteException;
    
    public Vector obtenerInfGralPrestamosTodos(int idGrupo,int estatus,int idParticipante,String plan,String orden) throws SQLException, NamingException, RemoteException;
    
    public void cancelarSolicitudPrestamo(int idCuenta, int folio, int idPrestamo, long fecha) throws SQLException, NamingException, RemoteException;

    public void insertarSolicitudPrestamosComplemento(ObjPrestamoComplemento objPrestamoComplemento) throws SQLException,NamingException, RemoteException;
    
    public Vector obtenerInfPrestamoPorNominaLiquidacion(int idGrupo,int idParticipante, int estatus) throws SQLException, NamingException, RemoteException;
 
    public Vector getDescuentosProximoPago(int idGrupo, long aFecha) throws SQLException, NamingException, RemoteException;
    
    public Vector getDescuentosProximoPagoTV(int idGrupo, long aFecha) throws SQLException, NamingException, RemoteException;
    
    public Vector obtenerReporteDePrestamosDetalle(int idGrupo, long fechaInicial, long fechaFinal, int tipo, String estatus, String patronDeClasificacion) throws NamingException, SQLException, RemoteException;
    
    public ObjInformacionPrestamo obtenerInfPrestamoPorNominaLiquidacion(int idGrupo,int idParticipante, int estatus, int id) throws SQLException, NamingException, RemoteException;

    public int obtieneNumeroPrestamosCondedidosOEnEsperaAmbosCasos(ObjParticipante objParticipante, String plan) throws SQLException, NamingException, RemoteException;

        public int obtieneNumeroPrestamosCondedidosOEnEsperayLiquidado(ObjParticipante objParticipante, String plan) throws SQLException, NamingException, RemoteException;

    
    public int obtieneNumeroPrestamosCondedidosOEnEsperaAmbosCasos(ObjParticipante objParticipante, String plan, int idDescripcion) throws SQLException, NamingException, RemoteException;
    
    public ObjInformacionPrestamo obtenerInfPrestamoParticipantePorId(int idGrupo,int idParticipante, int idPrestamo) throws SQLException, NamingException, RemoteException;

    public void actualizaInformacionFecha(int id, int numPagosNomina) throws SQLException,NamingException, RemoteException;
    
    public void actualizaInformacionNumPagosPrestamos(int id,int numPagos) throws SQLException,NamingException, RemoteException;
    
    public void actualizaInformacionNumPagosPrestamosSegmentados(int id,int numPagos) throws SQLException,NamingException, RemoteException;
    
    public Vector listaPrestamosSolicitadosParticipantesN1(int idGrupo, int estatus, String plan, String patronDeClasificacion ) throws SQLException, 
        NamingException, RemoteException;
    
    public Vector listaPrestamosSolicitadosParticipantesN2(int idGrupo, int estatus, String plan, String patronDeClasificacion ) throws SQLException, 
        NamingException, RemoteException;
    
    public Vector listaPrestamosSolicitadosParticipantesN3(int idGrupo, int estatus, String plan, String patronDeClasificacion ) throws SQLException, 
        NamingException, RemoteException;
    
    public boolean insertarAutorizacionPrestamos(ObjAutorizacionPrestamos objAutPrestamosAux) throws SQLException, NamingException, RemoteException;
    public Hashtable obtenerIdentificadoresDePrestamosTodos(int idGrupo, String plan) throws SQLException, NamingException, RemoteException;

    public int obtieneEstatusPretamos(int idPrestamo, String estatusPrestamoX) throws SQLException, NamingException, RemoteException;
    
    public boolean actualizaAutorizacionPrestamosN2(ObjAutorizacionPrestamos objAutPrestamosAux) throws SQLException, NamingException, RemoteException;
    
    public boolean actualizaAutorizacionPrestamosN3(ObjAutorizacionPrestamos objAutPrestamosAux) throws SQLException, NamingException, RemoteException;
    
    public boolean actualizarSobretasaPrestamo(Vector datArchivoSobretasa) throws SQLException, NamingException, RemoteException;
    
    public boolean actualizarPagosPrestamo(Vector datArchivoPagos) throws SQLException, NamingException, RemoteException;
    
    public void marcarPrestamosComoPagadosEnPrepago(Vector datArchivoPagos) throws SQLException, NamingException, RemoteException;
    
     public void marcarPrestamosNoIdentificadosComoPagadosEnPrepago(Vector prepagos) throws SQLException, NamingException, RemoteException;
    
    public void marcarPrestamosComoPagados(Vector prestamosPagados) throws SQLException, NamingException, RemoteException;
    
    public Vector obtenerInfGralPrestamos(int idGrupo,int estatus,String plan) throws SQLException, NamingException, RemoteException;
    
    public void marcarPrestamosComoPagadosEnPrepagoBatch(ArrayList prepagos) throws SQLException, NamingException, RemoteException;
    
    public Vector obtenerInfGralPrestamosNoIdentificados(int idGrupo,int estatus,String plan) throws SQLException, NamingException, RemoteException;
    
    public void marcarPrestamosNoIdentificadosComoPagados(Vector prestamosPagados) throws SQLException, NamingException, RemoteException;

}
