package sis.ejb;

import java.rmi.*;
import java.sql.PreparedStatement;
import javax.ejb.*;
import java.sql.SQLException;
import java.util.Hashtable;
import java.util.Vector;
import java.util.ArrayList;
import javax.naming.NamingException;
import sis.obj.ObjElementoPago;
import sis.obj.ObjPrepago;

/**
 * <p>Title: </p>
 * <p>Description: </p>
 * <p>Copyright: Copyright (c) 2006</p>
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbPrepagosRemote extends EJBObject {


	public double verificaPrestamosParticipante(String claveParticipante,int idGrupo, String plan,Hashtable parametros,int idReferencia, int validarReferencia) throws SQLException, NamingException, RemoteException;

	public double verificaPrestamosParticipanteLista(String claveParticipante,int idGrupo, String plan,int idReferencia, int validarReferencia) throws SQLException, NamingException,RemoteException;

	public void insertarPrepagosEnMovimientosSinPrestamoArrayList(ArrayList prepagos,
		int idGrupo, String plan) throws SQLException, RemoteException,
		NamingException;

	public void insertarPrepagosEnMovimientosSinPrestamo(Vector prepagos,
		int idGrupo, String plan) throws SQLException, RemoteException,
		NamingException;

	public void insertarPrepagosEnMovimientosNormales(Vector prepagos,
		int idGrupo, String plan) throws SQLException, NamingException,
		RemoteException;

	public void insertarPrepagosEnMovimientosExcedido(Vector prepagos,
		int idGrupo, String plan) throws SQLException, RemoteException,
		NamingException;

	public void insertarPrepagosEnMovimientosExcedidoArrayList(ArrayList prepagos,
		int idGrupo, String plan) throws SQLException, RemoteException,
		NamingException;

        public Vector fechasDePrepagos(int idCuenta, int idReferencia,long fecha,long fechaInicio) throws SQLException,NamingException, RemoteException;

        public void insertarPrepagosEnMovimientosNormalesDefiniendoId(Vector prepagos,int idGrupo, String plan) throws SQLException, NamingException, RemoteException;

        public void PagoExcedidoPorCSV(int idGrupo, Vector elementoPagoExc, long fecha, String plan) throws SQLException, NamingException, RemoteException;

	public void insertaMovimientoPE(PreparedStatement ps, long fecha,String idCuenta,int idTipoMovimiento,double monto,double saldo) throws SQLException, NamingException, RemoteException;
        
        public ArrayList traerElementosDeSolicitudPago(int idArchivo, int idGrupo, int estatus) throws SQLException, RemoteException, NamingException;
        
        public void insertarPrepagosEnMovimientosSinPrestamoBatch(ArrayList prepagos, int idGrupo, String plan,int idArchivo) throws SQLException, RemoteException, NamingException;
        
        public void insertarPrepagosEnMovimientosExcedidoBatch(ArrayList prepagos, int idGrupo, String plan, int idArchivo) throws SQLException, RemoteException, NamingException;

}
