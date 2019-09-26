package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import java.util.Hashtable;
import java.util.List;
import javax.naming.NamingException;
import java.util.Vector;

/**
 * <p>
 * Title: </p>
 * <p>
 * Description: </p>
 * <p>
 * Copyright: Copyright (c) 2006</p>
 * <p>
 * Company: </p>
 *
 * @author not attributable
 * @version 1.0
 */
public interface EjbRetirosRemote extends EJBObject
{

    public double[] obtenSaldosEmpEmpl(int idParticipante, int idGrupo,
            String plan) throws SQLException,
            NamingException, RemoteException;

    public void insertarRetirosEnMovimientos(Vector retiros, String plan,
            int idGrupo) throws SQLException,
            RemoteException, NamingException;
    
    /**
     * 
     * @author Marco Alvarado <malvarado@plurione.bz> 
     * @param idCuenta Cuenta del participante
     * @param estatus 1 = Solicitado/Pendiente     2 = Aplicado    3 = Rechazado
     * @param tipo 1-4 = Aportaciones      5 = Intereses recibidos por préstamo    6 = Pago excedido
     * @return Monto solicitado
     */
    public double getSolicitudRetiro(int idCuenta, int estatus, int tipo) throws SQLException, RemoteException, NamingException;
    
    /**
     * @author Marco Alvarado <malvarado@plurione.bz> 
     * @param estatus 1 = Solicitado/Pendiente, 2 = Aplicado, 3 = Rechazado, 0 = todas
     * @param fechaInicio
     * @param fechaFin
     * @param tipo Es un parámetro SQL. Por ejemplo 'AND (r.tipo=1 OR r.tipo=2 OR r.tipo=6)' Donde el tipo que se pide es de la Aportación 1, Aportación 2 y Pago Excedido (Checar los tipos en la tabla en Oracle SQL). Si se queda vacío, tomará todos los tipos.
     * @return Las solicitudes dentro del rango de fechas y tipos establecidos
     */
    public List getSolicitudesRetiro(int idGrupo, int estatus, long fechaInicio, long fechaFin, String tipo) throws SQLException, RemoteException, NamingException;
    
    /**
     * 
     * @author Marco Alvarado <malvarado@plurione.bz> 
     * @param idCuenta Cuenta del participante
     * @param tipo 1-4 = Aportaciones      5 = Intereses recibidos por préstamo    6 = Pago excedido
     * @return Número de solicitudes Aplicadas o Pendientes del participante
     */
    public int getNumSolicitudes(int idCuenta, int tipo) throws SQLException, RemoteException, NamingException;
    
    /**
     * 
     * @author Marco Alvarado <malvarado@plurione.bz> 
     * @param idGrupo ID de la empresa
     * @param tipo 1-4 = Aportaciones      5 = Intereses recibidos por préstamo    6 = Pago excedido
     * @return Número de solicitudes Aplicadas o Pendientes de la empresa
     */
    public int getNumSolicitudesGrupo(int idGrupo, int tipo) throws SQLException, RemoteException, NamingException;
    
    /**
     * 
     * @author Marco Alvarado <malvarado@plurione.bz> 
     * @param idCuenta Cuenta del participante
     * @param estatus 1 = Solicitado/Pendiente     2 = Aplicado    3 = Rechazado
     * @param tipo 1-4 = Aportaciones      5 = Intereses recibidos por préstamo    6 = Pago excedido
     * @param monto Cantidad a insertar
     * @return True si todo salió bien. False si ocurrió un error
     */
    public boolean insertaSolicitud(int idCuenta, int estatus, int tipo, double monto) throws SQLException, RemoteException, NamingException;
    
    /**
     * @author Marco Alvarado <malvarado@plurione.bz> 
     * @param id ID de la tabla Retiros
     * @param estatus 1 = Solicitado/Pendiente     2 = Aplicado    3 = Rechazado
     * @param fecha_aplicacion Si fue una Aprobación de la solicitud, entonces se enviará la fecha, si fue un Rechazo o sigue Pendiente, se enviaría un 0
     * @return True si todo salió bien. False si ocurrió un error
     */
    public boolean modificaSolicitud(int id, int estatus, long fecha_aplicacion) throws SQLException, RemoteException, NamingException;
    
    /**
     * 
     * @author Marco Alvarado <malvarado@plurione.bz> 
     * @param idGrupo ID de la empresa
     * @param estatus 1 - Solicitado/Pendiente, 2 - Aplicado/Aceptado, 3 - Rechazado
     * @return Número de solicitudes con cierto estatus
     */
    public int getNumSolicitudesGrupoEstatus(int idGrupo, int estatus) throws SQLException, RemoteException, NamingException;    
    
    /**
     * @author César Rodríguez <crodriguez@plurione.com.mx>
     * @param int idGrupo El grupo del que se obtendran todos los ids
     * consecutivos
     * @return Un hash con los números consecutivos de los cuáles se obtendrán
     * los identificadores de los retiros
     */
    public Hashtable obtenerIdRetiroPorGrupo(int idGrupo) throws SQLException, RemoteException, NamingException;
    
}
