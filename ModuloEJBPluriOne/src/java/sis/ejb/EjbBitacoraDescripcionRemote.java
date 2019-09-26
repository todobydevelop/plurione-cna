package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import sis.obj.ObjBitacoraDescripcion;
import javax.naming.NamingException;
import java.io.BufferedReader;
import java.util.ArrayList;
import java.io.IOException;
import java.util.Vector;

public interface EjbBitacoraDescripcionRemote extends EJBObject {


	public boolean insertaBitacoraDescripcion(ObjBitacoraDescripcion
											  objBitacoraDescripcion) throws
		SQLException, NamingException, RemoteException;

	public boolean existeDescripcion(int idBitacora) throws SQLException,
		NamingException, RemoteException;

	public ArrayList traerDescripcion(int idBitacora) throws SQLException,
		NamingException, IOException, RemoteException;

    public Vector traerInformacion(int idGrupo, int tipo, long fechaInicio, long fechaFin) throws SQLException, NamingException, RemoteException;

    public ObjBitacoraDescripcion traerInformacion(int idBitacora,int idGrupo,int tipo) throws SQLException, NamingException, RemoteException;
}
