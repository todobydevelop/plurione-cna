package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import javax.naming.NamingException;
import java.sql.SQLException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import sis.obj.ObjDocumentoParticipante;
import java.util.Vector;

/**
 * <p>Title: </p> 
 * <p>Description: </p> 
 * <p>Copyright: Copyright (c) 2006</p> 
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbDocumentosParticipantesRemote extends EJBObject {


	public ObjDocumentoParticipante traerDocumentoParticipante(int
		idDocumentoParticipante) throws SQLException, NamingException,
		RemoteException;

	public String actualizaDocumentoParticipante(ObjDocumentoParticipante
												 objDocumento) throws
		SQLException, NamingException, RemoteException;

	public String actualizaDocumentosParticipante(Vector listaDocumentos) throws
		SQLException, NamingException, RemoteException;

	public int insertaDocumentoParticipante(ObjDocumentoParticipante
											objDocumento) throws SQLException,
		NamingException, RemoteException;

	public boolean eliminarDocumentoParticipante(int idDocumento) throws
		SQLException, NamingException, RemoteException;
}