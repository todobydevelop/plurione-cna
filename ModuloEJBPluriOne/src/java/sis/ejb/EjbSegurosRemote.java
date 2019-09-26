package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import javax.naming.NamingException;
import java.sql.SQLException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import sis.obj.ObjSeguro;
import java.util.Vector;

/**
 * <p>Title: </p> 
 * <p>Description: </p> 
 * <p>Copyright: Copyright (c) 2006</p> 
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbSegurosRemote extends EJBObject {


	public ObjSeguro traerSeguro(String numeroPoliza, String mecanica) throws
		SQLException, NamingException, RemoteException;

    public boolean verificaExistenciaSeguroXFormaDePago(int idCuenta,String formaDePago) throws SQLException,NamingException, RemoteException;

	public Vector traerSegurosPorFormaDePago(int formaDePago) throws
		SQLException, NamingException, RemoteException;

	public Vector traerSeguros(int idCuenta) throws SQLException,
		NamingException, RemoteException;

	public String actualizaSeguroParticipante(ObjSeguro objSeguro) throws
		SQLException, NamingException, RemoteException;

	public String insertaSeguro(ObjSeguro objSeguro) throws SQLException,
		NamingException, RemoteException;

	public boolean eliminarSeguro(String numeroPoliza, String idParticipante,String aseguradora) throws
		SQLException, NamingException, RemoteException;

	public Vector verificarSeguros(int idGrupo, String plan,
								   Vector elementoAportacion) throws
		SQLException, NamingException, RemoteException;
}