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

public interface EjbReporteMovimientosParticipanteRemote extends EJBObject {


	public Vector obtenMovimientosParticipante(int idParticipante, long fecha, String plan) throws SQLException, NamingException, RemoteException;

	public Vector obtenMovimientosParticipante(int idParticipante, long fechaInicio, long fechaFin, 										   String plan, String esParticipante,int estatus, int idGrupo) throws SQLException,
		NamingException, RemoteException;
        
        public Vector obtenMovimientosParticipante(int idParticipante, long fechaInicio, long fechaFin, 										   String plan, String esParticipante) throws SQLException,
		NamingException, RemoteException;
}
