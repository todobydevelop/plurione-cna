package sis.mbd;

import sis.obj.*;
import java.sql.*;
import java.util.*;
import javax.naming.NamingException;
import java.rmi.RemoteException;
import sis.neg.*;

public class MbdGrupos extends Mbd {
    
    public MbdGrupos() {
        super();
    }

    public int insertaGrupo(ObjGrupo objGrupo) throws SQLException,
            NamingException {
        getConexion();

        stmt = conn.createStatement();

        int maxId = -1;
        try {

            stmt.executeUpdate("INSERT INTO grupos VALUES('',"
                    + "'" + objGrupo.getNombre() + "',"
                    + "'" + objGrupo.getLogin() + "',"
                    + "'" + objGrupo.getPassword() + "',"
                    + "'" + objGrupo.getEstatus() + "',1, "
                    + objGrupo.getAnioVigencia() + ")");

            rst = stmt.executeQuery("SELECT MAX(idGrupo) FROM grupos");
            if (rst.next()) {
                maxId = rst.getInt(1);
            }
        } catch (SQLException e) {
            maxId = -1;
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error Consulta : " + consultaSQL);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return maxId;
    }

    public ObjGrupo buscaGrupo(String login, String password) throws
            SQLException, NamingException {
        getConexion();

        stmt = conn.createStatement();

        ObjGrupo objGrupo = null;
        try {
            rst = stmt.executeQuery(
                    "SELECT * FROM grupos WHERE estadoDeRegistro = 1 AND login = '"
                    + login + "' AND password = '" + password + "'");
            if (rst.next()) {
                objGrupo = new ObjGrupo();
                objGrupo.setIdGrupo(rst.getInt(1));
                objGrupo.setNombre(rst.getString(2));
                objGrupo.setLogin(rst.getString(3));
                objGrupo.setPassword(rst.getString(4));
                objGrupo.setEstatus(rst.getInt(5));
                objGrupo.setAnioVigencia(rst.getInt("anioVigente"));
            }
        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error Consulta : " + consultaSQL);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return objGrupo;
    }

    public Vector buscaGrupo(String nombre, int anioVigencia) throws SQLException,
            NamingException {
        getConexion();

        stmt = conn.createStatement();

        Vector grupos = new Vector();
        ObjGrupo objGrupo = null;
        try {
            rst = stmt.executeQuery(
                    "SELECT idGrupo,nombre,login,password,estatus,anioVigente FROM grupos "
                    + " WHERE nombre='" + nombre + "' AND anioVigente=" + anioVigencia + " AND estadoDeRegistro = 1");
            while (rst.next()) {
                objGrupo = new ObjGrupo();
                objGrupo.setIdGrupo(rst.getInt(1));
                objGrupo.setNombre(rst.getString(2));
                objGrupo.setLogin(rst.getString(3));
                objGrupo.setPassword(rst.getString(4));
                objGrupo.setEstatus(rst.getInt(5));
                objGrupo.setAnioVigencia(rst.getInt("anioVigente"));
                grupos.addElement(objGrupo);

            }
        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error Consulta : " + consultaSQL);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return grupos;
    }

    public Vector buscaGrupoVec(String nombre, String plan) throws SQLException,
            NamingException {
        getConexion();

        stmt = conn.createStatement();

        Vector grupos = new Vector();
        ObjGrupo objGrupo = null;
        try {
            rst = stmt.executeQuery(
                    "SELECT grupos.* FROM grupos, permisosgrupos WHERE grupos.nombre='" + nombre + 
                    "' AND grupos.estadoDeRegistro = 1 AND grupos.idgrupo = permisosgrupos.idgrupo AND " +
                    " permisosGrupos.estadoderegistro = 1 AND permisosgrupos.plan = " + plan);
            while (rst.next()) {
                objGrupo = new ObjGrupo();
                objGrupo.setIdGrupo(rst.getInt("idGrupo"));
                objGrupo.setNombre(rst.getString("nombre"));
                objGrupo.setLogin(rst.getString("login"));
                objGrupo.setPassword(rst.getString("password"));
                objGrupo.setEstatus(rst.getInt("estatus"));
                objGrupo.setAnioVigencia(rst.getInt("anioVigente"));
                grupos.addElement(objGrupo);

            }
        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error Consulta : " + consultaSQL);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return grupos;
    }

    public ObjGrupo buscaGrupo(int idGrupo) throws SQLException,
            NamingException {
        getConexion();

        stmt = conn.createStatement();

        ObjGrupo objGrupo = null;

        try {
            rst = stmt.executeQuery(
                    "SELECT idGrupo,nombre,login,password,estatus, anioVigente FROM grupos WHERE idGrupo="
                    + idGrupo + " AND estadoDeRegistro = 1");
            if (rst.next()) {
                objGrupo = new ObjGrupo();
                objGrupo.setIdGrupo(rst.getInt(1));
                objGrupo.setNombre(rst.getString(2));
                objGrupo.setLogin(rst.getString(3));
                objGrupo.setPassword(rst.getString(4));
                objGrupo.setEstatus(rst.getInt(5));
                objGrupo.setAnioVigencia(rst.getInt("anioVigente"));
            }
        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error Consulta : " + consultaSQL);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return objGrupo;
    }

    public Vector traerTodosLosGrupos() throws SQLException, NamingException {
        getConexion();

        stmt = conn.createStatement();

        Vector gruposs = new Vector();
        ObjGrupo objGrupo = null;

        try {
            rst = stmt.executeQuery("SELECT idGrupo,nombre,login,password,estatus FROM grupos WHERE estadoDeRegistro = 1 ORDER BY nombre ASC");
            while (rst.next()) {
                objGrupo = new ObjGrupo();
                objGrupo.setIdGrupo(rst.getInt(1));
                objGrupo.setNombre(rst.getString(2));
                objGrupo.setLogin(rst.getString(3));
                objGrupo.setPassword(rst.getString(4));
                objGrupo.setEstatus(rst.getInt(5));
                gruposs.addElement(objGrupo);
            }
        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error Consulta : " + consultaSQL);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return gruposs;
    }

    public String obtieneNombreEmpresa(int idGrupo) throws SQLException,
            NamingException {
        getConexion();

        stmt = conn.createStatement();

        String nombreEmpresa = "";

        try {
            rst = stmt.executeQuery(
                    "SELECT nombre FROM grupos where idGrupo = " + idGrupo
                    + " AND estadoDeRegistro = 1");
            if (rst.next()) {
                nombreEmpresa = rst.getString(1);
            }
        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error Consulta : " + consultaSQL);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return nombreEmpresa;
    }

    public Vector traerTodosLosGruposParaUsuario(ObjUsuario objUsuario, String plan, int anioVigencia) throws
            SQLException, NamingException {
        getConexion();

        stmt = conn.createStatement();
        
        Vector grupos = new Vector();
        ObjGrupo objGrupo = null;

        try {
            if (objUsuario.getTipo() == 1 || objUsuario.getTipo() == 5 || objUsuario.getTipo() == 6) {
                rst = stmt.executeQuery("SELECT DISTINCT grupos.idGrupo, grupos.nombre, grupos.estatus "
                        + " FROM grupos,permisosGrupos "
                        + " WHERE grupos.estadoDeRegistro = 1 AND grupos.aniovigente=" + anioVigencia
                        + " AND grupos.idGrupo = permisosGrupos.idGrupo "
                        + " AND permisosGrupos.plan = " + plan
                        + " AND permisosGrupos.estadoDeRegistro = 1 "
                        + " ORDER BY nombre ASC");
            } else {
                rst = stmt.executeQuery("SELECT DISTINCT grupos.idGrupo, grupos.nombre, grupos.estatus "
                        + " FROM grupos,permisosGrupos "
                        + " WHERE grupos.estadoDeRegistro = 1 AND grupos.aniovigente=" + anioVigencia
                        + " AND grupos.idGrupo = permisosGrupos.idGrupo "
                        + " AND permisosGrupos.plan = " + plan
                        + " AND permisosGrupos.estadoDeRegistro = 1 "
                        + " AND permisosGrupos.idUsuario = " + objUsuario.getIdUsuario()
                        + " ORDER BY nombre ASC");
            }

            while (rst.next()) {
                objGrupo = new ObjGrupo();
                objGrupo.setIdGrupo(rst.getInt(1));
                objGrupo.setNombre(rst.getString(2));
                objGrupo.setEstatus(rst.getInt(3));
                grupos.addElement(objGrupo);
            }
        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error Consulta : " + consultaSQL);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return grupos;
    }

    public Vector traerTodosLosGruposParaUsuario(ObjUsuario objUsuario, String plan) throws SQLException, NamingException {
        getConexion();

        stmt = conn.createStatement();

        Vector grupos = new Vector();
        ObjGrupo objGrupo = null;

        try {
            if (objUsuario.getTipo() == 1 || objUsuario.getTipo() == 5 || objUsuario.getTipo() == 6) {
                rst = stmt.executeQuery("SELECT DISTINCT grupos.idGrupo, grupos.nombre, grupos.estatus "
                        + " FROM grupos,permisosGrupos "
                        + " WHERE grupos.estadoDeRegistro = 1 "
                        + " AND grupos.idGrupo = permisosGrupos.idGrupo "
                        + " AND permisosGrupos.plan = " + plan
                        + " AND permisosGrupos.estadoDeRegistro = 1 "
                        + " ORDER BY nombre ASC");
            } else {
                rst = stmt.executeQuery("SELECT DISTINCT grupos.idGrupo, grupos.nombre, grupos.estatus "
                        + " FROM grupos,permisosGrupos "
                        + " WHERE grupos.estadoDeRegistro = 1 "
                        + " AND grupos.idGrupo = permisosGrupos.idGrupo "
                        + " AND permisosGrupos.plan = " + plan
                        + " AND permisosGrupos.estadoDeRegistro = 1 "
                        + " AND permisosGrupos.idUsuario = " + objUsuario.getIdUsuario()
                        + " ORDER BY nombre ASC");
            }

            while (rst.next()) {
                objGrupo = new ObjGrupo();
                objGrupo.setIdGrupo(rst.getInt(1));
                objGrupo.setNombre(rst.getString(2));
                objGrupo.setEstatus(rst.getInt(3));
                grupos.addElement(objGrupo);
            }
        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error Consulta : " + consultaSQL);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return grupos;
    }

    public ObjGrupo traerGrupoParaUsuarioCliente(ObjUsuario objUsuario) throws
            SQLException, NamingException {
        getConexion();

        stmt = conn.createStatement();

        ObjGrupo objGrupo = null;
        try {
            rst = stmt.executeQuery("SELECT grupos.idGrupo, grupos.nombre, grupos.login, grupos.password, grupos.estatus FROM grupos, permisosGrupos WHERE "
                    + " grupos.estadoDeRegistro = 1 "
                    + "AND grupos.idGrupo = permisosGrupos.idGrupo "
                    + "AND permisosGrupos.estadoDeRegistro = 1 "
                    + "AND permisosGrupos.idUsuario = "
                    + objUsuario.getIdUsuario()
                    + "  ORDER BY nombre ASC");
            if (rst.next()) {
                objGrupo = new ObjGrupo();
                objGrupo.setIdGrupo(rst.getInt(1));
                objGrupo.setNombre(rst.getString(2));
                objGrupo.setLogin(rst.getString(3));
                objGrupo.setPassword(rst.getString(4));
                objGrupo.setEstatus(rst.getInt(5));
            }
        } catch (SQLException e) {
            e.printStackTrace();
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error Consulta : " + consultaSQL);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return objGrupo;
    }

    public boolean modificaGrupo(ObjGrupo objGrupo) throws SQLException,
            NamingException {
        getConexion();
        stmt = conn.createStatement();

        try {
            stmt.executeUpdate("UPDATE grupos SET "
                    + "nombre='" + objGrupo.getNombre() + "',"
                    + "login='" + objGrupo.getLogin() + "',"
                    + "password='" + objGrupo.getPassword() + "',"
                    + "estatus='" + objGrupo.getEstatus() + "', "
                    + "aniovigente=" + objGrupo.getAnioVigencia() + " "
                    + "WHERE idGrupo=" + objGrupo.getIdGrupo());

        } catch (Exception e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error Consulta : " + consultaSQL);
            e.printStackTrace();
            throw e;
        } finally {
            returnConexion(conn, null, null, stmt);
            return true;
        }
    }

    public boolean eliminaGrupo(int idGrupo) throws SQLException,
            NamingException {
        getConexion();
        stmt = conn.createStatement();

        try {
            stmt.executeUpdate(
                    "UPDATE grupos SET estadoDeRegistro = 2 WHERE idGrupo = "
                    + idGrupo);
        } catch (Exception e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error Consulta : " + consultaSQL);
            throw e;
        } finally {
            returnConexion(conn, null, null, stmt);
            return true;
        }
    }

    public Vector obtenerNombreGrupos() throws SQLException, NamingException {
        getConexion();

        stmt = conn.createStatement();

        Vector lista = new Vector();

        try {
            rst = stmt.executeQuery(
                    "SELECT nombre FROM grupos WHERE estadoDeRegistro = 1 ORDER BY nombre");
            while (rst.next()) {
                lista.add(rst.getString(1));
            }
        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error Consulta : " + consultaSQL);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return lista;
    }

    public void borrarGrupo(String idGrupo) throws SQLException,
            NamingException, NumberFormatException, RemoteException {
        getConexion();

        stmt = conn.createStatement();

        try {
            Vector cuentas = new Vector();
            Vector fondos = new Vector();
            rst = stmt.executeQuery(
                    "SELECT idCuenta FROM cuentas,participantes WHERE participantes.idGrupo='"
                    + idGrupo + "' AND participantes.estadoDeRegistro = 1 AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1");
            while (rst.next()) {
                cuentas.add(rst.getString(1));
            }
            rst = stmt.executeQuery(
                    "SELECT idFondo FROM fondos WHERE idGrupo ='" + idGrupo
                    + "' AND estadoDeRegistro = 1");
            while (rst.next()) {
                fondos.add(rst.getString(1));
            }
            stmt.executeUpdate(
                    "UPDATE prestamos SET estadoDeRegistro = 2 WHERE prestamos.idCuenta IN ("
                    + "SELECT DISTINCT(cuentas.idCuenta) FROM participantes,cuentas,prestamos WHERE"
                    + " participantes.idGrupo = " + idGrupo
                    + " AND participantes.estadoDeRegistro = 1 "
                    + " AND participantes.idParticipante = cuentas.idParticipante"
                    + " AND cuentas.estadoDeRegistro = 1 "
                    + " AND cuentas.idCuenta = prestamos.idCuenta AND prestamos.estadoDeRegistro = 1)");

            for (int i = 0; i < cuentas.size(); i++) {
                String idCuenta = (String) (cuentas.elementAt(i));
                stmt.executeUpdate(
                        "UPDATE movimientos SET estadoDeRegistro = 2 WHERE idCuenta='"
                        + idCuenta + "'");
                stmt.executeUpdate(
                        "UPDATE digitosVerificadores SET estadoDeRegistro = 2 WHERE idCuenta='"
                        + idCuenta + "'");
                stmt.executeUpdate(
                        "UPDATE beneficiarios SET estadoDeRegistro = 2 WHERE idCuenta='"
                        + idCuenta + "'");
                stmt.executeUpdate(
                        "UPDATE seguros SET estadoDeRegistro = 2 WHERE idCuenta='"
                        + idCuenta + "'");
                stmt.executeUpdate(
                        "UPDATE parametrosCuentas SET estadoDeRegistro = 2 WHERE idCuenta='"
                        + idCuenta + "'");
                stmt.executeUpdate(
                        "UPDATE cuentas SET estadoDeRegistro = 2 WHERE idCuenta='"
                        + idCuenta + "'");
            }

            for (int i = 0; i < fondos.size(); i++) {
                String idFondo = (String) (fondos.elementAt(i));
                stmt.executeUpdate(
                        "UPDATE relacionFondos SET estadoDeRegistro = 2 WHERE idFondo='"
                        + idFondo + "'");
            }
            stmt.executeUpdate(
                    "UPDATE fondos SET estadoDeRegistro = 2 WHERE idGrupo="
                    + idGrupo);
            stmt.executeUpdate(
                    "UPDATE participantes SET estadoDeRegistro = 2 WHERE idGrupo="
                    + idGrupo);
            stmt.executeUpdate(
                    "UPDATE permisosGrupos SET estadoDeRegistro = 2 WHERE idGrupo="
                    + idGrupo);
            stmt.executeUpdate(
                    "UPDATE parametrosComerciales SET estadoDeRegistro = 2 WHERE idGrupo="
                    + idGrupo);
            stmt.executeUpdate(
                    "UPDATE intereses SET estadoDeRegistro = 2 WHERE idGrupo="
                    + idGrupo);
            stmt.executeUpdate(
                    "UPDATE cuentaEmpresa SET estadoDeRegistro = 2 WHERE idGrupo="
                    + idGrupo);
            stmt.executeUpdate(
                    "UPDATE grupos SET estadoDeRegistro = 2 WHERE idGrupo="
                    + idGrupo);
            stmt.executeUpdate(
                    "UPDATE cuentaEmpresa SET estadoDeRegistro = 2 WHERE idGrupo="
                    + idGrupo);
            stmt.executeUpdate(
                    "UPDATE grupos SET estadoDeRegistro = 2 WHERE idGrupo="
                    + idGrupo);

            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().
                    obtenerParametrosDeGrupo(Integer.parseInt(
                    idGrupo));

            stmt.executeUpdate("UPDATE faho_aportacion_extr SET B_REGISTRA_PLURIONE = 'V' WHERE ABS(TX_REFERENCIA_1) = ABS("
                    + (String) parametros.get("7") + ")");

        } catch (SQLException e) {
            e.printStackTrace();
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error Consulta : " + consultaSQL);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

    public void borrarPlan(String idGrupo, String plan) throws SQLException,
            NamingException {
        getConexion();

        stmt = conn.createStatement();

        try {
            Vector cuentas = new Vector();
            Vector fondos = new Vector();
            rst = stmt.executeQuery(
                    "SELECT idCuenta FROM cuentas,participantes "
                    + "WHERE participantes.idGrupo='" + idGrupo + "' "
                    + " AND cuentas.estadoDeRegistro = 1 "
                    + " AND participantes.idParticipante = cuentas.idParticipante"
                    + " AND plan ='" + plan + "'"
                    + " AND participantes.estadoDeRegistro = 1");

            while (rst.next()) {
                cuentas.add(rst.getString(1));
            }
            rst = stmt.executeQuery(
                    "SELECT idFondo FROM fondos WHERE idGrupo ='" + idGrupo
                    + "' AND plan ='" + plan + "' AND estadoDeRegistro = 1");
            while (rst.next()) {
                fondos.add(rst.getString(1));
            }

            stmt.executeUpdate(
                    "UPDATE permisosGrupos SET estadoDeRegistro = 2 WHERE idGrupo="
                    + idGrupo + " AND plan ='" + plan + "'");
            stmt.executeUpdate(
                    "UPDATE parametrosComerciales SET estadoDeRegistro = 2 WHERE idGrupo="
                    + idGrupo);
            for (int i = 0; i < cuentas.size(); i++) {
                String idCuenta = (String) (cuentas.elementAt(i));
                stmt.executeUpdate(
                        "UPDATE movimientos SET estadoDeRegistro = 2 WHERE idCuenta='"
                        + idCuenta + "'");
                stmt.executeUpdate(
                        "UPDATE cuentas SET estadoDeRegistro = 2 WHERE idCuenta='"
                        + idCuenta + "'");
            }
            for (int i = 0; i < fondos.size(); i++) {
                String idFondo = (String) (fondos.elementAt(i));
                stmt.executeUpdate(
                        "UPDATE relacionFondos SET estadodeRegistro=2 WHERE idFondo='"
                        + idFondo + "'");
            }

            stmt.executeUpdate(
                    "UPDATE fondos SET estadoDeRegistro = 2 WHERE idGrupo="
                    + idGrupo + " AND plan ='" + plan + "'");
            stmt.executeUpdate(
                    "UPDATE documentos SET estadoDeRegistro = 2 WHERE idGrupo="
                    + idGrupo + " AND plan ='" + plan + "'");
            stmt.executeUpdate(
                    "UPDATE mensajes SET estadoDeRegistro = 2 WHERE idGrupo="
                    + idGrupo + " AND plan ='" + plan + "'");

        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error Consulta : " + consultaSQL);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

    public boolean existeGrupo(String nombre, String plan) throws SQLException,
            NamingException {
        getConexion();
        stmt = conn.createStatement();

        boolean existe = false;
        try {
            rst = stmt.executeQuery("SELECT grupos.idGrupo FROM grupos, permisosgrupos WHERE grupos.nombre='" + nombre +
            "' AND grupos.estadoDeRegistro = 1 AND grupos.idgrupo = permisosgrupos.idgrupo AND " +
            " permisosGrupos.estadoderegistro = 1 AND permisosgrupos.plan = " + plan);
            if (rst.next()) {
                existe = true;
            }
        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error Consulta : " + consultaSQL);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return existe;
    }

    public String buscaEmpresaEnSistemaCliente(String contrato) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();

        String nombreContrato = "";
        try {
            rst = stmt.executeQuery("SELECT NOM_PERSONA FROM VW_FAHO_CONTRATO WHERE REF_NUM_CONTRATO = '" + contrato + "'");
            if (rst.next()) {
                nombreContrato = rst.getString("NOM_PERSONA");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return nombreContrato;
    }

    public Vector traerTodosLosGruposDeUnPlan(String plan) throws SQLException,
            NamingException {
        getConexion();

        stmt = conn.createStatement();

        Vector grupos = new Vector();
        ObjGrupo objGrupo = null;

        try {
            rst = stmt.executeQuery("SELECT DISTINCT grupos.idGrupo, grupos.nombre, grupos.estatus FROM grupos,permisosGrupos"
                    + " WHERE grupos.idGrupo = permisosGrupos.idGrupo "
                    + "AND permisosGrupos.plan = " + plan
                    + " AND grupos.estadoDeRegistro = 1 "
                    + " AND permisosGrupos.estadoDeRegistro = 1"
                    + " ORDER BY nombre ASC");
            while (rst.next()) {
                objGrupo = new ObjGrupo();
                objGrupo.setIdGrupo(rst.getInt(1));
                objGrupo.setNombre(rst.getString(2));
                objGrupo.setEstatus(rst.getInt(3));
                grupos.addElement(objGrupo);
            }
        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error Consulta : " + consultaSQL);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return grupos;
    }

    public String sinInteresLiquidado(String idGrupoStr) throws SQLException,
            NamingException {
        getConexion();
        stmt = conn.createStatement();
        Statement stmtSuma4 = conn.createStatement();
        Statement stmtSuma5 = conn.createStatement();
        Statement stmtSuma6 = conn.createStatement();
        ResultSet rstSuma4 = null;
        ResultSet rstSuma5 = null;
        ResultSet rstSuma6 = null;
        Statement stmtInsert4 = conn.createStatement();
        Statement stmtInsert5 = conn.createStatement();
        Statement stmtInsert6 = conn.createStatement();

        long idGrupo = Long.parseLong(idGrupoStr);
        long idParticipante = 0;
        long fechaM = 0;
        long idCuentaM = 0;
        double ajusteInteres = 0;

        try {
            consultaSQL =
                    "select P.idparticipante, M.fecha,M.idcuenta,M.monto, M.tipo "
                    + " from participantes P, cuentas C, movimientos M "
                    + " where P.idparticipante=C.idparticipante and C.idcuenta=M.idcuenta and M.tipo=1014 and P.idgrupo="
                    + idGrupo;

            // Se localizan todos los liquidados del grupo
            rst = stmt.executeQuery(consultaSQL);
            while (rst.next()) {
                // Se recuperan datos para la segunda consulta (suma de interese [1004,1005,1006])
                idParticipante = rst.getLong(1);
                fechaM = rst.getLong(2);
                idCuentaM = rst.getLong(3);

                // Suma para de los intereses 1004 (Participante)
                consultaSQL = "select SUM(M.monto)* -1"
                        + " from participantes P, cuentas C, movimientos M "
                        + " where P.idparticipante=C.idparticipante and C.idcuenta=M.idcuenta and M.tipo=1004 and "
                        + " p.idparticipante=" + idParticipante
                        + " and P.idgrupo=" + idGrupo;
                rstSuma4 = stmtSuma4.executeQuery(consultaSQL);
                if (rstSuma4.next()) {
                    ajusteInteres = rstSuma4.getDouble(1);
                    if (ajusteInteres != 0.0) {
                        stmtInsert4.executeUpdate(
                                "INSERT INTO movimientos VALUES(" + fechaM + ","
                                + idCuentaM + ",1004," + ajusteInteres + ",0,1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");
                    }
                }
                // Suma para de los intereses 1005 (Empresa)
                consultaSQL = "select SUM(M.monto)*-1  "
                        + " from participantes P, cuentas C, movimientos M "
                        + " where P.idparticipante=C.idparticipante and C.idcuenta=M.idcuenta and M.tipo=1005 and "
                        + " p.idparticipante=" + idParticipante
                        + " and P.idgrupo=" + idGrupo;
                rstSuma5 = stmtSuma5.executeQuery(consultaSQL);
                if (rstSuma5.next()) {
                    ajusteInteres = rstSuma5.getDouble(1);
                    if (ajusteInteres != 0.0) {
                        stmtInsert5.executeUpdate(
                                "INSERT INTO movimientos VALUES(" + fechaM + ","
                                + idCuentaM + ",1005," + ajusteInteres + ",0,1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");
                    }
                }
                // Suma para de los intereses 1006 (Voluntaria)
                consultaSQL = "select SUM(M.monto)*-1 "
                        + " from participantes P, cuentas C, movimientos M "
                        + " where P.idparticipante=C.idparticipante and C.idcuenta=M.idcuenta and M.tipo=1006 and "
                        + " p.idparticipante=" + idParticipante
                        + " and P.idgrupo=" + idGrupo;
                rstSuma6 = stmtSuma6.executeQuery(consultaSQL);

                if (rstSuma6.next()) {
                    ajusteInteres = rstSuma6.getDouble(1);
                    if (ajusteInteres != 0.0) {
                        stmtInsert6.executeUpdate(
                                "INSERT INTO movimientos VALUES(" + fechaM + ","
                                + idCuentaM + ",1006," + ajusteInteres + ",0,1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");
                    }
                }
            }

        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error Consulta:" + consultaSQL);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, ps, rstSuma4, stmtInsert4);
            returnConexion(conn, ps, rstSuma5, stmtInsert5);
            returnConexion(conn, ps, rstSuma6, stmtInsert6);
            returnConexion(conn, ps, rstSuma4, stmtSuma4);
            returnConexion(conn, ps, rstSuma5, stmtSuma5);
            returnConexion(conn, ps, rstSuma6, stmtSuma6);

        }
        return null;
    }

    public String cambiaClaveRfc(String idGrupoStr) throws SQLException,
            NamingException {
        getConexion();
        stmt = conn.createStatement();
        Statement stmtClave = conn.createStatement();
        Statement stmtRfc = conn.createStatement();
        long idGrupo = Long.parseLong(idGrupoStr);
        long idParticipante = 0;
        String aux = "";
        String claveParticipante = "";
        String rfc = "";

        try {
            consultaSQL = "select idgrupo,idparticipante,claveparticipante,rfc from participantes where idgrupo="
                    + idGrupo;
            // Se localizan todos los empleados del grupo
            rst = stmt.executeQuery(consultaSQL);
            while (rst.next()) {
                idParticipante = rst.getLong(2);
                claveParticipante = rst.getString(3);
                rfc = rst.getString(4);
                aux = claveParticipante;
                stmtClave.executeUpdate(
                        "update participantes set claveparticipante='" + rfc
                        + "' where idparticipante=" + idParticipante
                        + " and idgrupo=" + idGrupo);
                stmtRfc.executeUpdate("update participantes set rfc='" + aux
                        + "' where idparticipante="
                        + idParticipante + " and idgrupo="
                        + idGrupo);
            }

        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error Consulta:" + consultaSQL);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, ps, rst, stmtClave);
            returnConexion(conn, ps, rst, stmtRfc);

        }
        return null;
    }

    public boolean actualizaLiquidados(String idGrupoStr) throws SQLException,
            NamingException {
        long idGrupo = Long.parseLong(idGrupoStr);
        int ESTATUS_LIQUIDADO = 3;
        StringBuffer queryGetIdParticipante = new StringBuffer();
        StringBuffer queryActualizaParticipante = new StringBuffer();
        ArrayList num_participante = new ArrayList();
        ResultSet rs = null;
        PreparedStatement stmtSelect = null, stmtUpdate = null;
        queryGetIdParticipante.append("SELECT c.idparticipante  ");
        queryGetIdParticipante.append("FROM cuentas c,participantes  p ");
        queryGetIdParticipante.append(
                "WHERE c.idparticipante=p.idparticipante ");
        queryGetIdParticipante.append("AND c.estatus=? ");
        queryGetIdParticipante.append("AND c.estadoderegistro=1 ");
        queryGetIdParticipante.append("AND p.estadoderegistro=1 ");
        queryGetIdParticipante.append("AND p.idgrupo=? ");

        queryActualizaParticipante.append("UPDATE participantes SET ");
        queryActualizaParticipante.append("claveparticipante=? ");
        queryActualizaParticipante.append("WHERE idparticipante=? ");
        try {
            getConexion();

            stmtSelect = conn.prepareStatement(queryGetIdParticipante.toString());
            stmtSelect.setInt(1, ESTATUS_LIQUIDADO);
            stmtSelect.setLong(2, idGrupo);
            rs = stmtSelect.executeQuery();
            stmtUpdate = conn.prepareStatement(queryActualizaParticipante.toString());

            while (rs.next()) {

                stmtUpdate.setInt(1, rs.getInt("idparticipante"));
                stmtUpdate.setInt(2, rs.getInt("idparticipante"));
                stmtUpdate.executeUpdate();

            }
        } catch (Exception e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error:" + e.getMessage());
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return false;
    }

    public boolean AplicarMigracionClasificacion(ArrayList arrayIdsGrupo) {

        int registrosActualizados = 0;
        int registrosInsertados = 0;
        boolean aplico = false;
        StringBuffer queryCopyTabla = new StringBuffer();
        StringBuffer queryParticipanteConGrupoNulo = new StringBuffer();
        /*Actualiza al participante que no tiene grupo en la tabla CLASIFICACIONPARTICIPANTE*/
        queryParticipanteConGrupoNulo.append("UPDATE CLASIFICACIONPARTICIPANTE  SET  IDGRUPO=? WHERE ROWID IN(");
        queryParticipanteConGrupoNulo.append("SELECT rn FROM ( ");
        queryParticipanteConGrupoNulo.append("SELECT * FROM ( ");
        queryParticipanteConGrupoNulo.append("SELECT ROWID rn, ROWNUM rnum FROM CLASIFICACIONPARTICIPANTE WHERE CLASIFICACIONPARTICIPANTE.idparticipante ");
        queryParticipanteConGrupoNulo.append("in(SELECT c.IDPARTICIPANTE from PARTICIPANTES c ");
        queryParticipanteConGrupoNulo.append("where  c.IDPARTICIPANTE in(select DISTINCT cp.idparticipante from CLASIFICACIONPARTICIPANTE cp where cp.IDGRUPO is null ");
        queryParticipanteConGrupoNulo.append(" ) AND c.IDGRUPO=? ");
        queryParticipanteConGrupoNulo.append(")	) WHERE rnum<=6 ");
        queryParticipanteConGrupoNulo.append(" ))");

        /*query para copiar de la tabla CLASIFICACIONPARTICIPANTE a CLASIFICACIONPARTICIPANTES*/
        queryCopyTabla.append("INSERT into  CLASIFICACIONPARTICIPANTES (IDPARTICIPANTE,TIPO,SUBTIPO,DESCRIPCION,ESTADODEREGISTRO,IDGRUPO) ");
        queryCopyTabla.append("SELECT IDPARTICIPANTE,TIPO,SUBTIPO,DESCRIPCION,ESTADODEREGISTRO,IDGRUPO FROM CLASIFICACIONPARTICIPANTE ");
        queryCopyTabla.append("WHERE IDGRUPO in(");
        for (int i = 0; i < arrayIdsGrupo.size(); i++) {
            queryCopyTabla.append("?");
            if (i == arrayIdsGrupo.size() - 1) {
                continue;
            } else {
                queryCopyTabla.append(",");
            }
        }
        queryCopyTabla.append(
                ") AND IDGRUPO IS NOT NULL  AND ESTADODEREGISTRO=1 ORDER BY IDPARTICIPANTE ASC");
        try {
            getConexion();
            /*Actualiza al participante que no tiene grupo en la tabla CLASIFICACIONPARTICIPANTE*/
            ps = conn.prepareStatement(queryParticipanteConGrupoNulo.toString());
            for (int i = 0; i < arrayIdsGrupo.size(); i++) {
                int bindVariable = ((Integer) arrayIdsGrupo.get(i)).intValue();
                ps.setInt(i + 1, bindVariable);
                ps.setInt(i + 2, bindVariable);
                registrosActualizados = ps.executeUpdate();
                //org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Registros actualizados:"+registrosActualizados+"-grupo:"+bindVariable);
            }

            /*Migra datos tabla CLASIFICACIONPARTICIPANTE a CLASIFICACIONPARTICIPANTES*/
            ps = conn.prepareStatement(queryCopyTabla.toString());
            for (int i = 0; i < arrayIdsGrupo.size(); i++) {
                int bindVariable = ((Integer) arrayIdsGrupo.get(i)).intValue();
                ps.setInt(i + 1, bindVariable);
            }
            registrosInsertados = ps.executeUpdate();
            if (registrosInsertados > 0) {

                aplico = true;
            } else {
                aplico = false;
            }
        } catch (SQLException ex) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error: query-->" + ex.getMessage());
        } catch (NamingException ex) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error:" + ex.getMessage());
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }

        return aplico;
    }

    public boolean aplicarParametrosPorDefaultClasificaciones() throws RemoteException {

        boolean aplico = false;

        try {
            getConexion();
            ps = conn.prepareStatement("INSERT INTO CLASIFICACIONPARTICIPANTES (IDPARTICIPANTE,TIPO,SUBTIPO,DESCRIPCION,ESTADODEREGISTRO,IDGRUPO) "
                    + " SELECT idParticipante,?,0,0,1,idGrupo FROM participantes WHERE idGrupo in( "
                    + " SELECT idGrupo FROM grupos WHERE idGrupo "
                    + " NOT IN (SELECT distinct(idGrupo) FROM CLASIFICACIONPARTICIPANTES))");

            //Se obtienen los grupos que faltan de clasificacion
            for (int i = 1; i < 7; i++) {
                ps.setInt(1, i);
                ps.addBatch();
            }
            ps.executeBatch();

        } catch (SQLException ex) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error: query-->" + ex.getMessage());
        } catch (NamingException ex) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error:" + ex.getMessage());
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }

        return aplico;
    }

    public int[] traerExtremosAniosVigentes(ObjUsuario objUsuario, String plan) throws SQLException, NamingException {
        getConexion();

        stmt = conn.createStatement();

        int[] extremos = new int[2];

        try {
            if (objUsuario.getTipo() == 1 || objUsuario.getTipo() == 5 || objUsuario.getTipo() == 6) {
                rst = stmt.executeQuery("SELECT min(grupos.aniovigente), max(grupos.aniovigente) "
                        + " FROM grupos, permisosGrupos "
                        + " WHERE grupos.estadoDeRegistro = 1 "
                        + " AND grupos.idGrupo = permisosGrupos.idGrupo "
                        + " AND permisosGrupos.plan = " + plan
                        + " AND permisosGrupos.estadoDeRegistro = 1");
            } else {
                rst = stmt.executeQuery("SELECT min(grupos.aniovigente), max(grupos.aniovigente) "
                        + " FROM grupos, permisosGrupos "
                        + " WHERE grupos.estadoDeRegistro = 1 "
                        + " AND grupos.idGrupo = permisosGrupos.idGrupo "
                        + " AND permisosGrupos.plan = " + plan
                        + " AND permisosGrupos.estadoDeRegistro = 1 "
                        + " AND permisosGrupos.idUsuario = " + objUsuario.getIdUsuario());
            }

            if (rst.next()) {
                extremos[0] = rst.getInt(1);
                extremos[1] = rst.getInt(2);
            }
        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error Consulta : " + consultaSQL);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }

        return extremos;
    }

    public Vector obtenBeneficiosAdquiridos(int idGrupo) throws SQLException, NamingException {
        Vector BA = new Vector();
        try {
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("select inicio, fin, porcentajeMonto, porcentajeIntereses, tipodemovimiento "
                    + " from beneficiosAdquiridos "
                    + " where idgrupo = " + idGrupo + " "
                    + " and estadoderegistro = 1 "
                    + "order by tipodemovimiento asc, inicio desc");
            while (rst.next()) {
                ObjBeneficioAdquirido ba = new ObjBeneficioAdquirido();
                ba.setFin(rst.getInt("fin"));
                ba.setIdGrupo(idGrupo);
                ba.setInicio(rst.getInt("inicio"));
                ba.setPorcentajeMonto(rst.getDouble("porcentajeMonto"));
                ba.setPorcentajeIntereses(rst.getDouble("porcentajeIntereses"));
                ba.setTipoMovimiento(rst.getInt("tipodemovimiento"));
                BA.add(ba);
            }
        } catch (NamingException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error al obtener conexion: obtenBeneficiosAdquiridos");
            throw e;
        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error al realizar consulta: obtenBeneficiosAdquiridos");
            throw e;
        }
        return BA;
    }

    public Vector obtenBeneficiosAdquiridosPorTipo(int idGrupo, int tipomovimiento) throws SQLException, NamingException {
        Vector BA = new Vector();
        try {
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("select inicio, fin, porcentajeMonto, porcentajeIntereses, tipodemovimiento "
                    + " from beneficiosAdquiridos "
                    + " where idgrupo = " + idGrupo + " "
                    + " and estadoderegistro = 1 "
                    + " and tipodemovimiento = " + tipomovimiento + " "
                    + "order by inicio desc");
            while (rst.next()) {
                ObjBeneficioAdquirido ba = new ObjBeneficioAdquirido();
                ba.setFin(rst.getInt("fin"));
                ba.setIdGrupo(idGrupo);
                ba.setInicio(rst.getInt("inicio"));
                ba.setPorcentajeMonto(rst.getDouble("porcentajeMonto"));
                ba.setPorcentajeIntereses(rst.getDouble("porcentajeIntereses"));
                ba.setTipoMovimiento(rst.getInt("tipodemovimiento"));
                BA.add(ba);
            }
        } catch (NamingException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error al obtener conexion: obtenBeneficiosAdquiridos");
            throw e;
        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error al realizar consulta: obtenBeneficiosAdquiridos");
            throw e;
        }
        return BA;
    }

    public String agregarBeneficiosAdquiridos(Vector ba) throws SQLException, NamingException {
        String resultado = null;
        try {
            getConexion();
            stmt = conn.createStatement();
            for (int i = 0; i < ba.size(); i++) {
                ObjBeneficioAdquirido a = (ObjBeneficioAdquirido) ba.elementAt(i);
                stmt.addBatch("insert into beneficiosAdquiridos values (" + a.getIdGrupo() + "," + a.getInicio() + "," + a.getFin() + "," + a.getPorcentajeMonto() + "," + a.getPorcentajeIntereses() + "," + a.getTipoMovimiento() + ",1)");
            }
            stmt.executeBatch();
        } catch (NamingException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error al obtener conexion: obtenBeneficiosAdquiridos");
            throw e;
        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error al realizar consulta: obtenBeneficiosAdquiridos");
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return "";
    }

    public boolean eliminarBeneficioAdquirido(int idGrupo, int tipoMovimiento) throws SQLException, NamingException {
        boolean exito = false;
        try {
            getConexion();
            stmt = conn.createStatement();
            stmt.execute("update beneficiosAdquiridos set estadoderegistro = 2 where idGrupo = " + idGrupo
                    + " and tipodemovimiento = " + tipoMovimiento
                    + " and estadoderegistro = 1 "
                    + " and inicio in (select max(inicio) "
                    + " from beneficiosAdquiridos "
                    + " where idgrupo = " + idGrupo + " "
                    + " and tipodemovimiento = " + tipoMovimiento
                    + " and estadoderegistro = 1 )");
            exito = true;
        } catch (NamingException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error al obtener conexion: obtenBeneficiosAdquiridos");
            throw e;
        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error al realizar consulta: obtenBeneficiosAdquiridos");
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return exito;
    }

    /**
     * Este método nos permite cambiar el nombre de un grupo agregándole
     * la palabra "Liquidada" y el año actual
     */
    public boolean modificaNombreDeGrupo(int idGrupo) throws SQLException,
            NamingException {
        getConexion();
        stmt = conn.createStatement();

        try {
            String nombre = "";
            rst = stmt.executeQuery(
                    "SELECT nombre FROM grupos WHERE idGrupo=" + idGrupo);
            if (rst.next()) {
                nombre = rst.getString(1);
            }

            if (nombre.indexOf("Liquidada") < 0) {
                nombre += " Liquidada " + HerramientasFecha.obtenAnio(System.currentTimeMillis());
                stmt.executeUpdate("UPDATE grupos SET "
                        + "nombre='" + nombre + "' "
                        + "WHERE idGrupo=" + idGrupo);
            }

        } catch (Exception e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error Consulta : " + consultaSQL);
            e.printStackTrace();
            throw e;
        } finally {
            returnConexion(conn, null, null, stmt);
            return true;
        }
    }

    /**
     * Este método verifica que el nombre que se registrará, así como el contrato, sean
     * los especificados en la tabla donde los registra el cliente
     */
    public boolean verificaGrupoLigadoAContrato(String contrato, String nombreEmpresa) throws SQLException,NamingException {
        getConexion();
        stmt = conn.createStatement();
        boolean encontrada = false;

        try {
            rst = stmt.executeQuery("SELECT NOM_PERSONA FROM VW_FAHO_CONTRATO WHERE NOM_PERSONA = '" + nombreEmpresa + "' AND REF_NUM_CONTRATO = '" + contrato + "'");
            if (rst.next()) {
                encontrada = true;
            }

        
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, null, null, stmt);
        }
        return encontrada;
    }

    public int obtenerPlanDeUnGrupo (int idGrupo) throws NamingException, SQLException{
        getConexion();
        stmt = conn.createStatement();
        int resultado = 0;

        try {
            rst = stmt.executeQuery("SELECT plan FROM PERMISOSGRUPOS WHERE idGrupo = " + idGrupo + " AND estadoDeRegistro = 1");
            if(rst.next()){
                resultado = rst.getInt("plan");
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, null, null, stmt);
        }
        return resultado;
    }

//Apartado Duplicacion/Clonacion de Grupos
    public String clonarGrupoPLSQL(int idGrupo) throws SQLException, NamingException, RemoteException {
        String resultado = "";

        try {
            getConexion();

            CallableStatement cs = conn.prepareCall("{ ? = call PO_UTILERIAS_GRUPO.F_CLONAR_GRUPO(?) }");
            cs.registerOutParameter(1, Types.VARCHAR);
            cs.setLong(2,idGrupo);
            cs.execute();

            resultado = cs.getString(1);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn,ps,rst,stmt,ocs);
        }
        return resultado;
    }
    
    //APARTADO CLASIFICACION
    public ObjClasificacion buscaClasificacion(int id) throws SQLException, NamingException, RemoteException {
        getConexion();
        stmt = conn.createStatement();

        ObjClasificacion objClasificacion = new ObjClasificacion();
        try {
            rst = stmt.executeQuery("SELECT * FROM clasificacion WHERE estadoDeRegistro = 1 AND id = " + id);
            if (rst.next()) {
                objClasificacion.setId(rst.getInt("id"));
                objClasificacion.setIdGrupo(rst.getInt("idGrupo"));
                objClasificacion.setIdTipoClasificacion(rst.getInt("idTipoClasificacion"));
                objClasificacion.setCodigo(rst.getString("codigo"));
                objClasificacion.setDescripcion(rst.getString("descripcion"));
                objClasificacion.setIdUsuario(rst.getInt("idUsuario"));
                objClasificacion.setIdDependencia(rst.getInt("idDependencia"));
                objClasificacion.setEstadoDeRegistro(rst.getInt("estadoDeRegistro"));
            }
        } catch (Exception e) {
            e.printStackTrace();
            String metodo = "ObjClasificacion buscaClasificacion(" + id + ")";
            throw new SQLException("\n Error BD: " + metodo );
        } finally {
            returnConexion(conn,ps,rst,stmt);
        }
        return objClasificacion;
    }
    
    public ObjClasificacion buscaClasificacion(int idGrupo, String codigo, String descripcion, int idTipoClasificacion, int idDependencia) throws SQLException, NamingException, RemoteException {
        getConexion();
        stmt = conn.createStatement();

        ObjClasificacion objClasificacion = new ObjClasificacion();
        try {
            rst = stmt.executeQuery("SELECT * FROM clasificacion WHERE estadoDeRegistro = 1 AND idGrupo = " + idGrupo + " AND codigo = '" + codigo + "' AND descripcion = '" + descripcion + "' AND idTipoClasificacion = "+ idTipoClasificacion + " AND idDependencia = " + idDependencia);
            if (rst.next()) {
                objClasificacion.setId(rst.getInt("id"));
                objClasificacion.setIdGrupo(rst.getInt("idGrupo"));
                objClasificacion.setIdTipoClasificacion(rst.getInt("idTipoClasificacion"));
                objClasificacion.setCodigo(rst.getString("codigo"));
                objClasificacion.setDescripcion(rst.getString("descripcion"));
                objClasificacion.setIdUsuario(rst.getInt("idUsuario"));
                objClasificacion.setIdDependencia(rst.getInt("idDependencia"));
                objClasificacion.setEstadoDeRegistro(rst.getInt("estadoDeRegistro"));
            }
        } catch (Exception e) {
            e.printStackTrace();
            String metodo = "ObjClasificacion buscaClasificacion(" + idGrupo + "," + codigo + "," + descripcion + "," + idTipoClasificacion + "," + idDependencia + ")";
            throw new SQLException("\n Error BD: " + metodo );
        } finally {
            returnConexion(conn,ps,rst,stmt);
        }
        return objClasificacion;
    }

    public boolean insertaClasificacion(ObjClasificacion objClasificacion) throws SQLException, NamingException, RemoteException {
        getConexion();
        stmt = conn.createStatement();

        boolean exito = false;
        try {
                stmt.executeUpdate("INSERT INTO clasificacion VALUES(''," +
                        "'" + objClasificacion.getIdGrupo() + "'," +
                        "'" + objClasificacion.getIdTipoClasificacion() + "'," +
                        "'" + objClasificacion.getCodigo() + "'," +
                        "'" + objClasificacion.getDescripcion() + "'," +
                        "'" + objClasificacion.getIdUsuario() + "'," +
                        "'" + objClasificacion.getIdDependencia() + "',1)");
                exito = true;
        } catch (SQLException e) {
                org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Error en sql: " );
                throw e;
        } finally {
                returnConexion(conn,ps,rst,stmt);
        }
        return exito;
    }

    public Hashtable traerTiposClasificacion() throws SQLException, NamingException, RemoteException {
        Hashtable htTipoClasificacion = new Hashtable();
        ObjTipoClasificacion objTipoClasificacion = null;
        try {
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT * FROM tipo_clasificacion WHERE estadoDeRegistro=1");
            while (rst.next()) {
                objTipoClasificacion = new ObjTipoClasificacion();
                objTipoClasificacion.setId(rst.getInt("id"));
                objTipoClasificacion.setDescripcion(rst.getString("descripcion"));
                objTipoClasificacion.setEstadoDeRegistro(rst.getInt("estadoDeRegistro"));
                htTipoClasificacion.put(String.valueOf(objTipoClasificacion.getId()), objTipoClasificacion);
            }
        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error(e.getMessage());
            e.printStackTrace();
        } catch (NamingException e) {
                org.apache.log4j.Logger.getLogger(MbdGrupos.class).error(e.getMessage());
        }finally {
                returnConexion(conn, ps, rst, stmt);
        }
        return htTipoClasificacion;
    }

    public Vector traerNivelesClasificacion(int idGrupo, int idTipoClasificacion, int idDependencia) throws SQLException, NamingException, RemoteException {
        Vector vectorClasificacion = new Vector();
        try {
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT c.id, c.idgrupo, c.idtipoclasificacion, c.codigo, c.descripcion, c.idusuario, c.iddependencia, c.estadoderegistro, u.login, u.password " +
                    " FROM clasificacion c,usuarios u " +
                    " WHERE c.estadoDeRegistro=1 AND u.estadoDeRegistro=1 AND " +
                    " c.idGrupo="+idGrupo+" AND c.idTipoClasificacion="+idTipoClasificacion+" AND c.idDependencia="+idDependencia+" AND " +
                    " c.idusuario=u.idusuario ORDER BY c.codigo ASC");
            while (rst.next()) {
                ObjClasificacion objClasificacion = new ObjClasificacion();
                objClasificacion.setId(rst.getInt("id"));
                objClasificacion.setIdGrupo(rst.getInt("idGrupo"));
                objClasificacion.setIdTipoClasificacion(rst.getInt("idTipoClasificacion"));
                objClasificacion.setCodigo(rst.getString("codigo"));
                objClasificacion.setDescripcion(rst.getString("descripcion"));
                objClasificacion.setIdUsuario(rst.getInt("idUsuario"));
                objClasificacion.setIdDependencia(rst.getInt("idDependencia"));
                objClasificacion.setEstadoDeRegistro(rst.getInt("estadoDeRegistro"));
                objClasificacion.setLogin(rst.getString("login"));
                objClasificacion.setPassword(rst.getString("password"));
                vectorClasificacion.addElement(objClasificacion);
            }
        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error(e.getMessage());
            e.printStackTrace();
        } catch (NamingException e) {
                org.apache.log4j.Logger.getLogger(MbdGrupos.class).error(e.getMessage());
        }finally {
                returnConexion(conn, ps, rst, stmt);
        }
        return vectorClasificacion;
    }

    public ObjClasificacion obtenerCodigoOrigen(int idClasificacion){
        ObjClasificacion objClasificacion = new ObjClasificacion();

        try{
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT ID,IDTIPOCLASIFICACION,CODIGO,DESCRIPCION,IDDEPENDENCIA FROM clasificacion WHERE estadoDeRegistro = 1 AND id= " + idClasificacion);
            if(rst.next()){
                objClasificacion.setCodigo(rst.getString("CODIGO"));
                objClasificacion.setDescripcion(rst.getString("DESCRIPCION"));
                objClasificacion.setIdTipoClasificacion(rst.getInt("IDTIPOCLASIFICACION"));
                objClasificacion.setId(rst.getInt("ID"));
                objClasificacion.setIdDependencia(rst.getInt("IDDEPENDENCIA"));
            }

        }catch (Exception e) {
            e.printStackTrace();
        }finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return objClasificacion;
    }

    public String obtenerPatronSegmentacion(int idGrupo,int idUsuario){
        String resultado = "";
        
        try{
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT ID,IDTIPOCLASIFICACION,CODIGO,DESCRIPCION,IDDEPENDENCIA FROM clasificacion WHERE estadoDeRegistro = 1 AND idGrupo= " + idGrupo + " AND idUsuario = " + idUsuario);

            ObjClasificacion objClasificacion = new ObjClasificacion();
            if(rst.next()){
                objClasificacion.setIdUsuario(idUsuario);
                objClasificacion.setIdGrupo(idGrupo);
                objClasificacion.setCodigo(rst.getString("CODIGO"));
                objClasificacion.setDescripcion(rst.getString("DESCRIPCION"));
                objClasificacion.setIdTipoClasificacion(rst.getInt("IDTIPOCLASIFICACION"));
                objClasificacion.setId(rst.getInt("ID"));
                objClasificacion.setIdDependencia(rst.getInt("IDDEPENDENCIA"));
            }
            
            if(objClasificacion.getIdTipoClasificacion() == 1){
                resultado = objClasificacion.getCodigo() + ".%";
            }else if(objClasificacion.getIdTipoClasificacion() == 2){
                //Obtener la clasificacion origen
                ObjClasificacion objClasificacionTemp = obtenerCodigoOrigen(objClasificacion.getIdDependencia());
                resultado = objClasificacionTemp.getCodigo() + "." + objClasificacion.getCodigo() + ".%";
            }else if(objClasificacion.getIdTipoClasificacion() == 3){
                //Obtener la clasificacion origen
                ObjClasificacion objClasificacionTemp = obtenerCodigoOrigen(objClasificacion.getIdDependencia());
                ObjClasificacion objClasificacionTemp2 = obtenerCodigoOrigen(objClasificacionTemp.getIdDependencia());
                resultado = objClasificacionTemp2.getCodigo() + "." + objClasificacionTemp.getCodigo() + "." +  objClasificacion.getCodigo() + ".%";
            }else if(objClasificacion.getIdTipoClasificacion() == 4){
                //Obtener la clasificacion origen
                ObjClasificacion objClasificacionTemp = obtenerCodigoOrigen(objClasificacion.getIdDependencia());
                ObjClasificacion objClasificacionTemp2 = obtenerCodigoOrigen(objClasificacionTemp.getIdDependencia());
                ObjClasificacion objClasificacionTemp3 = obtenerCodigoOrigen(objClasificacionTemp2.getIdDependencia());
                resultado = objClasificacionTemp3.getCodigo() + "." + objClasificacionTemp2.getCodigo() + "." + objClasificacionTemp.getCodigo() + "." +  objClasificacion.getCodigo() + ".%";
            }else if(objClasificacion.getIdTipoClasificacion() == 5){
                //Obtener la clasificacion origen
                ObjClasificacion objClasificacionTemp = obtenerCodigoOrigen(objClasificacion.getIdDependencia());
                ObjClasificacion objClasificacionTemp2 = obtenerCodigoOrigen(objClasificacionTemp.getIdDependencia());
                ObjClasificacion objClasificacionTemp3 = obtenerCodigoOrigen(objClasificacionTemp2.getIdDependencia());
                ObjClasificacion objClasificacionTemp4 = obtenerCodigoOrigen(objClasificacionTemp3.getIdDependencia());
                resultado = objClasificacionTemp4.getCodigo() + "." + objClasificacionTemp3.getCodigo() + "." + objClasificacionTemp2.getCodigo() + "." + objClasificacionTemp.getCodigo() + "." +  objClasificacion.getCodigo() + ".%";
            }else if(objClasificacion.getIdTipoClasificacion() == 6){
                //Obtener la clasificacion origen
                ObjClasificacion objClasificacionTemp = obtenerCodigoOrigen(objClasificacion.getIdDependencia());
                ObjClasificacion objClasificacionTemp2 = obtenerCodigoOrigen(objClasificacionTemp.getIdDependencia());
                ObjClasificacion objClasificacionTemp3 = obtenerCodigoOrigen(objClasificacionTemp2.getIdDependencia());
                ObjClasificacion objClasificacionTemp4 = obtenerCodigoOrigen(objClasificacionTemp3.getIdDependencia());
                ObjClasificacion objClasificacionTemp5 = obtenerCodigoOrigen(objClasificacionTemp4.getIdDependencia());
                resultado = objClasificacionTemp5.getCodigo() + "." + objClasificacionTemp4.getCodigo() + "." + objClasificacionTemp3.getCodigo() + "." + objClasificacionTemp2.getCodigo() + "." + objClasificacionTemp.getCodigo() + "." +  objClasificacion.getCodigo() + ".%";
            }
        }catch (Exception e) {
            e.printStackTrace();
        }finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }

    public String obtenerEtiquetaPatronSegmentacion(int idGrupo,int idUsuario){
        String resultado = "";

        try{
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT ID,IDTIPOCLASIFICACION,CODIGO,DESCRIPCION,IDDEPENDENCIA FROM clasificacion WHERE estadoDeRegistro = 1 AND idGrupo= " + idGrupo + " AND idUsuario = " + idUsuario);

            ObjClasificacion objClasificacion = new ObjClasificacion();
            if(rst.next()){
                objClasificacion.setIdUsuario(idUsuario);
                objClasificacion.setIdGrupo(idGrupo);
                objClasificacion.setCodigo(rst.getString("CODIGO"));
                objClasificacion.setDescripcion(rst.getString("DESCRIPCION"));
                objClasificacion.setIdTipoClasificacion(rst.getInt("IDTIPOCLASIFICACION"));
                objClasificacion.setId(rst.getInt("ID"));
                objClasificacion.setIdDependencia(rst.getInt("IDDEPENDENCIA"));
            }

            if(objClasificacion.getIdTipoClasificacion() == 1){
                resultado = "Region: " + objClasificacion.getDescripcion();
            }else if(objClasificacion.getIdTipoClasificacion() == 2){
                //Obtener la clasificacion origen
                ObjClasificacion objClasificacionTemp = obtenerCodigoOrigen(objClasificacion.getIdDependencia());
                resultado = "Region: " + objClasificacionTemp.getDescripcion() + " - Sucursal: " + objClasificacion.getDescripcion();
            }
        }catch (Exception e) {
            e.printStackTrace();
        }finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }
    
    public Hashtable obtenerEtiquetaPatronSegmentacionSinTitulo(int idGrupo,int idUsuario){
        Hashtable resultados = new Hashtable();
        String resultado = "";

        try{
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT ID,IDTIPOCLASIFICACION,CODIGO,DESCRIPCION,IDDEPENDENCIA FROM clasificacion WHERE estadoDeRegistro = 1 AND idGrupo= " + idGrupo + " AND idUsuario = " + idUsuario);

            ObjClasificacion objClasificacion = new ObjClasificacion();
            if(rst.next()){
                objClasificacion.setIdUsuario(idUsuario);
                objClasificacion.setIdGrupo(idGrupo);
                objClasificacion.setCodigo(rst.getString("CODIGO"));
                objClasificacion.setDescripcion(rst.getString("DESCRIPCION"));
                objClasificacion.setIdTipoClasificacion(rst.getInt("IDTIPOCLASIFICACION"));
                objClasificacion.setId(rst.getInt("ID"));
                objClasificacion.setIdDependencia(rst.getInt("IDDEPENDENCIA"));
            }

            if(objClasificacion.getIdTipoClasificacion() == 1){
                resultado = "Region: " + objClasificacion.getDescripcion();
                resultados.put("1", objClasificacion.getDescripcion());
                resultados.put("2", "");
            }else if(objClasificacion.getIdTipoClasificacion() == 2){
                //Obtener la clasificacion origen
                ObjClasificacion objClasificacionTemp = obtenerCodigoOrigen(objClasificacion.getIdDependencia());
                resultado = "Region: " + objClasificacionTemp.getDescripcion() + " - Sucursal: " + objClasificacion.getDescripcion();
                resultados.put("1", objClasificacionTemp.getDescripcion());
                resultados.put("2", objClasificacion.getDescripcion());
            }else{
                resultados.put("1", " ");
                resultados.put("2", " ");
            }
        }catch (Exception e) {
            e.printStackTrace();
        }finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultados;
    }


    public Hashtable obtenerEtiquetasDeCodigo(String patronCodigo,int idGrupo,int niveles, ObjSaldosMovimientosFA osmfaOrig){
        Hashtable resultadoFinal = new Hashtable();
        ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
        String resultado = "";

        try{
            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement("SELECT ID,IDTIPOCLASIFICACION,CODIGO,DESCRIPCION,IDDEPENDENCIA FROM clasificacion WHERE estadoDeRegistro = 1 AND idGrupo= " + idGrupo + " AND idTipoClasificacion = ? AND codigo = ? AND idDependencia = ?");

            String patron = "";
            //int vIni = 0;
            //int vFin = 3;
            int valor = 1;
            int idDependencia = 0;

            for(int i=0; i<niveles; i++){
                
                if(i==0)patron = osmfaOrig.region;
                if(i==1)patron = osmfaOrig.sucursal;
                if(i==2)patron = osmfaOrig.nomina;
                if(i==3)patron = osmfaOrig.contrato;
                if(i==4)patron = osmfaOrig.tipoParticipante;
                if(i==5)patron = osmfaOrig.puesto;

                ps.setInt(1, valor);
                ps.setString(2, patron);
                ps.setInt(3, idDependencia);
                rst = ps.executeQuery();

                ObjClasificacion objClasificacion = new ObjClasificacion();

                if(rst.next()){
                    objClasificacion.setId(rst.getInt("ID"));
                    objClasificacion.setIdTipoClasificacion(rst.getInt("IDTIPOCLASIFICACION"));
                    objClasificacion.setCodigo(rst.getString("CODIGO"));
                    objClasificacion.setDescripcion(rst.getString("DESCRIPCION"));
                    objClasificacion.setIdDependencia(rst.getInt("IDDEPENDENCIA"));

                    idDependencia = objClasificacion.getId();

                }else{
                    objClasificacion.setDescripcion(null);
                }
                
                if(valor == 1 & (null != objClasificacion.getDescripcion())){
                    resultado += ">> Region: " + objClasificacion.getDescripcion();
                    osmfa.region = objClasificacion.getDescripcion();
                }else if(valor == 1){osmfa.region = "0";}
                
                if(valor == 2 & (null != objClasificacion.getDescripcion())){
                    resultado += ">> Sucursal: " + objClasificacion.getDescripcion();
                    osmfa.sucursal = objClasificacion.getDescripcion();
                }else if(valor == 2){osmfa.sucursal = "0";}
                
                if(valor == 3 & (null != objClasificacion.getDescripcion())){
                    resultado += ">> Sec3: " + objClasificacion.getDescripcion();
                    osmfa.nomina = objClasificacion.getDescripcion();
                }else if(valor == 3){osmfa.nomina = "0";}
                
                if(valor == 4 & (null != objClasificacion.getDescripcion())){
                    resultado += ">> Sec4: " + objClasificacion.getDescripcion();
                    osmfa.contrato = objClasificacion.getDescripcion();
                }else if(valor == 4){osmfa.contrato = "0";}
                
                if(valor == 5 & (null != objClasificacion.getDescripcion())){
                    resultado += ">> Sec5: " + objClasificacion.getDescripcion();
                    osmfa.tipoParticipante = objClasificacion.getDescripcion();
                }else if(valor == 5){osmfa.tipoParticipante = "0";}
                
                if(valor == 6 & (null != objClasificacion.getDescripcion())){
                    resultado += ">> Sec6: " + objClasificacion.getDescripcion();
                    osmfa.puesto = objClasificacion.getDescripcion();
                }else if(valor == 6){osmfa.puesto = "0";}

                valor++;
//                vIni+=3;
//                vFin+=3;
            }

            resultadoFinal.put("msgSegmento", resultado);
            resultadoFinal.put("osmfaFinal", osmfa);
     

        }catch (Exception e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Ocurrio una excepcion en obtenerEtiquetasDeCodigo", e);
            e.printStackTrace();
        }finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultadoFinal;
    }

    public Hashtable obtenerEtiquetasDeCodigo2(String patronCodigo,int idGrupo,int niveles, ObjSaldosMovimientosFA osmfaOrig){
        Hashtable resultadoFinal = new Hashtable();
        ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
        String resultado = "";

        try{
            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement("SELECT ID,IDTIPOCLASIFICACION,CODIGO,DESCRIPCION,IDDEPENDENCIA FROM clasificacion WHERE estadoDeRegistro = 1 AND idGrupo= " + idGrupo + " AND idTipoClasificacion = ? AND codigo = ? AND idDependencia = ?");

            String patron = "";
            //int vIni = 0;
            //int vFin = 3;
            int valor = 1;
            int idDependencia = 0;

            for(int i=0; i<niveles; i++){
                
                if(i==0)patron = osmfaOrig.region;
                if(i==1)patron = osmfaOrig.sucursal;
                if(i==2)patron = osmfaOrig.nomina;
                if(i==3)patron = osmfaOrig.contrato;
                if(i==4)patron = osmfaOrig.tipoParticipante;
                if(i==5)patron = osmfaOrig.puesto;

                ps.setInt(1, valor);
                ps.setString(2, patron);
                ps.setInt(3, idDependencia);
                rst = ps.executeQuery();

                ObjClasificacion objClasificacion = new ObjClasificacion();

                if(rst.next()){
                    objClasificacion.setId(rst.getInt("ID"));
                    objClasificacion.setIdTipoClasificacion(rst.getInt("IDTIPOCLASIFICACION"));
                    objClasificacion.setCodigo(rst.getString("CODIGO"));
                    objClasificacion.setDescripcion(rst.getString("DESCRIPCION"));
                    objClasificacion.setIdDependencia(rst.getInt("IDDEPENDENCIA"));

                    idDependencia = objClasificacion.getId();

                }else{
                    objClasificacion.setDescripcion(null);
                }

                if(valor == 1 & (null != objClasificacion.getDescripcion())){
                    resultado += ">> Region: " + objClasificacion.getDescripcion();
                    osmfa.region = objClasificacion.getDescripcion();
                }
                if(valor == 2 & (null != objClasificacion.getDescripcion())){
                    resultado += ">> Sucursal: " + objClasificacion.getDescripcion();
                    osmfa.sucursal = objClasificacion.getDescripcion();
                }
                if(valor == 3 & (null != objClasificacion.getDescripcion())){
                    resultado += ">> Sec3: " + objClasificacion.getDescripcion();
                    osmfa.nomina = objClasificacion.getDescripcion();
                }
                if(valor == 4 & (null != objClasificacion.getDescripcion())){
                    resultado += ">> Sec4: " + objClasificacion.getDescripcion();
                    osmfa.contrato = objClasificacion.getDescripcion();
                }
                if(valor == 5 & (null != objClasificacion.getDescripcion())){
                    resultado += ">> Sec5: " + objClasificacion.getDescripcion();
                    osmfa.tipoParticipante = objClasificacion.getDescripcion();
                }
                if(valor == 6 & (null != objClasificacion.getDescripcion())){
                    resultado += ">> Sec6: " + objClasificacion.getDescripcion();
                    osmfa.puesto = objClasificacion.getDescripcion();
                }

                valor++;
//                vIni+=3;
//                vFin+=3;
            }

            resultadoFinal.put("msgSegmento", resultado);
            resultadoFinal.put("osmfaFinal", osmfa);
     

        }catch (Exception e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("Excepcion en obtenerEtiquetasDeCodigo2", e);
            e.printStackTrace();
        }finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultadoFinal;
    }
    
    
    public boolean eliminarNivelClasificacion(int idGrupo, int id, int idUsuario, int tipo) throws SQLException, NamingException, RemoteException {
        Statement stmt1=null;
        Statement stmt2=null;
        Statement stmt3=null;
        Statement stmt4=null;

        boolean exito = false;
        try {
            getConexion();
            stmt1 = conn.createStatement();
            stmt2 = conn.createStatement();
            stmt3 = conn.createStatement();
            stmt4 = conn.createStatement();
           
            stmt1.executeUpdate("UPDATE  clasificacion set estadoDeRegistro=2 WHERE idGrupo="+idGrupo+" AND id="+id+" AND estadoDeRegistro=1"); // MONEXCAMBIOS8 SE CAMBIÓ LA FORMA PARA ELIMINAR LOS NIVELES DE CLASIFICACIÓN POR MOTIVO DE PERMISOS DE LA BD DE PRE DE MONEX
            stmt2.executeUpdate("UPDATE permisosGrupos set estadoDeRegistro=2 WHERE permisosGrupos.idUsuario " +
                    " IN(select u.idUsuario from permisosGrupos p, usuarios u " +
                    " where p.estadoderegistro=1 and u.estadoderegistro=1 " +
                    " and p.idUsuario = u.idUsuario " +
                    " and u.tipo="+tipo+" " +
                    " and p.idUsuario="+idUsuario+" " +
                    " and p.idgrupo="+idGrupo+")");
            // UPDATE usuarios set estadoDeRegistro=2 WHERE idUsuario="+idUsuario+" AND tipo="+tipo+" AND estadoDeRegistro=1
            stmt3.executeUpdate("UPDATE usuarios set estadoDeRegistro=2 WHERE idUsuario="+idUsuario+" AND tipo="+tipo+" AND estadoDeRegistro=1");
            exito = true;
        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error(e.getMessage());
            e.printStackTrace();
        } catch (NamingException e) {
                org.apache.log4j.Logger.getLogger(MbdGrupos.class).error(e.getMessage());
        } finally {
            returnConexion(conn, ps, rst, stmt1);
            returnConexion(conn, ps, rst, stmt2);
            returnConexion(conn, ps, rst, stmt3);
            returnConexion(conn, ps, rst, stmt4);
        }
        return exito;
    }

    public boolean modificarClasificacion(ObjClasificacion objClasificacion) throws SQLException, NamingException, RemoteException {
        getConexion();
        stmt = conn.createStatement();
        boolean exito = false;
        try {
            stmt.executeUpdate("UPDATE clasificacion SET codigo='"+objClasificacion.getCodigo()+"', descripcion='"+objClasificacion.getDescripcion()+"' WHERE id="+objClasificacion.getId());
            exito = true;
        } catch (SQLException e) {
            e.printStackTrace();
            String metodo = "boolean actualizaClasificacion(ObjClasificacion objClasificacion)";
            throw new SQLException("\n Error BD: " + metodo );
        } finally {
            returnConexion(conn,ps,rst,stmt);
        }
        return exito;
    }

    public Vector verificaSubNivelClasificacion(int idGrupo, int idDependencia) throws SQLException, NamingException, RemoteException {
        getConexion();
        stmt = conn.createStatement();
        Vector subNivelesClasificacion = new Vector();

        try {
            rst = stmt.executeQuery("SELECT * FROM clasificacion WHERE idGrupo="+idGrupo+" AND idDependencia="+idDependencia+" AND estadoDeRegistro=1");
            while (rst.next()) {
                ObjClasificacion objClasificacion = new ObjClasificacion();
                objClasificacion.setId(rst.getInt("id"));
                objClasificacion.setIdGrupo(rst.getInt("idGrupo"));
                objClasificacion.setIdTipoClasificacion(rst.getInt("idTipoClasificacion"));
                objClasificacion.setCodigo(rst.getString("codigo"));
                objClasificacion.setDescripcion(rst.getString("descripcion"));
                objClasificacion.setIdUsuario(rst.getInt("idUsuario"));
                objClasificacion.setIdDependencia(rst.getInt("idDependencia"));
                objClasificacion.setEstadoDeRegistro(rst.getInt("estadoDeRegistro"));
                subNivelesClasificacion.add(objClasificacion);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return subNivelesClasificacion;
    }

    public String verificaCodigoClasificacionXSegmento(int idGrupo, int idTipoClasificacion, int idDependencia, String codigo) throws SQLException, NamingException, RemoteException {
        getConexion();
        stmt = conn.createStatement();
        String resultado = "";
        try {
            rst = stmt.executeQuery("SELECT * FROM clasificacion WHERE estadoDeRegistro=1 AND idGrupo="+idGrupo+" AND idTipoClasificacion="+idTipoClasificacion+" AND idDependencia="+idDependencia+" AND codigo='"+codigo+"'");
            if (rst.next()) {
                resultado = "Código Repetido, verificar Valor!";
            }
        } catch (Exception e) {
            e.printStackTrace();
            String metodo = "public String verificaCodigoClasificacionXSegmento(int idGrupo, int idTipoClasificacion, int idDependencia, String codigo)";
            throw new SQLException("\n Error BD: " + metodo );
        } finally {
            returnConexion(conn,ps,rst,stmt);
        }
        return resultado;
    }


    public boolean cierreDeGrupoAportacion_TraspasoIntegro(Vector participantes, int idGrupoAnt, int idGrupoN, String plan, String formaSaldos) throws SQLException, NamingException, RemoteException {
        boolean resultado = false;
        getConexion();
        stmt = conn.createStatement();
        Random ran = new Random();
        PreparedStatement psInsertParticipantes=null;
        PreparedStatement ps3=null;
        PreparedStatement ps4=null;
        PreparedStatement ps5=null;
        PreparedStatement psInsertCuentas=null;
        PreparedStatement ps7=null;
        PreparedStatement ps8=null;
        PreparedStatement ps9=null;

        psInsertParticipantes = conn.prepareStatement("INSERT INTO participantes (idParticipante,idGrupo,claveParticipante,nombreParticipante,rfc,loginParticipante,passwordParticipante,fechaDeIngreso,idStatus,salarioBruto,salarioNeto,passwordOriginal,estadoDeRegistro) VALUES('',?,?,?,?,?,?,?,?,?,?,?,1)");
        ps3 = conn.prepareStatement("SELECT idParticipante FROM participantes WHERE idGrupo = ? AND rfc = ? AND estadoDeRegistro = 1");
        ps4 = conn.prepareStatement("SELECT tipo, subTipo, descripcion FROM clasificacionParticipante WHERE estadoDeRegistro=1 and idGrupo=? and idParticipante=?");
        ps5 = conn.prepareStatement("INSERT INTO clasificacionParticipante (idParticipante,idGrupo,tipo,subTipo,descripcion,estadoDeRegistro) VALUES (?,?,?,?,?,1)");
        psInsertCuentas = conn.prepareStatement("INSERT INTO cuentas (idCuenta,idParticipante,fechaIngreso,estatus,plan,estadoDeRegistro) VALUES ('',?,?,?,?,1)");
        ps7 = conn.prepareStatement("SELECT idCuenta FROM cuentas WHERE idParticipante = ? AND plan = ? AND estatus = '1' AND estadoDeRegistro = 1");
        ps8 = conn.prepareStatement("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto),movimientos.tipo FROM cuentas,participantes,movimientos WHERE " +
                                    "participantes.estadoDeRegistro = 1 AND " +
                                    "participantes.idParticipante = ? AND " +
                                    "participantes.idGrupo = ? AND " +
                                    "cuentas.idParticipante= participantes.idParticipante AND " +
                                    "(cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') AND " +
                                    "cuentas.estadoDeRegistro = 1 AND " +
                                    "movimientos.idCuenta=cuentas.idCuenta " +
                                    "AND movimientos.estadoDeRegistro = 1 GROUP BY movimientos.tipo");
        ps9 = conn.prepareStatement("SELECT prestamos.idCuenta, prestamos.fecha, prestamos.direccionCorreo, prestamos.telefono, prestamos.monto, prestamos.tasa, prestamos.comision, prestamos.numeroDePagos, prestamos.formaDeposito, prestamos.estatus, prestamos.tipo, prestamos.folio, prestamos.tipoNomina, prestamos.fechaAplicacion, prestamos.id, prestamos.id_descripcion " +
                                    " FROM prestamos,cuentas,participantes WHERE " +
                                    " prestamos.estatus = ? "+
                                    " AND prestamos.estadoDeRegistro = 1 " +
                                    " AND prestamos.idCuenta = cuentas.idCuenta " +
                                    " AND cuentas.plan = ? " +
                                    " AND cuentas.estadoDeRegistro = 1 " +
                                    " AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
                                    " AND cuentas.idParticipante = participantes.idParticipante " +
                                    " AND participantes.idParticipante = ? " +
                                    " AND participantes.estadoDeRegistro = 1 " +
                                    " AND participantes.idGrupo = ? ");

        try {
            psInsertParticipantes.setInt(1,idGrupoN);
            psInsertParticipantes.setString(8,"1");
            ps3.setInt(1,idGrupoN);
            ps4.setString(1,""+idGrupoAnt);
            ps5.setInt(2,idGrupoN);
            psInsertCuentas.setInt(3,1);
            psInsertCuentas.setString(4,plan);
            ps7.setString(2,plan);
            ps8.setString(2,""+idGrupoAnt);
            ps9.setString(1,"2");
            ps9.setString(2,plan);
            ps9.setString(4,""+idGrupoAnt);

            for(int i=0; i<participantes.size(); i++){
                ObjParticipante objParticipante = (ObjParticipante)participantes.elementAt(i);

                psInsertParticipantes.setString(2,objParticipante.getClave());
                psInsertParticipantes.setString(3,objParticipante.getNombre());
                psInsertParticipantes.setString(4,objParticipante.getRfc());
                String login = NegLogin.generaLoginParticipante("" + ran.nextInt(10000), objParticipante.getNombre(), idGrupoN);
                psInsertParticipantes.setString(5,login);
                String nuevoPassword = NegPassword.generaPasswordParticipante();
                psInsertParticipantes.setString(6,nuevoPassword);
                psInsertParticipantes.setString(7,""+System.currentTimeMillis());
                psInsertParticipantes.setString(8,""+objParticipante.getSalarioBruto());
                psInsertParticipantes.setString(9,""+objParticipante.getSalarioNeto());
                psInsertParticipantes.setString(10,nuevoPassword);
                psInsertParticipantes.executeUpdate();
                
                int idParticipante = -1;
                ps3.setString(2,objParticipante.getRfc());
                rst = ps3.executeQuery();
                if(rst.next()){
                    idParticipante = rst.getInt(1);
                }
                
                ps4.setString(2, ""+objParticipante.getIdParticipante());
                rst = ps4.executeQuery();
                Vector clasificacionParticipantes = new Vector();
                while(rst.next()){
                    ObjClasificacionParticipante objClasificacionParticipante = new ObjClasificacionParticipante();
                    objClasificacionParticipante.setTipo(rst.getInt(1));
                    objClasificacionParticipante.setSubTipo(rst.getInt(2));
                    objClasificacionParticipante.setDescripcion(rst.getString(3));
                    clasificacionParticipantes.add(objClasificacionParticipante);
                }
                ps5.setInt(1,idParticipante);
                ObjClasificacionParticipante objClasificacionParticipanteAux = new ObjClasificacionParticipante();
                for (int h=0; h<clasificacionParticipantes.size(); h++){
                    objClasificacionParticipanteAux = (ObjClasificacionParticipante)clasificacionParticipantes.get(h);
                    ps5.setInt(3,objClasificacionParticipanteAux.getTipo());
                    ps5.setInt(4,objClasificacionParticipanteAux.getSubTipo());
                    ps5.setString(5,objClasificacionParticipanteAux.getDescripcion());
                    ps5.addBatch();
                }
                ps5.executeBatch();
                ps5.clearBatch();
                
                psInsertCuentas.setInt(1,idParticipante);
                psInsertCuentas.setLong(2,System.currentTimeMillis());
                psInsertCuentas.executeUpdate();

                int idCuenta = -1;
                ps7.setString(1, ""+idParticipante);
                rst = ps7.executeQuery();
                if(rst.next()){
                    idCuenta = rst.getInt(1);
                }

                ps8.setString(1,""+objParticipante.getIdParticipante());
                ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
                int tipo = 0;
                rst = ps8.executeQuery();
                while(rst.next()){
                    tipo = rst.getInt("tipo");
                    if(tipo == NegConstantes.movimientosFA.APORTACION_EMPRESA){
                        objSaldosMovimientosFA.apoEmpresa = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.APORTACION_EMPLEADO){
                        objSaldosMovimientosFA.apoEmpleado = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.APORTACION_VOLUNTARIA){
                        objSaldosMovimientosFA.apoVoluntaria = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EMPRESA){
                        objSaldosMovimientosFA.intApoEmpresa = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EMPLEADO){
                        objSaldosMovimientosFA.intApoEmpleado = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_VOLUNTARIA){
                        objSaldosMovimientosFA.intApoVoluntaria = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.PRESTAMO){
                        objSaldosMovimientosFA.prestamo = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.INTERES_PRESTAMO){
                        objSaldosMovimientosFA.intPrestamo = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.COMISION_PRESTAMO){
                        objSaldosMovimientosFA.comision = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.MOVIMIENTOS_TRANSITO){
                        objSaldosMovimientosFA.movTransito = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.INTERES_MOVIMIENTOS_TRANSITO){
                        objSaldosMovimientosFA.intMovTransito = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.RETIRO_EMPRESA){
                        objSaldosMovimientosFA.retiroEmpresa = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.RETIRO_PARTICIPANTE){
                        objSaldosMovimientosFA.retiroParticipante = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.RETIRO_VOLUNTARIA){
                        objSaldosMovimientosFA.retiroParticipanteVol = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.RETIRO_EXTRAORDINARIA){
                        objSaldosMovimientosFA.retiroExtraordinarias = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.PREPAGO_CAPITAL){
                        objSaldosMovimientosFA.prepagoCapital = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.PREPAGO_INTERESES){
                        objSaldosMovimientosFA.prepagoIntereses = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.PAGO_EXCEDIDO){
                        objSaldosMovimientosFA.pagoExcedido = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.INTERES_PAGO_EXCEDIDO){
                        objSaldosMovimientosFA.intPagoExcedido = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.INTERESES_RECIBIDOS_PRESTAMOS){
                        objSaldosMovimientosFA.intRecibidosPorPrestamo = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.RETIRO_PAGO_EXCEDIDO){
                        objSaldosMovimientosFA.retiroPagoExcedido = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.APORTACION_EXTRAORDINARIA){
                        objSaldosMovimientosFA.aportacionExtraordinaria = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EXTRAORDINARIA){
                        objSaldosMovimientosFA.intAportacionExtraordinaria = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.INTERES_RECIBIDO_DIFERENCIA_LIQUIDACION){
                        objSaldosMovimientosFA.intRecPorDifLiquidacion = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.COMISION_DEPOSITO_EXTRAORDINARIO){
                        objSaldosMovimientosFA.comisionDepositosExtr = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.COMISION_SEGURO){
                        objSaldosMovimientosFA.comisionSeguro = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.COMISION_ADMINISTRACION){
                        objSaldosMovimientosFA.comisionAdministracion = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.COMISION_2){
                        objSaldosMovimientosFA.comision2 = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.COMISION_3){
                        objSaldosMovimientosFA.comision3 = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.COMISION_4){
                        objSaldosMovimientosFA.comision4 = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.COMISION_5){
                        objSaldosMovimientosFA.comision4 = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.COMISION_RETIRO){
                        objSaldosMovimientosFA.comisionRetiro = rst.getDouble(1);
                    }else if(tipo == NegConstantes.movimientosFA.PREMIO_AL_AHORRO){
                        objSaldosMovimientosFA.premioAlAhorro = rst.getDouble(1);
                    }
                }

                if (formaSaldos.equals("1")) { //Si los Movimientos se ingresan como 'APORTACIÓN'
                    if (plan.equals("1")) { //Si plan = Fondos de Ahorro, el total se ingresa en 2 Aportaciones
                        if (objSaldosMovimientosFA.getSaldoTot()!=0) {
                            stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.APORTACION_EMPRESA+"',"+objSaldosMovimientosFA.getSaldoTot()/2+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");
                            stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.APORTACION_EMPLEADO+"',"+objSaldosMovimientosFA.getSaldoTot()/2+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");
                        }
                    }
                    if (plan.equals("3")||plan.equals("4")) { //Si plan = Cajas de Ahorro, el total se ingresa en 1 aportacion
                        if (objSaldosMovimientosFA.getSaldoTot()!=0) {
                            stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.APORTACION_EMPLEADO+"',"+objSaldosMovimientosFA.getSaldoTot()+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");
                        }
                    }
                }
                if (formaSaldos.equals("2")) { //Si los Movimientos se ingresan como 'TRASPASOS INTEGROS'
                    if (objSaldosMovimientosFA.apoEmpresa!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.APORTACION_EMPRESA+"',"+objSaldosMovimientosFA.apoEmpresa+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.apoEmpleado!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.APORTACION_EMPLEADO+"',"+objSaldosMovimientosFA.apoEmpleado+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.apoVoluntaria!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.APORTACION_VOLUNTARIA+"',"+objSaldosMovimientosFA.apoVoluntaria+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.intApoEmpresa!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.INTERES_APORTACION_EMPRESA+"',"+objSaldosMovimientosFA.intApoEmpresa+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.intApoEmpleado!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.INTERES_APORTACION_EMPLEADO+"',"+objSaldosMovimientosFA.intApoEmpleado+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.intApoVoluntaria!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.INTERES_APORTACION_VOLUNTARIA+"',"+objSaldosMovimientosFA.intApoVoluntaria+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.prestamo!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.PRESTAMO+"',"+objSaldosMovimientosFA.prestamo+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.intPrestamo!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.INTERES_PRESTAMO+"',"+objSaldosMovimientosFA.intPrestamo+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.comision!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.COMISION_PRESTAMO+"',"+objSaldosMovimientosFA.comision+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.movTransito!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.MOVIMIENTOS_TRANSITO+"',"+objSaldosMovimientosFA.movTransito+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.intMovTransito!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.INTERES_MOVIMIENTOS_TRANSITO+"',"+objSaldosMovimientosFA.intMovTransito+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.retiroEmpresa!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.RETIRO_EMPRESA+"',"+objSaldosMovimientosFA.retiroEmpresa+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.retiroParticipante!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.RETIRO_PARTICIPANTE+"',"+objSaldosMovimientosFA.retiroParticipante+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.retiroParticipanteVol!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.RETIRO_VOLUNTARIA+"',"+objSaldosMovimientosFA.retiroParticipanteVol+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.retiroExtraordinarias!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.RETIRO_EXTRAORDINARIA+"',"+objSaldosMovimientosFA.retiroExtraordinarias+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.prepagoCapital!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.PREPAGO_CAPITAL+"',"+objSaldosMovimientosFA.prepagoCapital+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.prepagoIntereses!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.PREPAGO_INTERESES+"',"+objSaldosMovimientosFA.prepagoIntereses+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.pagoExcedido!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.PAGO_EXCEDIDO+"',"+objSaldosMovimientosFA.pagoExcedido+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.intPagoExcedido!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.INTERES_PAGO_EXCEDIDO+"',"+objSaldosMovimientosFA.intPagoExcedido+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.intRecibidosPorPrestamo!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.INTERESES_RECIBIDOS_PRESTAMOS+"',"+objSaldosMovimientosFA.intRecibidosPorPrestamo+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.retiroPagoExcedido!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.RETIRO_PAGO_EXCEDIDO+"',"+objSaldosMovimientosFA.retiroPagoExcedido+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.aportacionExtraordinaria!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.APORTACION_EXTRAORDINARIA+"',"+objSaldosMovimientosFA.aportacionExtraordinaria+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.intAportacionExtraordinaria!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.INTERES_APORTACION_EXTRAORDINARIA+"',"+objSaldosMovimientosFA.intAportacionExtraordinaria+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.intRecPorDifLiquidacion!=0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('"+System.currentTimeMillis()+"','"+idCuenta+"',"+"'"+NegConstantes.movimientosFA.INTERES_RECIBIDO_DIFERENCIA_LIQUIDACION+"',"+objSaldosMovimientosFA.intRecPorDifLiquidacion+","+0+",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.comisionDepositosExtr != 0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('" + System.currentTimeMillis() + "','" + idCuenta + "'," + "'" + NegConstantes.movimientosFA.COMISION_DEPOSITO_EXTRAORDINARIO + "'," + objSaldosMovimientosFA.comisionDepositosExtr + "," + 0 + ",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.comisionSeguro != 0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('" + System.currentTimeMillis() + "','" + idCuenta + "'," + "'" + NegConstantes.movimientosFA.COMISION_SEGURO + "'," + objSaldosMovimientosFA.comisionSeguro + "," + 0 + ",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.comisionAdministracion != 0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('" + System.currentTimeMillis() + "','" + idCuenta + "'," + "'" + NegConstantes.movimientosFA.COMISION_ADMINISTRACION + "'," + objSaldosMovimientosFA.comisionAdministracion + "," + 0 + ",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.comision2 != 0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('" + System.currentTimeMillis() + "','" + idCuenta + "'," + "'" + NegConstantes.movimientosFA.COMISION_2 + "'," + objSaldosMovimientosFA.comision2 + "," + 0 + ",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.comision3 != 0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('" + System.currentTimeMillis() + "','" + idCuenta + "'," + "'" + NegConstantes.movimientosFA.COMISION_3 + "'," + objSaldosMovimientosFA.comision3 + "," + 0 + ",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.comision4 != 0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('" + System.currentTimeMillis() + "','" + idCuenta + "'," + "'" + NegConstantes.movimientosFA.COMISION_4 + "'," + objSaldosMovimientosFA.comision4 + "," + 0 + ",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.comision5 != 0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('" + System.currentTimeMillis() + "','" + idCuenta + "'," + "'" + NegConstantes.movimientosFA.COMISION_5 + "'," + objSaldosMovimientosFA.comision5 + "," + 0 + ",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.comisionRetiro != 0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('" + System.currentTimeMillis() + "','" + idCuenta + "'," + "'" + NegConstantes.movimientosFA.COMISION_RETIRO + "'," + objSaldosMovimientosFA.comisionRetiro + "," + 0 + ",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                    if (objSaldosMovimientosFA.premioAlAhorro != 0) {
                        stmt.addBatch("INSERT INTO movimientos VALUES ('" + System.currentTimeMillis() + "','" + idCuenta + "'," + "'" + NegConstantes.movimientosFA.PREMIO_AL_AHORRO + "'," + objSaldosMovimientosFA.premioAlAhorro + "," + 0 + ",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");}
                }
                stmt.executeBatch();
                stmt.clearBatch();

                //Traspaso de Prestamos solo cambiando el idCuenta
                Vector prestamos = new Vector();
                ObjPrestamo objPrestamo = null;
                ps9.setString(3,""+objParticipante.getIdParticipante());
                rst=ps9.executeQuery();
                while(rst.next()){
                    objPrestamo = new ObjPrestamo();
                    objPrestamo.setIdCuenta(rst.getInt(1));
                    objPrestamo.setFecha(rst.getLong(2));
                    objPrestamo.setDireccionCorreo(rst.getString(3));
                    objPrestamo.setTelefono(rst.getString(4));
                    objPrestamo.setMonto(rst.getDouble(5));
                    objPrestamo.setTasa(rst.getDouble(6));
                    objPrestamo.setComision(rst.getDouble(7));
                    objPrestamo.setNumeroDePagos(Integer.toString(rst.getInt(8)));
                    objPrestamo.setFormaDeposito(rst.getString(9));
                    objPrestamo.setEstatus(rst.getInt(10));
                    objPrestamo.setTipo(rst.getInt(11));
                    objPrestamo.setFolio(rst.getInt(12));
                    objPrestamo.setTipoNomina(rst.getInt(13));
                    objPrestamo.setFechaAplicacion(rst.getLong(14)); //Nota se usa temporalmente esta linea para la 'fechaAplicacion'
                    objPrestamo.setIdPrestamo(rst.getInt(15));
                    prestamos.add(objPrestamo);
                }
                if (prestamos.size()>0){
                    for (int j=0; j<prestamos.size(); j++){
                        ObjPrestamo objPrestamoAux = new ObjPrestamo();
                        objPrestamoAux = (ObjPrestamo)(prestamos.get(j));
                        stmt.addBatch("INSERT INTO prestamos (idCuenta,fecha,direccionCorreo,telefono,monto,tasa,comision,numeroDePagos,formaDeposito,estatus,tipo,estadoDeRegistro,FOLIO,TIPONOMINA,fechaAplicacion,id,ID_DESCRIPCION) "
                                + "VALUES ("+idCuenta+","+objPrestamoAux.getFecha()+",'"+objPrestamoAux.getDireccionCorreo()+"','"+objPrestamoAux.getTelefono()+"',"+objPrestamoAux.getMonto()+","+objPrestamoAux.getTasa()+","+objPrestamoAux.getComision()+","+objPrestamoAux.getNumeroDePagos()+",'"+objPrestamoAux.getFormaDeposito()+"',"+objPrestamoAux.getEstatus()+","+objPrestamoAux.getTipo()+",1,"+objPrestamoAux.getFolio()+","+objPrestamoAux.getTipoNomina()+","+objPrestamoAux.getFechaAplicacion()+","+objPrestamoAux.getIdPrestamo()+",0)");
                    }
                    stmt.executeBatch();
                    stmt.clearBatch();
                }
                
            } //Cierra ciclo for() de Participantes
            resultado = true;
        } catch (SQLException e) {
            e.printStackTrace();
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error(e.getMessage());
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("cierreDeGrupoAportacion_TraspasoIntegro(Vector participantes, int idGrupoAnt, int idGrupoN, String plan, String formaSaldos): Error sql");
            resultado = false;
        } catch (Exception e) {
            e.printStackTrace();
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error(e.getMessage());
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error("cierreDeGrupoAportacion_TraspasoIntegro(Vector participantes, int idGrupoAnt, int idGrupoN, String plan, String formaSaldos): Error sql");
            resultado = false;
        } finally {
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, psInsertParticipantes, rst, stmt);
            returnConexion(conn, ps3, rst, stmt);
            returnConexion(conn, ps4, rst, stmt);
            returnConexion(conn, ps5, rst, stmt);
            returnConexion(conn, psInsertCuentas, rst, stmt);
            returnConexion(conn, ps7, rst, stmt);
            returnConexion(conn, ps8, rst, stmt);
            returnConexion(conn, ps9, rst, stmt);
        }
        return resultado;
    }

    public StringBuffer export_Empresa(int idGrupo) throws NamingException, SQLException{
        
        getConexion();
        stmt = conn.createStatement();
        
        StringBuffer resultado = new StringBuffer();
        String consultaGrupos = "SELECT IDGRUPO,NOMBRE,LOGIN,PASSWORD,ESTATUS,ANIOVIGENTE FROM GRUPOS WHERE estadoDeRegistro = 1 AND idGrupo = " + idGrupo;
        String consultaParametrosComerciales = "SELECT IDGRUPO,IDTIPOPARAMETROCOMERCIAL,VALOR FROM PARAMETROSCOMERCIALES WHERE estadoDeRegistro = 1 AND idGrupo = " + idGrupo + " ORDER BY idTipoParametroComercial ASC";
        String consultaParticipantes = "SELECT IDGRUPO,IDPARTICIPANTE,CLAVEPARTICIPANTE,NOMBREPARTICIPANTE,RFC,LOGINPARTICIPANTE,PASSWORDPARTICIPANTE,FECHADEINGRESO,IDSTATUS,SALARIOBRUTO,SALARIONETO,PASSWORDORIGINAL,CLABE,SPEI FROM PARTICIPANTES WHERE estadoDeRegistro = 1 AND idGrupo = " + idGrupo;
        String consultaCuentas = "SELECT IDCUENTA,IDPARTICIPANTE,FECHAINGRESO,ESTATUS,PLAN FROM CUENTAS WHERE estadoDeRegistro = 1 AND idParticipante IN(SELECT DISTINCT(idParticipante) FROM participantes WHERE estadoDeRegistro = 1 AND idGrupo = " + idGrupo + ")";
        //String consultaPrestamos = "SELECT IDCUENTA,FECHA,DIRECCIONCORREO,TELEFONO,MONTO,TASA,COMISION,NUMERODEPAGOS,FORMADEPOSITO,ESTATUS,TIPO,FOLIO,TIPONOMINA,FECHAAPLICACION,ID,IDDESCRIPCION FROM PRESTAMOS WHERE estadoDeRegistro = 1 AND idCuenta IN" + 
        //        " (SELECT DISTINCT(cuentas.idCuenta) FROM participantes,cuentas WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = " + idGrupo +
        //        " AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1)";
        String consultaMovimientos = "SELECT FECHA,IDCUENTA,TIPO,MONTO,SALDO FROM MOVIMIENTOS WHERE estadoDeRegistro = 1 AND idCuenta IN" + 
                " (SELECT DISTINCT(cuentas.idCuenta) FROM participantes,cuentas WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = " + idGrupo +
                " AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1)";
        
        try{
            rst = stmt.executeQuery(consultaGrupos);
            
            if(rst.next()){
                resultado.append("INSERT INTO GRUPOS VALUES(");
                resultado.append(rst.getString("IDGRUPO"));
                resultado.append(",'");
                resultado.append(rst.getString("NOMBRE"));
                resultado.append("','");
                resultado.append(rst.getString("LOGIN"));
                resultado.append("','");
                resultado.append(rst.getString("PASSWORD"));
                resultado.append("',");
                resultado.append(rst.getString("ESTATUS"));
                resultado.append(",1,");
                resultado.append(rst.getString("ANIOVIGENTE"));
                resultado.append(")\n\n");
            }
            
            rst = stmt.executeQuery(consultaParametrosComerciales);
            
            while(rst.next()){
                resultado.append("INSERT INTO PARAMETROSCOMERCIALES VALUES(");
                resultado.append(rst.getString("IDGRUPO"));
                resultado.append(",");
                resultado.append(rst.getString("IDTIPOPARAMETROCOMERCIAL"));
                resultado.append(",'");
                resultado.append(rst.getString("VALOR"));
                resultado.append("',1)\n");
            }
            resultado.append("\n");
            
            rst = stmt.executeQuery(consultaParticipantes);
            while(rst.next()){
                resultado.append("INSERT INTO PARTICIPANTES VALUES(");
                resultado.append(rst.getString("IDGRUPO"));
                resultado.append(",");
                resultado.append(rst.getString("IDPARTICIPANTE"));
                resultado.append(",'");
                resultado.append(rst.getString("CLAVEPARTICIPANTE"));
                resultado.append("','");
                resultado.append(rst.getString("NOMBREPARTICIPANTE"));
                resultado.append("','");
                resultado.append(rst.getString("RFC"));
                resultado.append("','");
                resultado.append(rst.getString("LOGINPARTICIPANTE"));
                resultado.append("','");
                resultado.append(rst.getString("PASSWORDPARTICIPANTE"));
                resultado.append("',");
                resultado.append(rst.getString("FECHADEINGRESO"));
                resultado.append(",");
                resultado.append(rst.getString("IDSTATUS"));
                resultado.append(",");
                resultado.append(rst.getString("SALARIOBRUTO"));
                resultado.append(",");
                resultado.append(rst.getString("SALARIONETO"));
                resultado.append(",1,'");
                resultado.append(rst.getString("PASSWORDORIGINAL"));
                resultado.append("','");
                resultado.append(rst.getString("CLABE"));
                resultado.append("','");
                resultado.append(rst.getString("SPEI"));
                resultado.append("')\n");
            }
            resultado.append("\n");
            
            rst = stmt.executeQuery(consultaCuentas);
            while(rst.next()){
                resultado.append("INSERT INTO CUENTAS VALUES(");
                resultado.append(rst.getString("IDCUENTA"));
                resultado.append(",");
                resultado.append(rst.getString("IDPARTICIPANTE"));
                resultado.append(",");
                resultado.append(rst.getString("FECHAINGRESO"));
                resultado.append(",");
                resultado.append(rst.getString("ESTATUS"));
                resultado.append(",");
                resultado.append(rst.getString("PLAN"));
                resultado.append(",1)\n");
            }
            resultado.append("\n");
            
            rst = stmt.executeQuery(consultaMovimientos);
            while(rst.next()){
                resultado.append("INSERT INTO MOVIMIENTOS VALUES(");
                resultado.append(rst.getString("FECHA"));
                resultado.append(",");
                resultado.append(rst.getString("IDCUENTA"));
                resultado.append(",");
                resultado.append(rst.getString("TIPO"));
                resultado.append(",");
                resultado.append(rst.getString("MONTO"));
                resultado.append(",");
                resultado.append(rst.getString("SALDO"));
                resultado.append(",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")\n");
            }
            
        }catch(Exception e){
            e.printStackTrace();
        }finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }
 
    public StringBuffer generaMovimientos(int idGrupo) throws NamingException, SQLException {
        
        getConexion();
        stmt = conn.createStatement();
        StringBuffer resultado = new StringBuffer();
        String consultaCuentasClave = "SELECT cc.idcuenta AS cuenta_nueva " +
                                        "FROM cuentas_clave cc, cuentas_temp ct, participantes_temp pt " +
                                        "WHERE cc.claveparticipante = pt.claveparticipante " +
                                        "AND pt.idparticipante = ct.idparticipante AND ct.idcuenta = ?";
        Mbd conexion2 = new Mbd();
        conexion2.getConexion();
        conexion2.stmt = conexion2.conn.createStatement();
        PreparedStatement ps1 = conexion2.conn.prepareStatement(consultaCuentasClave);
        String consultaMovimientos = "SELECT FECHA,IDCUENTA,TIPO,MONTO,SALDO FROM MOVIMIENTOS_TEMP WHERE estadoDeRegistro = 1 AND idCuenta IN" + 
                " (SELECT DISTINCT(cuentas_temp.idCuenta) FROM participantes_temp,cuentas_temp WHERE participantes_temp.estadoDeRegistro = 1 AND participantes_temp.idGrupo = " + idGrupo +
                " AND participantes_temp.idParticipante = cuentas_temp.idParticipante AND cuentas_temp.estadoDeRegistro = 1)";

        try{
            
            rst = stmt.executeQuery(consultaMovimientos); // Recorremos todos los movimientos en la tabla temporal
            while(rst.next()){
                
                int cuentaNueva = 0;
                String cuentaVieja = rst.getString("IDCUENTA");
                ps1.setString(1, cuentaVieja);
                conexion2.rst = ps1.executeQuery(); // Obtenemos la nueva cuenta, en base a la cuenta temporal
                if(conexion2.rst.next()) {
                    cuentaNueva = conexion2.rst.getInt(1);
                }
                
                resultado.append("INSERT INTO MOVIMIENTOS VALUES(");
                resultado.append(rst.getString("FECHA"));
                resultado.append(",");
                resultado.append(cuentaNueva);
                resultado.append(",");
                resultado.append(rst.getString("TIPO"));
                resultado.append(",");
                resultado.append(rst.getString("MONTO"));
                resultado.append(",");
                resultado.append(rst.getString("SALDO"));
                resultado.append(",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+");<br/>");
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally {
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conexion2.conn, conexion2.ps, conexion2.rst, conexion2.stmt);
        }
        return resultado;
    }
    
    
    public int totalEmpresas (String plan)throws SQLException, NamingException, RemoteException {
        getConexion();
        stmt = conn.createStatement();
        int resultado = 0;
        try {
            /*
            rst = stmt.executeQuery("SELECT count(DISTINCT(pg.idGrupo)) FROM permisosgrupos pg WHERE " +
                                    " pg.estadoderegistro = 1 AND " +
                                    " pg.plan = " + plan +
                                    " AND pg.idGrupo IN(SELECT DISTINCT(idGrupo) FROM parametroscomerciales WHERE " +
                                    " parametroscomerciales.idtipoparametrocomercial = 163 AND " +
                                    " parametroscomerciales.estadoDeRegistro = 1 AND " +
                                    " parametroscomerciales.valor = 'No')");
            */        
            
            rst = stmt.executeQuery("SELECT COUNT( DISTINCT(grupos.idGrupo)) FROM grupos,permisosGrupos,usuarios WHERE " +
                                    "                        grupos.idgrupo IN(SELECT DISTINCT(parametroscomerciales.idGrupo) FROM grupos,parametroscomerciales,permisosGrupos WHERE " +
                                    "                        parametroscomerciales.idtipoparametrocomercial = 163 AND " +
                                    "                        parametroscomerciales.estadoDeRegistro = 1 AND " +
                                    "                        parametroscomerciales.valor = 'No' AND " +
                                    "                        parametroscomerciales.idgrupo = grupos.idgrupo AND " +
                                    "                        permisosgrupos.estadoderegistro = 1 AND " +
                                    "                        permisosGrupos.plan = " + plan +
                                    "                        AND grupos.idgrupo = permisosGrupos.idgrupo AND " +
                                    "                        grupos.estadoderegistro = 1 " +
                                    "                        ) AND " +
                                    "                        grupos.estadoderegistro = 1 AND " +
                                    "                        permisosGrupos.idgrupo = grupos.idgrupo AND " +
                                    "                        permisosGrupos.plan = " + plan +
                                    "                        AND permisosGrupos.estadoderegistro = 1 AND " +
                                    "                        permisosGrupos.idusuario = usuarios.idusuario AND " +
                                    "                        usuarios.tipo = " + sis.neg.NegConstantes.TIPO_USUARIO_EJECUTIVO_CUENTA +
                                    "                        AND usuarios.estadoderegistro = 1"); 
                    
            if(rst.next()) {
                resultado = rst.getInt(1) ;
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn,ps,rst,stmt);
        }
        return resultado;
    }
    
 public String insertaClasificacionPorArchivo(ArrayList regionSucursalNomina, int idGrupo, int idPlan) throws SQLException, NamingException, RemoteException {
        String mensaje = "";
        int contadorRegiones = 0;
        int contadorSucursales = 0;
        int contadorTipoNomina = 0;
        
        PreparedStatement psInsertUsuario = null;
        PreparedStatement psSelectUsuario = null;
        PreparedStatement psInsertPermisosGrupo = null;
        PreparedStatement psUpdateUsuario = null;
        
        PreparedStatement psClasificacionInserta = null;
        
        //REGION
        PreparedStatement psRegionConsulta = null;
        //SUCURSAL
        PreparedStatement psSucursalConsulta = null;
        //NOMINA
        PreparedStatement psNominaConsulta = null;
        
        int idUsuario = 0;
            getConexion();

            psClasificacionInserta = conn.prepareStatement("INSERT INTO Clasificacion (ID, IDGRUPO, IDTIPOCLASIFICACION, CODIGO, DESCRIPCION, IDUSUARIO, IDDEPENDENCIA, ESTADODEREGISTRO) values ('',?,?,?,?,?,?,1)");
            //Region
            psRegionConsulta = conn.prepareStatement("SELECT ID FROM CLASIFICACION WHERE IDGRUPO=? AND CODIGO =? AND IDTIPOCLASIFICACION=? AND ESTADODEREGISTRO=1");
            //Sucursal
            psSucursalConsulta = conn.prepareStatement("SELECT ID FROM CLASIFICACION WHERE IDGRUPO=? AND CODIGO =? AND IDTIPOCLASIFICACION=? AND ESTADODEREGISTRO=1");
            //Nómina
            psNominaConsulta = conn.prepareStatement("SELECT ID FROM CLASIFICACION WHERE IDGRUPO=? AND CODIGO =? AND IDTIPOCLASIFICACION=? AND IDDEPENDENCIA=? AND ESTADODEREGISTRO=1");
            
            psInsertUsuario = conn.prepareStatement("INSERT INTO usuarios (IDUSUARIO,LOGIN,PASSWORD,NOMBRE,DIRECCIONCORREO,TELEFONO,TIPO,ESTADODEREGISTRO,PASSWORDELIMINACION) VALUES('',?,?,?,?,?,?,1,?)");
            psSelectUsuario = conn.prepareStatement("SELECT idUsuario FROM usuarios WHERE login=? AND password=? AND nombre=? AND direccionCorreo=? AND telefono=? AND estadoDeRegistro=1");
            psInsertPermisosGrupo = conn.prepareStatement("INSERT INTO permisosGrupos (IDUSUARIO,IDGRUPO,PLAN,ESTADODEREGISTRO) VALUES(?,?,?,1)");
            psUpdateUsuario = conn.prepareStatement("UPDATE usuarios set login=? where idUsuario=? AND estadoDeRegistro=1");

        try {
            for (int i = 0; i< regionSucursalNomina.size(); i++) {
                ObjClasificacion[] objClasifArray = (ObjClasificacion[]) regionSucursalNomina.get(i);
                ObjClasificacion objClasificionRegion = objClasifArray[0];
                int idRegion = 0;
                psRegionConsulta.setInt(1, idGrupo);
                psRegionConsulta.setString(2, objClasificionRegion.getCodigo());
                psRegionConsulta.setInt(3, 1);
                rst = psRegionConsulta.executeQuery();
                boolean existeCodigoRegion;
                existeCodigoRegion = rst.next();
                if (existeCodigoRegion) {
                   idRegion = rst.getInt(1);
                } else {
                    idUsuario = this.insertaUsuarioConClasificacion(idGrupo, idPlan, 1, psInsertUsuario, psSelectUsuario, psInsertPermisosGrupo, psUpdateUsuario);
                    psClasificacionInserta.setInt(1, idGrupo);
                    psClasificacionInserta.setInt(2, 1);//Tipo
                    psClasificacionInserta.setString(3, objClasificionRegion.getCodigo());
                    psClasificacionInserta.setString(4, objClasificionRegion.getDescripcion());
                    psClasificacionInserta.setInt(5, idUsuario);
                    psClasificacionInserta.setInt(6, 0);//Dependencia
                    psClasificacionInserta.executeUpdate();
                    contadorRegiones++;
                }
                
                rst = psRegionConsulta.executeQuery();
                if (rst.next()) {
                    idRegion = rst.getInt(1);
                }
                //SUCURSAL
                ObjClasificacion objClasificionSucursal = objClasifArray[1];
                int idSucursal = 0;
                psSucursalConsulta.setInt(1, idGrupo);
                psSucursalConsulta.setString(2, objClasificionSucursal.getCodigo());
                psSucursalConsulta.setInt(3, 2);//Tipo
                rst = psSucursalConsulta.executeQuery();
                boolean existeCodigoSucursal;
                existeCodigoSucursal = rst.next();
                if (existeCodigoSucursal) {
                    idSucursal = rst.getInt(1);
                } else {
                    idUsuario = this.insertaUsuarioConClasificacion(idGrupo, idPlan, 1, psInsertUsuario, psSelectUsuario, psInsertPermisosGrupo, psUpdateUsuario);
                    psClasificacionInserta.setInt(1, idGrupo);
                    psClasificacionInserta.setInt(2, 2);
                    psClasificacionInserta.setString(3, objClasificionSucursal.getCodigo());
                    psClasificacionInserta.setString(4, objClasificionSucursal.getDescripcion());
                    psClasificacionInserta.setInt(5, idUsuario);
                    psClasificacionInserta.setInt(6, idRegion);//Dependencia
                    psClasificacionInserta.executeUpdate();
                    contadorSucursales++;
                }
                rst = psSucursalConsulta.executeQuery();
                if (rst.next()) {
                    idSucursal = rst.getInt(1);
                }
                //NÓMINA
                ObjClasificacion objClasificionNomina = objClasifArray[2];
                psNominaConsulta.setInt(1, idGrupo);
                psNominaConsulta.setString(2, objClasificionNomina.getCodigo());
                psNominaConsulta.setInt(3, 3);//Tipo
                psNominaConsulta.setInt(4, objClasificionNomina.getIdDependencia());
                rst = psNominaConsulta.executeQuery();
                boolean existeCodigoNomina;
                existeCodigoNomina = rst.next();
                if (!existeCodigoNomina) {
                    idUsuario = this.insertaUsuarioConClasificacion(idGrupo, idPlan, 1, psInsertUsuario, psSelectUsuario, psInsertPermisosGrupo, psUpdateUsuario);
                    psClasificacionInserta.setInt(1, idGrupo);
                    psClasificacionInserta.setInt(2, 3);
                    psClasificacionInserta.setString(3, objClasificionNomina.getCodigo());
                    psClasificacionInserta.setString(4, objClasificionNomina.getDescripcion());
                    psClasificacionInserta.setInt(5, idUsuario);
                    psClasificacionInserta.setInt(6, idSucursal);//Dependencia
                    psClasificacionInserta.executeUpdate();
                    contadorTipoNomina++;
                }
            }
            
            mensaje+=contadorRegiones>0?"<p>Se agregaron "+contadorRegiones+" regiones</p>":"";
            mensaje+=contadorSucursales>0?"<p>Se agregaron "+contadorSucursales+" sucursales</p>":"";
            mensaje+=contadorTipoNomina>0?"<p>Se agregaron "+contadorTipoNomina+" tipos de nómina</p>":"";
        } catch (SQLException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error(e.getMessage());
            e.printStackTrace();
            mensaje+="Ocurrio una excepcion en la consulta : "+e.getMessage();
            throw e;
        } catch (NamingException e) {
            org.apache.log4j.Logger.getLogger(MbdGrupos.class).error(e.getMessage());
            mensaje+="Ocurrio una excepcion en la nomenclatura : "+e.getMessage();
            throw e;
        } finally {
            returnConexion(conn, psRegionConsulta, rst, stmt);
            returnConexion(conn, psInsertUsuario, rst, stmt);
            returnConexion(conn, psSelectUsuario, rst, stmt);
            returnConexion(conn, psInsertPermisosGrupo, rst, stmt);
            returnConexion(conn, psUpdateUsuario, rst, stmt);
            returnConexion(conn, psSucursalConsulta, rst, stmt);
            returnConexion(conn, psNominaConsulta, rst, stmt);
        }
        return mensaje;

    }

 private int insertaUsuarioConClasificacion(int idGrupo, int idPlan, int tipoClasificacion, PreparedStatement psInsertUsuario, PreparedStatement psSelectUsuario, PreparedStatement psInsertPermisosGrupo, PreparedStatement psUpdateUsuario) throws SQLException, NamingException {
        int maxId = 0;
        ObjUsuario objUsuario = new ObjUsuario();

        String tempLogin = "uc".concat(Integer.toString(idGrupo)) + "t".concat(Integer.toString(tipoClasificacion));
        objUsuario.setLogin(tempLogin);

        String tempPassword = "";
        Random randomGenerator = new Random();
        for (int i = 1; i <= 6; i++) {
            int randomInt = randomGenerator.nextInt(9);
            tempPassword = tempPassword + randomInt;
        }
        objUsuario.setPassword(tempPassword);

        ObjGrupo objGrupo = this.buscaGrupo(idGrupo);
        objUsuario.setNombre("Usuario de " + objGrupo.getNombre());
        objUsuario.setDireccionCorreo("sincorreo@corporativo-ag.com.mx");
        objUsuario.setTelefono("55");
        objUsuario.setTipo(NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION);

        psInsertUsuario.setString(1, objUsuario.getLogin());
        psInsertUsuario.setString(2, objUsuario.getPassword());
        psInsertUsuario.setString(3, objUsuario.getNombre());
        psInsertUsuario.setString(4, objUsuario.getDireccionCorreo());
        psInsertUsuario.setString(5, objUsuario.getTelefono());
        psInsertUsuario.setInt(6, objUsuario.getTipo());
        psInsertUsuario.setInt(7, idGrupo);
        psInsertUsuario.executeUpdate();

        psSelectUsuario.setString(1, objUsuario.getLogin());
        psSelectUsuario.setString(2, objUsuario.getPassword());
        psSelectUsuario.setString(3, objUsuario.getNombre());
        psSelectUsuario.setString(4, objUsuario.getDireccionCorreo());
        psSelectUsuario.setString(5, objUsuario.getTelefono());

        rst = psSelectUsuario.executeQuery();
        if (rst.next()) {
            maxId = rst.getInt(1);
        }
        psInsertPermisosGrupo.setInt(1, maxId);
        psInsertPermisosGrupo.setInt(2, idGrupo);
        psInsertPermisosGrupo.setInt(3, idPlan);
        psInsertPermisosGrupo.executeUpdate();

        tempLogin = tempLogin + "id".concat(Integer.toString(maxId));
        psUpdateUsuario.setString(1, tempLogin);
        psUpdateUsuario.setInt(2, maxId);
        psUpdateUsuario.executeUpdate();
        
        return maxId;
    }

   
    
}
