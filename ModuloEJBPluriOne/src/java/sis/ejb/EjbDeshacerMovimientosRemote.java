package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import java.util.Vector;
import java.sql.ResultSet;
import javax.naming.NamingException;

/**
 * <p>Title: </p>
 * <p>Description: </p>
 * <p>Copyright: Copyright (c) 2006</p>
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbDeshacerMovimientosRemote extends EJBObject {

    public long[] obtenMesesDeMovimientos(int idGrupo, String plan) throws SQLException, NamingException, RemoteException;

    public Vector obtenMovimientosDiariosPorMes(long fecha, int idGrupo,String plan,String estadoDeRegistro) throws SQLException, NamingException, RemoteException;

    public String eliminarMovimientos(long fecha, int idGrupo, String plan) throws SQLException, NamingException, RemoteException;

    public boolean eliminarMovimientosHistoricos(long fecha,int idGrupo, String plan) throws SQLException, NamingException, RemoteException;

    public String eliminarMovimientosPensiones(long fecha,int idGrupo, String plan) throws SQLException, NamingException, RemoteException;

}
