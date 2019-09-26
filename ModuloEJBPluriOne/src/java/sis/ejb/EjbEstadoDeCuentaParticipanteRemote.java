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

public interface EjbEstadoDeCuentaParticipanteRemote extends EJBObject {


	public Vector obtenTotalesPorFechasEnPeriodoEspecifico(long fechaInicio,
		long fechaFin, int idParticipante, int idGrupo, String plan) throws
		SQLException, RemoteException, NumberFormatException, NamingException;

	public Vector obtenTotalesPorFechasEnPeriodoEspecifico2(long fechaInicio,
		long fechaFin, int idParticipante, int idGrupo, int tipoUsuario,
		String plan) throws SQLException, RemoteException,
		NumberFormatException, NamingException;
}
