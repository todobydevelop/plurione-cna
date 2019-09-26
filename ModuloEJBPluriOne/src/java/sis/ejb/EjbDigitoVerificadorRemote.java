package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import javax.naming.NamingException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import sis.obj.ObjDigitoVerificador;

/**
 * <p>Title: </p> 
 * <p>Description: </p> 
 * <p>Copyright: Copyright (c) 2006</p> 
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbDigitoVerificadorRemote extends EJBObject {


	public ObjDigitoVerificador traerDigitoVerificador(String idParticipante) throws
		SQLException, NamingException, RemoteException;

	public boolean insertaDigitoVerificador(ObjDigitoVerificador objDigito) throws
		SQLException, NamingException, RemoteException;

	public boolean actualizaDigitoVerificador(ObjDigitoVerificador objDigito) throws
		SQLException, NamingException, RemoteException;

	public boolean eliminaDigitoVerificador(ObjDigitoVerificador objDigito) throws
		SQLException, NamingException, RemoteException;

	public void eliminaDigitoVerificador(int idCuenta) throws SQLException,
		NamingException, RemoteException;
}