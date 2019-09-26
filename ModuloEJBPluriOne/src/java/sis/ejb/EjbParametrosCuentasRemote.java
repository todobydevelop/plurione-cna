package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import javax.naming.NamingException;
import java.sql.SQLException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.Hashtable;
import java.util.Vector;
import sis.obj.ObjParametroCuenta;

/**
 * <p>Title: </p> 
 * <p>Description: </p> 
 * <p>Copyright: Copyright (c) 2006</p> 
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbParametrosCuentasRemote extends EJBObject {

	public Vector traerParametrosDeCuenta(int idParticipante, String plan, String descripcionParametrosCuentas) throws SQLException, NamingException, RemoteException;

        public ArrayList traerParametrosDeCuentaArrayList(int idParticipante, String plan, String descripcionParametrosCuentas) throws SQLException, NamingException, RemoteException;

	public Vector traerParametrosDeCuenta(int idCuenta, String descripcionParametrosCuentas) throws SQLException, NamingException, RemoteException;

	public boolean insertarParametroCuenta(ObjParametroCuenta objParametroCuenta) throws SQLException, NamingException, RemoteException;
        
        public Vector participantesConBeneficiarios(int idGrupo, int idTipoParametroCuenta, int estatusParticipantes) throws SQLException, NamingException, RemoteException;

        public Hashtable getParticipantesConBeneficiarios(int idGrupo, int idTipoParametroCuenta, int estatusParticipantes) throws SQLException, NamingException, RemoteException;
}