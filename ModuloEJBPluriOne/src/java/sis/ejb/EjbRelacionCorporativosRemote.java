package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import java.util.Vector;
import java.util.Hashtable;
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

public interface EjbRelacionCorporativosRemote extends EJBObject {

	public Vector traerGruposSeleccionables(String idCorporativo) throws SQLException, NamingException, RemoteException;

	public Hashtable traerIdentificadoresGrupoEnEsteCorporativo(String idCorporativo) throws SQLException, NamingException, RemoteException;

	public boolean insertaRelaciones(String idCorporativo, Vector relaciones) throws SQLException, NamingException, RemoteException;

        public Hashtable obtenerEmpresasPorPlan(int idCorporativo) throws NamingException, SQLException, RemoteException;
}
