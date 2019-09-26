package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import javax.naming.NamingException;
import java.sql.SQLException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import sis.obj.ObjBeneficiario;
import java.util.Vector;
import sis.obj.ObjSeguroBeneficiario;
import java.util.Hashtable;
import sis.obj.ObjAportacionesBeneficiario;

/**
 * <p>Title: </p> 
 * <p>Description: </p> 
 * <p>Copyright: Copyright (c) 2006</p> 
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbBeneficiariosRemote extends EJBObject {


	public ObjBeneficiario traerBeneficiario(int idBeneficiario) throws
		SQLException, NamingException, RemoteException;

	public String actualizaBeneficiario(ObjBeneficiario objBeneficiario) throws
		SQLException, NamingException, RemoteException;

	public boolean actualizaBeneficiarioAportaciones(int idCuenta,
		int idParticipante, ObjAportacionesBeneficiario oab,
		String nombreAnterior) throws SQLException, NamingException,
		RemoteException;

	public void insertaBeneficiarioYParametroCuenta(double monto, int idCuenta,
		int idParticipante, String descripcion, String nombre, String objetivo,
		int edad) throws NamingException, SQLException, RemoteException;

	public String actualizaBeneficiarios(Vector listaBeneficiarios) throws
		SQLException, NamingException, RemoteException;

	public int insertaBeneficiario(ObjBeneficiario objBeneficiario) throws
		SQLException, NamingException, RemoteException;
        
        public void insertaBeneficiarios(Vector beneficiarios, String opcion) throws SQLException, NamingException, RemoteException;
        public void modificaBeneficiarios(Vector beneficiarios, String opcion) throws SQLException, NamingException, RemoteException;
        public void eliminaBeneficiarios(Vector beneficiarios, String opcion) throws SQLException, NamingException, RemoteException;
        
	public int insertaBeneficiario(ObjSeguroBeneficiario objSeguroBeneficiario) throws
		SQLException, NamingException, RemoteException;

	public boolean eliminarBeneficiario(int idBeneficiario,
										int idTipoBeneficiario) throws
		SQLException, NamingException, RemoteException;

	public void eliminarBeneficiario(String nombreBeneficiario,
									 int idParticipante, int idCuenta, int tipo) throws
		SQLException, NamingException, RemoteException;

	public Hashtable obtenerClavesParticipantesConBeneficiariosSeguros(int
		idGrupo, String plan) throws SQLException, NamingException,
		RemoteException;

	public Vector verificarBeneficiarios(int idGrupo, String plan,
										 Vector elementoAportacion) throws
		SQLException, NamingException, RemoteException;
        
        public double[] getMontosUniversitarios(int idCuenta, long fecha) throws SQLException, NamingException, RemoteException;
        
        public boolean existePersonaDesignada(int idGrupo, String claveParticipante, String parentesco, long fechaNacimiento, String nombre) throws SQLException, NamingException, RemoteException;
        public boolean existeBeneficiarioSeguro(int idGrupo, String claveParticipante, String parentesco, String nombre) throws SQLException, NamingException, RemoteException;
        public boolean existeBeneficiarioPorTipoDeAportacion(int idGrupo, String claveParticipante, String parentesco, String nombre) throws SQLException, NamingException, RemoteException;
        public boolean existeSeguro(int idGrupo, String claveParticipante, String numPoliza, String aseguradora) throws SQLException, NamingException, RemoteException;
        
}