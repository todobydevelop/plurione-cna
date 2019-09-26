package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import sis.obj.ObjBitacoraArchivos;
import javax.naming.NamingException;
import java.util.Vector;
import java.util.ArrayList;
import java.io.IOException;

public interface EjbBitacoraArchivosRemote extends EJBObject {


	public boolean insertaBitacoraArchivos(ObjBitacoraArchivos
										   objBitacoraArchivos) throws
		SQLException, NamingException, RemoteException;

	public String traerNombreArchivo(int idBitacora) throws SQLException,
		NamingException, RemoteException;

	public ArrayList leerBitacora(int idBitacora) throws SQLException,
		NamingException, IOException, RemoteException;

    public byte[] leerArchivoBitacora(int idBitacora) throws SQLException, NamingException, IOException, RemoteException;

    public Vector traerNombresArchivos(int idUsuario, int idGrupo) throws SQLException, NamingException, RemoteException;

    public ArrayList traerNombresArchivosArrayList(int idUsuario, int idGrupo) throws SQLException, NamingException, RemoteException;

    public Vector traerArchivos(int idGrupo, int tipo, long fechaInicio, long fechaFin) throws SQLException, NamingException, RemoteException;
    
    public Vector traerArchivosOrdenados(int idGrupo, int tipo, long fechaInicio, long fechaFin) throws SQLException, NamingException, RemoteException;

    public Vector traerDatoArchPrestamo(int idGrupo, int tipo, int idParticipante) throws SQLException, NamingException, RemoteException;
    
    public void eliminarArchivo(int id) throws SQLException, NamingException, RemoteException;



}
