package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import java.util.Vector;
import java.sql.ResultSet;
import javax.naming.NamingException;
import java.io.FileNotFoundException;
import java.util.ArrayList;
import java.util.*;
import sis.obj.*;

/**
 * <p>
 * Title: </p>
 * <p>
 * Description: </p>
 * <p>
 * Copyright: Copyright (c) 2006</p>
 * <p>
 * Company: </p>
 *
 * @author not attributable
 * @version 1.0
 */
public interface EjbGruposRemote extends EJBObject {

    public int insertaGrupo(ObjGrupo objGrupo) throws SQLException,
            NamingException, RemoteException;

    public ObjGrupo buscaGrupo(String login, String password) throws
            SQLException, NamingException, RemoteException;

    public Vector buscaGrupo(String nombre, int anioVigencia) throws SQLException,
            NamingException, RemoteException;

    public ObjGrupo buscaGrupo(int idGrupo) throws SQLException,
            NamingException, RemoteException;

    public Vector traerTodosLosGrupos() throws SQLException, NamingException,
            RemoteException;

    public String obtieneNombreEmpresa(int idGrupo) throws SQLException,
            NamingException, RemoteException;

    public Vector traerTodosLosGruposParaUsuario(ObjUsuario objUsuario, String plan, int anioVigencia) throws
            SQLException, NamingException, RemoteException;

    public Vector traerTodosLosGruposParaUsuario(ObjUsuario objUsuario, String plan) throws SQLException, NamingException, RemoteException;

    public int[] traerExtremosAniosVigentes(ObjUsuario objUsuario, String plan) throws SQLException, NamingException, RemoteException;

    public ObjGrupo traerGrupoParaUsuarioCliente(ObjUsuario objUsuario) throws
            SQLException, NamingException, RemoteException;

    public boolean modificaGrupo(ObjGrupo objGrupo) throws SQLException,
            NamingException, RemoteException;

    public boolean eliminaGrupo(int idGrupo) throws SQLException,
            NamingException, RemoteException;

    public Vector obtenerNombreGrupos() throws SQLException, NamingException,
            RemoteException;

    public void borrarGrupo(String idGrupo) throws SQLException,
            NamingException, NumberFormatException, RemoteException;

    public void borrarPlan(String idGrupo, String plan) throws SQLException,
            NamingException, RemoteException;

    public boolean existeGrupo(String nombre, String plan) throws SQLException,
            NamingException, RemoteException;

    public Vector buscaGrupoVec(String nombre, String plan) throws SQLException,
            NamingException, RemoteException;

    public Vector traerTodosLosGruposDeUnPlan(String plan) throws SQLException,
            NamingException, RemoteException;

    public String sinInteresLiquidado(String idGrupoStr) throws SQLException,
            NamingException, RemoteException;

    public String cambiaClaveRfc(String idGrupoStr) throws SQLException,
            NamingException, RemoteException;

    public boolean actualizaLiquidados(String idGrupoStr) throws SQLException,
            NamingException, RemoteException;

    public boolean AplicarMigracionClasificacion(ArrayList arrayIdsGrupo) throws
            RemoteException;

    public boolean aplicarParametrosPorDefaultClasificaciones() throws
            RemoteException;

    public Vector obtenBeneficiosAdquiridos(int idGrupo)
            throws SQLException, NamingException, RemoteException;

    public String agregarBeneficiosAdquiridos(Vector a)
            throws SQLException, NamingException, RemoteException;

    public boolean eliminarBeneficioAdquirido(int idGrupo, int tipoMovimiento)
            throws SQLException, NamingException, RemoteException;

    public Vector obtenBeneficiosAdquiridosPorTipo(int idGrupo, int tipo)
            throws SQLException, NamingException, RemoteException;

    public String buscaEmpresaEnSistemaCliente(String contrato) throws SQLException, NamingException, RemoteException;

    public boolean modificaNombreDeGrupo(int idGrupo) throws SQLException,
            NamingException, RemoteException;

    public boolean verificaGrupoLigadoAContrato(String contrato, String nombreEmpresa) throws SQLException, NamingException, RemoteException;

    public int obtenerPlanDeUnGrupo(int idGrupo) throws NamingException, SQLException, RemoteException;

    public String clonarGrupoPLSQL(int idGrupo) throws SQLException, NamingException, RemoteException;

    //APARTADO CLASIFICACION
    public ObjClasificacion buscaClasificacion(int id) throws SQLException, NamingException, RemoteException;

    public ObjClasificacion buscaClasificacion(int idGrupo, String codigo, String descripcion, int idTipoClasificacion, int idDependencia) throws SQLException, NamingException, RemoteException;

    public boolean insertaClasificacion(ObjClasificacion objClasificacion) throws SQLException, NamingException, RemoteException;

    public String insertaClasificacionPorArchivo(ArrayList regionsucursalnomina, int idGrupo, int plan) throws SQLException, NamingException, RemoteException;

    public Hashtable traerTiposClasificacion() throws SQLException, NamingException, RemoteException;

    public Vector traerNivelesClasificacion(int idGrupo, int idTipoClasificacion, int idDependencia)
            throws SQLException, NamingException, RemoteException;

    public boolean eliminarNivelClasificacion(int idGrupo, int id, int idUsuario, int tipo)
            throws SQLException, NamingException, RemoteException;

    public boolean modificarClasificacion(ObjClasificacion objClasificacion)
            throws SQLException, NamingException, RemoteException;

    public Vector verificaSubNivelClasificacion(int idGrupo, int idDependencia)
            throws SQLException, NamingException, RemoteException;

    public String obtenerPatronSegmentacion(int idGrupo, int idUsuario) throws RemoteException;

    public String verificaCodigoClasificacionXSegmento(int idGrupo, int idTipoClasificacion, int idDependencia, String codigo)
            throws SQLException, NamingException, RemoteException;

    public Hashtable obtenerEtiquetasDeCodigo(String patronCodigo, int idGrupo, int niveles, ObjSaldosMovimientosFA osmfaOrig) throws RemoteException;

    public String obtenerEtiquetaPatronSegmentacion(int idGrupo, int idUsuario) throws RemoteException;

    public boolean cierreDeGrupoAportacion_TraspasoIntegro(Vector participantes, int idGrupoAnt, int idGrupoN, String plan, String formaSaldos) throws SQLException, NamingException, RemoteException;

    public StringBuffer export_Empresa(int idGrupo) throws NamingException, SQLException, RemoteException;

    public StringBuffer generaMovimientos(int idGrupo) throws NamingException, SQLException, RemoteException;

    public int totalEmpresas(String plan) throws SQLException, NamingException, RemoteException, RemoteException;

    public Hashtable obtenerEtiquetaPatronSegmentacionSinTitulo(int idGrupo, int idUsuario) throws RemoteException;

    public Hashtable obtenerEtiquetasDeCodigo2(String patronCodigo, int idGrupo, int niveles, ObjSaldosMovimientosFA osmfaOrig) throws RemoteException;

}
