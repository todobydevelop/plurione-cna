package sis.mbd;

import java.io.BufferedReader;
import java.io.FileNotFoundException;
import java.io.FileReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.sql.*;
import java.util.*;
import sis.neg.*;
import sis.dat.*;
import sis.obj.*;
import javax.naming.NamingException;
import java.rmi.RemoteException;
import org.apache.log4j.Logger;

public class MbdAportacion extends Mbd {

    public MbdAportacion() {
        super();
    }

    public Vector verificarParticipantesFaltantes(int idGrupo, String plan, Vector elementoAportacion) throws SQLException, NamingException {

        getConexion();
        stmt = conn.createStatement();
        ps = conn.prepareStatement("SELECT p.idGrupo,p.idParticipante,p.claveParticipante,p.nombreParticipante,p.rfc,p.loginParticipante,p.passwordParticipante,p.fechaDeIngreso,p.idStatus,p.salarioBruto,p.salarioNeto,c.estatus "
                + "FROM participantes p,cuentas c WHERE p.idParticipante=c.idParticipante AND c.estadoDeRegistro=1 AND p.claveParticipante = ? AND p.idGrupo = ? AND p.estadoDeRegistro = 1 AND c.plan=?");

        Iterator participantesFaltantes = null;
        HashSet rfcsExistentes = new HashSet();
        Vector participanteQueNoAportan = new Vector();
        sis.obj.ObjParticipante objParticipante = null;

        try {
            rst = stmt.executeQuery("SELECT claveParticipante FROM participantes WHERE  idGrupo= " + idGrupo + "  AND estadoDeRegistro = 1");
            while (rst.next()) {
                rfcsExistentes.add(rst.getString("claveParticipante"));
            }

            if (plan.equals("1") || plan.equals("3") || plan.equals("4")) {
                for (int i = 0; i < elementoAportacion.size(); i++) {
                    DatAportacionFA datAportacionFA = (DatAportacionFA) elementoAportacion.elementAt(i);
                    rfcsExistentes.remove(datAportacionFA.getClave());
                }
            } else if (plan.equals("2")) {
                for (int i = 0; i < elementoAportacion.size(); i++) {
                    DatAportacionPP datAportacionPP = (DatAportacionPP) elementoAportacion.elementAt(i);
                    rfcsExistentes.remove(datAportacionPP.getClave());
                }
            }

            participantesFaltantes = rfcsExistentes.iterator();

            ps.setInt(2, idGrupo);
            ps.setString(3, plan);
            while (participantesFaltantes.hasNext()) {
                ps.setString(1, "" + participantesFaltantes.next());
                rst = ps.executeQuery();
                if (rst.next()) {
                    objParticipante = new sis.obj.ObjParticipante();
                    objParticipante.setIdGrupo(rst.getInt(1));
                    objParticipante.setIdParticipante(rst.getInt(2));
                    objParticipante.setClave(rst.getString(3));
                    objParticipante.setNombre(rst.getString(4));
                    objParticipante.setRfc(rst.getString(5));
                    objParticipante.setLogin(rst.getString(6));
                    objParticipante.setPassword(rst.getString(7));
                    objParticipante.setFechaIngreso(rst.getLong(8));
                    objParticipante.setIdStatus(rst.getInt(9));
                    objParticipante.setSalarioBruto(10);
                    objParticipante.setSalarioNeto(11);
                    if (!(rst.getInt(12) == 3)) {
                        participanteQueNoAportan.add(objParticipante);
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
          
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return participanteQueNoAportan;
    }

    public ArrayList verificarParticipantesFaltantesArrayList(int idGrupo, String plan, ArrayList elementoAportacion) throws SQLException, NamingException {

        getConexion();
        stmt = conn.createStatement();
        ps = conn.prepareStatement("SELECT p.idGrupo,p.idParticipante,p.claveParticipante,p.nombreParticipante,p.rfc,p.loginParticipante,p.passwordParticipante,p.fechaDeIngreso,p.idStatus,p.salarioBruto,p.salarioNeto,c.estatus "
                + "FROM participantes p,cuentas c WHERE p.idParticipante=c.idParticipante AND c.estadoDeRegistro=1 AND p.claveParticipante = ? AND p.idGrupo = ? AND p.estadoDeRegistro = 1 AND c.plan=?");

        Iterator participantesFaltantes = null;
        HashSet rfcsExistentes = new HashSet();
        ArrayList participanteQueNoAportan = new ArrayList();
        sis.obj.ObjParticipante objParticipante = null;

        try {
            rst = stmt.executeQuery("SELECT claveParticipante FROM participantes WHERE  idGrupo= " + idGrupo + "  AND estadoDeRegistro = 1");
            while (rst.next()) {
                rfcsExistentes.add(rst.getString("claveParticipante"));
            }

            if (plan.equals("1") || plan.equals("3") || plan.equals("4")) {
                for (int i = 0; i < elementoAportacion.size(); i++) {
                    DatAportacionFA datAportacionFA = (DatAportacionFA) elementoAportacion.get(i);
                    rfcsExistentes.remove(datAportacionFA.getClave());
                }
            } else if (plan.equals("2")) {
                for (int i = 0; i < elementoAportacion.size(); i++) {
                    DatAportacionPP datAportacionPP = (DatAportacionPP) elementoAportacion.get(i);
                    rfcsExistentes.remove(datAportacionPP.getClave());
                }
            }

            participantesFaltantes = rfcsExistentes.iterator();

            ps.setInt(2, idGrupo);
            ps.setString(3, plan);
            while (participantesFaltantes.hasNext()) {
                ps.setString(1, "" + participantesFaltantes.next());
                rst = ps.executeQuery();
                if (rst.next()) {
                    objParticipante = new sis.obj.ObjParticipante();
                    objParticipante.setIdGrupo(rst.getInt(1));
                    objParticipante.setIdParticipante(rst.getInt(2));
                    objParticipante.setClave(rst.getString(3));
                    objParticipante.setNombre(rst.getString(4));
                    objParticipante.setRfc(rst.getString(5));
                    objParticipante.setLogin(rst.getString(6));
                    objParticipante.setPassword(rst.getString(7));
                    objParticipante.setFechaIngreso(rst.getLong(8));
                    objParticipante.setIdStatus(rst.getInt(9));
                    objParticipante.setSalarioBruto(10);
                    objParticipante.setSalarioNeto(11);
                    if (!(rst.getInt(12) == 3)) {
                        participanteQueNoAportan.add(objParticipante);
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return participanteQueNoAportan;
    }

    public void insertaAportacionesExtraordinarias(Vector movimientos, Hashtable parametros) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();
        ps = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");

        try {
            for (int i = 0; i < movimientos.size(); i++) {
                ObjMovimiento objMovimiento = (ObjMovimiento) movimientos.elementAt(i);
                ps.setLong(1, objMovimiento.getFecha());
                ps.setInt(2, objMovimiento.getIdCuenta());
                ps.setInt(3, objMovimiento.getTipo());
                ps.setDouble(4, objMovimiento.getMonto());
                ps.setDouble(5, 0);
                ps.setLong(6, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                ps.executeUpdate();
                if (Double.parseDouble((String) parametros.get("79")) > 0.0) {
                    insertaMovimiento(ps, objMovimiento.getFecha(), objMovimiento.getIdCuenta(), 1030, Double.parseDouble((String) parametros.get("79")), 0);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();

        
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

    public Hashtable verificarReingresos(int idGrupo, String plan, Vector elementosArchivo) throws SQLException, NamingException {
        long t1 = System.currentTimeMillis();
        getConexion();
        stmt = conn.createStatement();

        //En esta consulta eliminamos el segundo PS que solamente incluía el caso de que el participante estuviera liquidado y la comparación se hace durante la comparación
        ps = conn.prepareStatement("SELECT cuentas.idParticipante,cuentas.estatus \nFROM participantes,cuentas \nWHERE"
                + " participantes.idGrupo = ?"
                + " \nAND participantes.claveParticipante = ?"
                + " \nAND participantes.estadoDeRegistro = 1 "
                + " \nAND participantes.idParticipante = cuentas.idParticipante"
                + " \nAND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312' OR cuentas.estatus='3') AND cuentas.plan = ?"
                + " \nAND cuentas.estadoDeRegistro = 1  order by cuentas.fechaIngreso desc");

        Vector elementoAportacion = null;
        Vector elementoClasificacion = null;

        Vector reingresos = null;
        Vector normales = null;
        Vector nuevos = null;
        Vector beneficiarios = null;
        Vector conPrepago = null;
        Hashtable resultado = null;

        Vector nuevosClasif = null;
        Vector normalesClasif = null;
        Vector reingresosClasif = null;

        try {

            if (plan.equals("1") | plan.equals("3") | plan.equals("4")) {
                elementoAportacion = (Vector) elementosArchivo.elementAt(0);  //Todos estos son cambios por el nuevo layout
                elementoClasificacion = (Vector) elementosArchivo.elementAt(1);
            }
            reingresos = new Vector();
            normales = new Vector();
            nuevos = new Vector();
            beneficiarios = new Vector();
            conPrepago = new Vector(); //Selene 09-05-07
            resultado = new Hashtable();

            nuevosClasif = new Vector();
            normalesClasif = new Vector();
            reingresosClasif = new Vector();

            ps.setInt(1, idGrupo);
            ps.setString(3, plan);

            long t2 = System.currentTimeMillis();
            t1 = t2;
            if (plan.equals("1") || plan.equals("3") || plan.equals("4")) {
                conta=0;
                for (int i = 0; i < elementoAportacion.size(); i++) {
                    imprimePRocentae(elementoAportacion.size(), i);
                    DatAportacionFA datAportacionFA = (DatAportacionFA) elementoAportacion.elementAt(i);
                    DatClasificacionParticipante datClasificacionParticipante = (DatClasificacionParticipante) elementoClasificacion.elementAt(i);
                    ps.setString(2, datAportacionFA.getClave());
                    rst = ps.executeQuery();
                    if (rst.next()) {
                        int estatusCuenta = rst.getInt(2);
                        if (estatusCuenta == 3) {
                            reingresos.addElement(datAportacionFA);
                            reingresosClasif.addElement(datClasificacionParticipante);
                        } else {
                            normales.addElement(datAportacionFA);
                            normalesClasif.addElement(datClasificacionParticipante);
                        }
                    } else {
                        nuevos.addElement(datAportacionFA);
                        nuevosClasif.addElement(datClasificacionParticipante);
                    }
                    //Selene 09-05-07
                    if (datAportacionFA.getPrepago() != 0.0) {
                        conPrepago.addElement(datAportacionFA);
                    }

                }
            } else if (plan.equals("2")) {
                for (int i = 0; i < elementosArchivo.size(); i++) {//Se toma el vector directamente de elementosArchivo debido a que no tiene clasificacion
                    sis.dat.DatAportacionPP datAportacionPP = (DatAportacionPP) elementosArchivo.elementAt(i);
                    ps.setString(2, datAportacionPP.getClave());
                    rst = ps.executeQuery();
                    if (rst.next()) {
                        int estatusCuenta = rst.getInt(2);
                        if (estatusCuenta == 3) {
                            reingresos.addElement(datAportacionPP);
                        } else {
                            normales.addElement(datAportacionPP);
                        }
                    } else {
                        nuevos.addElement(datAportacionPP);
                    }
                }
            }

            Vector reingresosTodo = new Vector();
            reingresosTodo.add(reingresos);

            Vector normalesTodo = new Vector();
            normalesTodo.add(normales);

            Vector nuevosTodo = new Vector();
            nuevosTodo.add(nuevos);
            nuevosTodo.add(nuevosClasif);
            nuevosTodo.add(normalesClasif);
            nuevosTodo.add(reingresosClasif);

            Vector conPrepagoTodo = new Vector();
            conPrepagoTodo.add(conPrepago);

            resultado.put("reingresos", reingresos);
            resultado.put("normales", normales);
            resultado.put("nuevos", nuevosTodo);
            resultado.put("conPrepago", conPrepago); //Selene 09-05-07*/

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }

    public HashMap verificarReingresosArrayList(int idGrupo, String plan, ArrayList elementosArchivo) throws SQLException, NamingException {
        long t1 = System.currentTimeMillis();
        getConexion();
        stmt = conn.createStatement();

        //En esta consulta eliminamos el segundo PS que solamente incluía el caso de que el participante estuviera liquidado y la comparación se hace durante la comparación
        ps = conn.prepareStatement("SELECT cuentas.idParticipante,cuentas.estatus FROM participantes,cuentas WHERE"
                + " participantes.idGrupo = ?"
                + " AND participantes.claveParticipante = ?"
                + " AND participantes.estadoDeRegistro = 1 "
                + " AND participantes.idParticipante = cuentas.idParticipante"
                + " AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312' OR cuentas.estatus='3') AND cuentas.plan = ?"
                + " AND cuentas.estadoDeRegistro = 1 order by cuentas.fechaIngreso desc");

        ArrayList elementoAportacion = null;
        ArrayList elementoClasificacion = null;

        ArrayList reingresos = null;
        ArrayList normales = null;
        ArrayList nuevos = null;
        ArrayList conPrepago = null;
        HashMap resultado = null;

        ArrayList nuevosClasif = null;
        ArrayList normalesClasif = null;
        ArrayList reingresosClasif = null;

        try {

            if (plan.equals("1") | plan.equals("3") | plan.equals("4")) {
                elementoAportacion = (ArrayList) elementosArchivo.get(0);  //Todos estos son cambios por el nuevo layout
                elementoClasificacion = (ArrayList) elementosArchivo.get(1);
            }
            reingresos = new ArrayList();
            normales = new ArrayList();
            nuevos = new ArrayList();
            conPrepago = new ArrayList(); //Selene 09-05-07
            resultado = new HashMap();

            nuevosClasif = new ArrayList();
            normalesClasif = new ArrayList();
            reingresosClasif = new ArrayList();

            ps.setInt(1, idGrupo);
            ps.setString(3, plan);

            // Get current size of heap in bytes
            long heapSize = Runtime.getRuntime().totalMemory();

            // Get maximum size of heap in bytes. The heap cannot grow beyond this size.
            // Any attempt will result in an OutOfMemoryException.
            long heapMaxSize = Runtime.getRuntime().maxMemory();

            // Get amount of free memory within the heap in bytes. This size will increase
            // after garbage collection and decrease as new objects are created.
            long heapFreeSize = Runtime.getRuntime().freeMemory();
         

            long tInicioProceso = System.currentTimeMillis();
            long t2 = System.currentTimeMillis();
           
            t1 = t2;
            if (plan.equals("1") || plan.equals("3") || plan.equals("4")) {
               
                for (int i = 0; i < elementoAportacion.size(); i++) {
                    DatAportacionFA datAportacionFA = (DatAportacionFA) elementoAportacion.get(i);
                    DatClasificacionParticipante datClasificacionParticipante = (DatClasificacionParticipante) elementoClasificacion.get(i);
                    ps.setString(2, datAportacionFA.getClave());
                    rst = ps.executeQuery();
                    t2 = System.currentTimeMillis();
                    if (i % 1000 == 0) {
                       
                    }
                    t1 = t2;
                    if (rst.next()) {
                        int estatusCuenta = rst.getInt(2);
                        if (estatusCuenta == 3) {
                            reingresos.add(datAportacionFA);
                            reingresosClasif.add(datClasificacionParticipante);
                        } else {
                            normales.add(datAportacionFA);
                            normalesClasif.add(datClasificacionParticipante);
                        }
                    } else {
                        nuevos.add(datAportacionFA);
                        nuevosClasif.add(datClasificacionParticipante);
                    }
                    //Selene 09-05-07
                    if (datAportacionFA.getPrepago() != 0.0) {
                        conPrepago.add(datAportacionFA);
                    }

                }
            } else if (plan.equals("2")) {
                for (int i = 0; i < elementosArchivo.size(); i++) {//Se toma el vector directamente de elementosArchivo debido a que no tiene clasificacion
                    sis.dat.DatAportacionPP datAportacionPP = (DatAportacionPP) elementosArchivo.get(i);
                    ps.setString(2, datAportacionPP.getClave());
                    rst = ps.executeQuery();
                    if (rst.next()) {
                        int estatusCuenta = rst.getInt(2);
                        if (estatusCuenta == 3) {
                            reingresos.add(datAportacionPP);
                        } else {
                            normales.add(datAportacionPP);
                        }
                    } else {
                        nuevos.add(datAportacionPP);
                    }
                }
            }
            t2 = System.currentTimeMillis();
         
            t1 = t2;

            heapSize = Runtime.getRuntime().totalMemory();
            heapMaxSize = Runtime.getRuntime().maxMemory();
            heapFreeSize = Runtime.getRuntime().freeMemory();
          

            ArrayList nuevosTodo = new ArrayList();
            nuevosTodo.add(nuevos);
            nuevosTodo.add(nuevosClasif);
            nuevosTodo.add(normalesClasif);
            nuevosTodo.add(reingresosClasif);

            t2 = System.currentTimeMillis();
          
            t1 = t2;

            heapSize = Runtime.getRuntime().totalMemory();
            heapMaxSize = Runtime.getRuntime().maxMemory();
            heapFreeSize = Runtime.getRuntime().freeMemory();
          

//resultado.put("nuevos",nuevos);//Originalmente estaban asi, pero cambiaron al modificar los layouts
            resultado.put("reingresos", reingresos);
            resultado.put("normales", normales);
            resultado.put("nuevos", nuevosTodo);
            resultado.put("conPrepago", conPrepago); //Selene 09-05-07*/

            t2 = System.currentTimeMillis();
         
            t1 = t2;

            heapSize = Runtime.getRuntime().totalMemory();
            heapMaxSize = Runtime.getRuntime().maxMemory();
            heapFreeSize = Runtime.getRuntime().freeMemory();
          

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }

    public void aportarInfonavit(int idGrupo, Vector elementosArchivo, java.util.Date fecha, String plan) throws SQLException, NamingException, RemoteException {

        PreparedStatement psInsertarParticipante = null;
        PreparedStatement ps2 = null;
        PreparedStatement psInsertCuentas = null;
        PreparedStatement ps4 = null;

        Random ran = new Random();

        try {
            getConexion();

            psInsertarParticipante = conn.prepareStatement("INSERT INTO participantes (idParticipante,idGrupo,claveParticipante,nombreParticipante,rfc,loginParticipante,passwordParticipante,fechaDeIngreso,idStatus,salarioBruto,salarioNeto,passwordOriginal,estadoDeRegistro,clabe,spei) VALUES('',?,?,?,?,?,?,?,?,?,?,?,1,'','')");
            ps2 = conn.prepareStatement("SELECT idParticipante FROM participantes WHERE idGrupo = ? AND rfc = ? AND estadoDeRegistro = 1 ORDER BY idParticipante DESC");
            psInsertCuentas = conn.prepareStatement("INSERT INTO cuentas (idCuenta,idParticipante,fechaIngreso,estatus,plan,estadoDeRegistro) VALUES ('',?,?,?,?,1)");
            ps4 = conn.prepareStatement("INSERT INTO informacionparticipantes (idparticipante,id_tipo,valor,estadoDeRegistro) VALUES (?,?,?,1)");

            psInsertarParticipante.setInt(1, idGrupo);
            psInsertarParticipante.setString(8, "1");
            ps2.setInt(1, idGrupo);
            psInsertCuentas.setInt(3, 1);
            psInsertCuentas.setString(4, plan);

            DatAportacionInfonavit datAportacionInfonavit = new DatAportacionInfonavit();
            for (int i = 0; i < elementosArchivo.size(); i++) {
                try {
                    datAportacionInfonavit = (DatAportacionInfonavit) elementosArchivo.get(i);

                    String nombreCompletoporApellido = datAportacionInfonavit.getApellidoPaterno() + "|" + datAportacionInfonavit.getApellidoMaterno() + "|" + datAportacionInfonavit.getNombre();
                    psInsertarParticipante.setString(2, datAportacionInfonavit.getNumeroDePrestamo());
                    psInsertarParticipante.setString(3, nombreCompletoporApellido);
                    psInsertarParticipante.setString(4, datAportacionInfonavit.getRfc());
                    psInsertarParticipante.setString(5, NegLogin.generaLoginParticipante("" + ran.nextInt(10000), datAportacionInfonavit.getNombre(), idGrupo));
                    String nuevoPassword = NegPassword.generaPasswordParticipante();
                    psInsertarParticipante.setString(6, nuevoPassword);
                    psInsertarParticipante.setString(7, "" + fecha.getTime());
                    psInsertarParticipante.setInt(9, 0);
                    psInsertarParticipante.setInt(10, 0);
                    psInsertarParticipante.setString(11, nuevoPassword);
                    psInsertarParticipante.execute();

                    int idParticipante = -1;
                    ps2.setString(2, datAportacionInfonavit.getRfc());
                    rst = ps2.executeQuery();
                    if (rst.next()) {
                        idParticipante = rst.getInt(1);
                    }
                    psInsertCuentas.setInt(1, idParticipante);
                    psInsertCuentas.setLong(2, fecha.getTime());
                    psInsertCuentas.execute();

                    ps4.setInt(1, idParticipante);
                    for (int j = 3; j <= 36; j++) {
                        switch (j) {
                            case 3: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getNumeroSeguridadSocial());
                                break;
                            }
                            case 4: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getEdad());
                                break;
                            }
                            case 5: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getRfc());
                                break;
                            }
                            case 6: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getIdentificacion());
                                break;
                            }
                            case 7: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getNumeroIdentificacion());
                                break;
                            }
                            case 8: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getFechaValidezIdentificacion());
                                break;
                            }
                            case 9: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getSexo());
                                break;
                            }
                            case 10: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getEstadoCivil());
                                break;
                            }
                            case 11: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getDireccion());
                                break;
                            }
                            case 12: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getNumeroExterior());
                                break;
                            }
                            case 13: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getNumeroInterior());
                                break;
                            }
                            case 14: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getColoniaOFraccionamiento());
                                break;
                            }
                            case 15: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getMunicipioODelegacion());
                                break;
                            }
                            case 16: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getClaveEstado());
                                break;
                            }
                            case 17: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getCodigoPostal());
                                break;
                            }
                            case 18: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getPrefijoTelefono1());
                                break;
                            }
                            case 19: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getNumeroTelefonico1());
                                break;
                            }
                            case 20: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getNumeroCelular());
                                break;
                            }
                            case 21: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getEmail());
                                break;
                            }
                            case 22: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getFechaOtorgamientoCreditoInfonavit());
                                break;
                            }
                            case 23: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getFechaOtorgamientoCreditoMonex());
                                break;
                            }
                            case 24: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getNumeroCreditoInfonavit());
                                break;
                            }
                            case 25: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getPlazoCreditoMeses());
                                break;
                            }
                            case 26: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getMontoTotalCredito());
                                break;
                            }
                            case 27: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getMontoDisponibleEfectivo());
                                break;
                            }
                            case 28: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getPagoMensual());
                                break;
                            }
                            case 29: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getNumeroTarjetaSiVale());
                                break;
                            }
                            case 30: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getTasaDeInteres());
                                break;
                            }
                            case 31: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getCat());
                                break;
                            }
                            case 32: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getSaldoSubcuentaVivienda97());
                                break;
                            }
                            case 33: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getFolioBuro());
                                break;
                            }
                            case 34: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getCodigoOcupacion());
                                break;
                            }
                            case 35: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getFechaDePago());
                                break;
                            }
                            case 36: {
                                ps4.setInt(2, j);
                                ps4.setString(3, datAportacionInfonavit.getFechaDeCorte());
                                break;
                            }
                            default:
                                break;
                        }
                        ps4.addBatch();
                    }
                    ps4.executeBatch();

                    rst.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, psInsertarParticipante, rst, stmt);
            returnConexion(conn, ps2, rst, stmt);
            returnConexion(conn, psInsertCuentas, rst, stmt);
            returnConexion(conn, ps4, rst, stmt);
        }
    }

    public void actualizarInfonavit(int idGrupo, Vector elementosArchivo, java.util.Date fecha) throws SQLException, NamingException, RemoteException {

        PreparedStatement ps1 = null;
        PreparedStatement ps2 = null;
        PreparedStatement ps3 = null;

        Random ran = new Random();

        try {
            getConexion();

            ps1 = conn.prepareStatement("UPDATE participantes SET nombreParticipante=?,rfc=?,loginParticipante=?,passwordParticipante=?,fechaDeIngreso=?,salarioBruto=?,salarioNeto=?,clabe=?,spei=? WHERE claveParticipante=?");
            ps2 = conn.prepareStatement("SELECT idParticipante FROM participantes WHERE idGrupo = ? AND rfc = ? AND estadoDeRegistro = 1 ORDER BY idParticipante DESC");
            ps3 = conn.prepareStatement("UPDATE informacionparticipantes SET valor=? WHERE id_tipo=? AND idparticipante=?");

            ps2.setInt(1, idGrupo);

            DatAportacionInfonavit datAportacionInfonavit = new DatAportacionInfonavit();
            for (int i = 0; i < elementosArchivo.size(); i++) {
                try {
                    datAportacionInfonavit = (DatAportacionInfonavit) elementosArchivo.get(i);

                    String nombreCompletoporApellido = datAportacionInfonavit.getApellidoPaterno() + "|" + datAportacionInfonavit.getApellidoMaterno() + "|" + datAportacionInfonavit.getNombre();
                    ps1.setString(1, nombreCompletoporApellido);
                    ps1.setString(2, datAportacionInfonavit.getRfc());
                    ps1.setString(3, NegLogin.generaLoginParticipante("" + ran.nextInt(10000), datAportacionInfonavit.getNombre(), idGrupo));
                    String nuevoPassword = NegPassword.generaPasswordParticipante();
                    ps1.setString(4, nuevoPassword);
                    ps1.setString(5, "" + fecha.getTime());
                    ps1.setInt(6, 0);
                    ps1.setInt(7, 0);
                    ps1.setString(8, "");
                    ps1.setString(9, "");
                    ps1.setString(10, datAportacionInfonavit.getNumeroDePrestamo());
                    ps1.executeUpdate();

                    int idParticipante = -1;
                    ps2.setString(2, datAportacionInfonavit.getRfc());
                    rst = ps2.executeQuery();
                    if (rst.next()) {
                        idParticipante = rst.getInt(1);
                    }

                    ps3.setInt(3, idParticipante);
                    for (int j = 3; j <= 36; j++) {
                        switch (j) {
                            case 3: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getNumeroSeguridadSocial());
                                break;
                            }
                            case 4: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getEdad());
                                break;
                            }
                            case 5: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getRfc());
                                break;
                            }
                            case 6: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getIdentificacion());
                                break;
                            }
                            case 7: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getNumeroIdentificacion());
                                break;
                            }
                            case 8: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getFechaValidezIdentificacion());
                                break;
                            }
                            case 9: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getSexo());
                                break;
                            }
                            case 10: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getEstadoCivil());
                                break;
                            }
                            case 11: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getDireccion());
                                break;
                            }
                            case 12: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getNumeroExterior());
                                break;
                            }
                            case 13: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getNumeroInterior());
                                break;
                            }
                            case 14: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getColoniaOFraccionamiento());
                                break;
                            }
                            case 15: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getMunicipioODelegacion());
                                break;
                            }
                            case 16: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getClaveEstado());
                                break;
                            }
                            case 17: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getCodigoPostal());
                                break;
                            }
                            case 18: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getPrefijoTelefono1());
                                break;
                            }
                            case 19: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getNumeroTelefonico1());
                                break;
                            }
                            case 20: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getNumeroCelular());
                                break;
                            }
                            case 21: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getEmail());
                                break;
                            }
                            case 22: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getFechaOtorgamientoCreditoInfonavit());
                                break;
                            }
                            case 23: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getFechaOtorgamientoCreditoMonex());
                                break;
                            }
                            case 24: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getNumeroCreditoInfonavit());
                                break;
                            }
                            case 25: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getPlazoCreditoMeses());
                                break;
                            }
                            case 26: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getMontoTotalCredito());
                                break;
                            }
                            case 27: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getMontoDisponibleEfectivo());
                                break;
                            }
                            case 28: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getPagoMensual());
                                break;
                            }
                            case 29: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getNumeroTarjetaSiVale());
                                break;
                            }
                            case 30: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getTasaDeInteres());
                                break;
                            }
                            case 31: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getCat());
                                break;
                            }
                            case 32: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getSaldoSubcuentaVivienda97());
                                break;
                            }
                            case 33: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getFolioBuro());
                                break;
                            }
                            case 34: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getCodigoOcupacion());
                                break;
                            }
                            case 35: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getFechaDePago());
                                break;
                            }
                            case 36: {
                                ps3.setInt(2, j);
                                ps3.setString(1, datAportacionInfonavit.getFechaDeCorte());
                                break;
                            }
                            default:
                                break;
                        }
                        ps3.addBatch();
                    }
                    ps3.executeBatch();

                    rst.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps1, rst, stmt);
            returnConexion(conn, ps2, rst, stmt);
            returnConexion(conn, ps3, rst, stmt);
            returnConexion(conn, ps3, rst, stmt);
        }
    }

    public String actualizarInfonavit(DatAportacionInfonavit datAportacionInfonavit, int idParticipante) throws SQLException, NamingException, RemoteException {
        getConexion();
        stmt = conn.createStatement();
        ps = conn.prepareStatement("UPDATE informacionparticipantes SET valor=? WHERE id_tipo=? AND idparticipante=?");
        String mensaje = "";
        try {
            ps.setInt(3, idParticipante);
            for (int j = 3; j <= 36; j++) {
                switch (j) {
                    case 3: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getNumeroSeguridadSocial());
                        break;
                    }
                    case 4: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getEdad());
                        break;
                    }
                    case 5: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getRfc());
                        break;
                    }
                    case 6: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getIdentificacion());
                        break;
                    }
                    case 7: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getNumeroIdentificacion());
                        break;
                    }
                    case 8: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getFechaValidezIdentificacion());
                        break;
                    }
                    case 9: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getSexo());
                        break;
                    }
                    case 10: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getEstadoCivil());
                        break;
                    }
                    case 11: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getDireccion());
                        break;
                    }
                    case 12: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getNumeroExterior());
                        break;
                    }
                    case 13: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getNumeroInterior());
                        break;
                    }
                    case 14: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getColoniaOFraccionamiento());
                        break;
                    }
                    case 15: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getMunicipioODelegacion());
                        break;
                    }
                    case 16: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getClaveEstado());
                        break;
                    }
                    case 17: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getCodigoPostal());
                        break;
                    }
                    case 18: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getPrefijoTelefono1());
                        break;
                    }
                    case 19: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getNumeroTelefonico1());
                        break;
                    }
                    case 20: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getNumeroCelular());
                        break;
                    }
                    case 21: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getEmail());
                        break;
                    }
                    case 22: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getFechaOtorgamientoCreditoInfonavit());
                        break;
                    }
                    case 23: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getFechaOtorgamientoCreditoMonex());
                        break;
                    }
                    case 24: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getNumeroCreditoInfonavit());
                        break;
                    }
                    case 25: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getPlazoCreditoMeses());
                        break;
                    }
                    case 26: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getMontoTotalCredito());
                        break;
                    }
                    case 27: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getMontoDisponibleEfectivo());
                        break;
                    }
                    case 28: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getPagoMensual());
                        break;
                    }
                    case 29: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getNumeroTarjetaSiVale());
                        break;
                    }
                    case 30: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getTasaDeInteres());
                        break;
                    }
                    case 31: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getCat());
                        break;
                    }
                    case 32: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getSaldoSubcuentaVivienda97());
                        break;
                    }
                    case 33: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getFolioBuro());
                        break;
                    }
                    case 34: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getCodigoOcupacion());
                        break;
                    }
                    case 35: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getFechaDePago());
                        break;
                    }
                    case 36: {
                        ps.setInt(2, j);
                        ps.setString(1, datAportacionInfonavit.getFechaDeCorte());
                        break;
                    }
                    default:
                        break;
                }
                ps.addBatch();
            }
            ps.executeBatch();
        } catch (SQLException e) {
            e.printStackTrace();
            String metodo = "String actualizarInfonavit(DatAportacionInfonavit datAportacionInfonavit, int idParticipante)";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return mensaje;
    }
    private long tiempo=System.currentTimeMillis();
    private int conta=0;
    private void imprimeSI(boolean valor){
        if(valor){
            System.out.println("OK"+(++conta)+" Se tardo:::"+(System.currentTimeMillis()-tiempo)/1000+" seg");
            tiempo=System.currentTimeMillis();
        }
    }
    private int porcentaje=-1;
    private void imprimePRocentae(int total,int valorActual){
        int porcentajeAux=(int)(((double)valorActual/total)*100);
        //System.out.println("porcentajeAux::"+porcentajeAux+" porcentaje::"+porcentaje+" valorActual::"+valorActual);
        if(porcentaje !=porcentajeAux){
            System.out.println("Porc: "+porcentajeAux+"%\t"+valorActual+"/"+total);
            porcentaje=porcentajeAux;
        }
    }

    public void aportarNormal(int idGrupo, Vector normales, Vector reingresos, Vector nuevosTodo, java.util.Date fecha, String plan, String actualizarNombres) throws SQLException, NamingException, RemoteException {
        System.out.println("Ok1 INICIO aportarNormal");
        PreparedStatement psInsertarParticipante = null;
        PreparedStatement ps2Clasif = null;
        PreparedStatement psUpdateClasif = null;
        PreparedStatement ps3 = null;
        PreparedStatement psInsertCuentas = null;
        PreparedStatement ps5 = null;
        PreparedStatement ps6 = null;
        PreparedStatement ps7 = null;
        PreparedStatement ps8 = null;
        PreparedStatement ps9 = null;
        PreparedStatement ps10 = null;
        PreparedStatement ps10a = null;
        PreparedStatement ps10b = null;
        PreparedStatement ps11 = null;
        PreparedStatement ps12 = null;
       PreparedStatement psCambiarEstatusAportacionNormal = null;
       
        
        Hashtable parametros = null;

        Vector nuevos = (Vector) nuevosTodo.elementAt(0);
        Vector nuevosClasif = (Vector) nuevosTodo.elementAt(1);
        Vector normalesClasif = (Vector) nuevosTodo.elementAt(2);
        Vector reingresosClasif = (Vector) nuevosTodo.elementAt(3);

        Random ran = new Random();

        try {
            getConexion();
            parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            double apartadoFonac = 0.0;
System.out.println("Ok2");
            ps = conn.prepareStatement("SELECT cuentas.idCuenta \nFROM participantes,cuentas WHERE "
                    + " participantes.idGrupo = ? "
                    + " AND participantes.claveParticipante = ? "
                    + " AND participantes.estadoDeRegistro = 1 "
                    + " AND participantes.idParticipante = cuentas.idParticipante "
                    + " AND cuentas.plan = ? "
                    + " AND cuentas.estatus = 1 AND cuentas.estadoDeRegistro = 1");
            psInsertarParticipante = conn.prepareStatement("INSERT INTO participantes (idParticipante,idGrupo,claveParticipante,nombreParticipante,rfc,loginParticipante,passwordParticipante,fechaDeIngreso,idStatus,salarioBruto,salarioNeto,passwordOriginal,estadoDeRegistro,clabe,spei) VALUES('',?,?,?,?,?,?,?,?,?,?,?,1,?,?)");///*Cesar 270607*/
            ps2Clasif = conn.prepareStatement("INSERT INTO clasificacionParticipante (idParticipante,idGrupo,tipo,subTipo,descripcion,estadoDeRegistro) VALUES(?,?,?,?,?,1)");
            psUpdateClasif = conn.prepareStatement("update clasificacionParticipante set subtipo = ?, descripcion = ? where idParticipante = ? and idGrupo = ? and tipo = ?");
            if (plan.equals("2")) {
                ps3 = conn.prepareStatement("SELECT idParticipante \nFROM participantes WHERE idGrupo = ? AND rfc = ? AND estadoDeRegistro = 1 ORDER BY idParticipante DESC");
            } else {
                ps3 = conn.prepareStatement("SELECT idParticipante \nFROM participantes WHERE idGrupo = ? AND claveParticipante = ? AND fechaDeIngreso = " + fecha.getTime() + " AND estadoDeRegistro = 1 ORDER BY idParticipante DESC");
            }
            psInsertCuentas = conn.prepareStatement("INSERT INTO cuentas (idCuenta,idParticipante,fechaIngreso,estatus,plan,estadoDeRegistro) VALUES ('',?,?,?,?,1)");
            ps5 = conn.prepareStatement("SELECT idCuenta \nFROM cuentas WHERE idParticipante = ? AND plan = ? AND estatus = '1' AND estadoDeRegistro = 1");
            ps6 = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");
            ps7 = conn.prepareStatement("INSERT INTO digitosVerificadores (idCuenta, idParticipante, digito, estadoDeRegistro) VALUES(?,?,?,1)");
            ps8 = conn.prepareStatement("SELECT participantes.idParticipante,participantes.rfc \nFROM participantes,cuentas WHERE cuentas.idCuenta = ? AND cuentas.plan = ? AND cuentas.estadoDeRegistro = 1 AND participantes.idParticipante = cuentas.idParticipante AND participantes.idGrupo = ? AND participantes.estadoDeRegistro = 1");
            ps9 = conn.prepareStatement("UPDATE participantes SET rfc = ? WHERE participantes.idParticipante = ? AND participantes.idGrupo = ? AND participantes.estadoDeRegistro = 1");

            /*Para Cajas de Ahorro Flexibles*/
            ps10 = conn.prepareStatement("UPDATE participantes SET nombreParticipante = ?, rfc= ?, clabe = ?, spei = ? WHERE idGrupo = ? AND idParticipante = ? AND estadoDeRegistro = 1");
            /*Para otros Planes*/
            ps10a = conn.prepareStatement("UPDATE participantes SET nombreParticipante = ?, rfc= ? WHERE idGrupo = ? AND idParticipante = ? AND estadoDeRegistro = 1");
            ps10b = conn.prepareStatement("UPDATE participantes SET nombreParticipante = ? WHERE idGrupo = ? AND idParticipante = ? AND estadoDeRegistro = 1");
            ps11 = conn.prepareStatement("UPDATE participantes SET passwordOriginal = ? WHERE idGrupo = ? AND idParticipante = ? AND estadoDeRegistro = 1");
            ps12 = conn.prepareStatement("INSERT INTO informacionparticipantes (idparticipante,id_tipo,valor,estadoDeRegistro) VALUES (?,?,?,1)");
          
            ps.setInt(1, idGrupo);
            ps.setString(3, plan);
            psInsertarParticipante.setInt(1, idGrupo);
            psInsertarParticipante.setString(8, "1");
            ps3.setInt(1, idGrupo);
            psInsertCuentas.setInt(3, 1);
            psInsertCuentas.setString(4, plan);
            ps5.setString(2, plan);

            //EY Mancera Nuevo
            Hashtable informacionPensionadas = new Hashtable();
            sis.ejb.EjbParametrosCuentasRemote ejbParamCuentas = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas();
            sis.ejb.EjbBeneficiariosRemote ejbBeneficiarios = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios();
            sis.ejb.EjbCuentasRemote ejbCuentas = new sis.ejb.AccesoEJB().inicializaEjbCuentas();
System.out.println("Ok3");
            if (((String) parametros.get("40")).equals("10")) {
                informacionPensionadas = ejbParamCuentas.getParticipantesConBeneficiarios(idGrupo, 5, 1);
            }

            if (plan.equals("1") || plan.equals("3") || plan.equals("4")) {
System.out.println("Ok4 normales::"+normales.size());
tiempo=System.currentTimeMillis();
                for (int i = 0; i < normales.size(); i++) {
                    conta=0;
                    System.out.println("Indice::"+i+"::");
                    imprimePRocentae(normales.size(), i);
                   imprimeSI(i==1);
                    DatAportacionFA datAportacionFA = (DatAportacionFA) normales.elementAt(i);
                    int idCuenta = -1;
                    String rfc = null;
imprimeSI(i==1);
                    ps.setString(2, datAportacionFA.getClave());
                    rst = ps.executeQuery();
                    if (rst.next()) {
                        idCuenta = rst.getInt(1);
                    }

                    int idParticipante2 = 0;
                    ps8.setInt(1, idCuenta);
                    ps8.setString(2, plan);
                    ps8.setInt(3, idGrupo);
                    rst = ps8.executeQuery();
imprimeSI(i==1);
                    if (rst.next()) {
                        idParticipante2 = rst.getInt(1);
                        rfc = rst.getString(2);
                    }
                    if (!(rfc.equals(datAportacionFA.getRfc()))) {
                        ps9.setString(1, datAportacionFA.getRfc());
                        ps9.setInt(2, idParticipante2);
                        ps9.setInt(3, idGrupo);
                        ps9.execute();
                    }
imprimeSI(i==1);
                    DatClasificacionParticipante datClasificacionParticipante = (DatClasificacionParticipante) normalesClasif.elementAt(i);

                    if (!datClasificacionParticipante.getRegion().equals("0") | !datClasificacionParticipante.getSucursal().equals("0")) {//Faltan las otras cuatro regiones
                        actualizaClasificacion(psUpdateClasif, idParticipante2, idGrupo, datClasificacionParticipante);
                    }
imprimeSI(i==1);
                    //EY Mancera Nuevo - Normales
                    if (((String) parametros.get("40")).equals("10")) {
                        double descuentoPensionadas = 0;
                        if (informacionPensionadas.get("" + idParticipante2) != null) {
                            //Obtener Pensionadas
                            Vector listaObjPC = ejbParamCuentas.traerParametrosDeCuenta(idParticipante2, plan, "Pensionada");
                            imprimeSI(i==1);
                            for (int j = 0; j < listaObjPC.size(); j++) {
                                int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(j)).getValor());
                                ObjBeneficiario objBeneficiario = ejbBeneficiarios.traerBeneficiario(idBeneficiario);

                                int idCuentaPensionada = ejbCuentas.obtieneIdCuenta(objBeneficiario.getDescripcion(), plan, idGrupo);

                                if (idCuentaPensionada > 0) {
                                    descuentoPensionadas += objBeneficiario.getPorcentaje();

                                    //APORTACION DE LA EMPRESA
                                    if (datAportacionFA.getEmpresa() != 0.0) {
                                        insertaMovimiento(ps6, fecha.getTime() - 2, idCuentaPensionada, 1001, (datAportacionFA.getEmpresa() * (objBeneficiario.getPorcentaje() / 100)), 0);
                                    }
                                    //APORTACION DEL EMPLEADO
                                    if (datAportacionFA.getEmpleado() != 0.0) {
                                        insertaMovimiento(ps6, fecha.getTime() - 4, idCuentaPensionada, 1002, (datAportacionFA.getEmpleado() * (objBeneficiario.getPorcentaje() / 100)), 0);
                                    }
                                }
                            }

                        }
                        imprimeSI(i==1);
                        //APORTACION DE LA EMPRESA
                        if (datAportacionFA.getEmpresa() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1001, (datAportacionFA.getEmpresa() * ((100 - descuentoPensionadas) / 100)), 0);
                        }
                        //APORTACION DEL EMPLEADO
                        if (datAportacionFA.getEmpleado() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1002, (datAportacionFA.getEmpleado() * ((100 - descuentoPensionadas) / 100)), 0);
                        }
                        //APORTACION VOLUNTARIA
                        if (datAportacionFA.getAdicional() != 0.0) {
                            if (((String) parametros.get("59")).equals("4")) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, (datAportacionFA.getAdicional() * (double) 5 / 6), 0);
                                apartadoFonac += (datAportacionFA.getAdicional() * (double) 1 / 6);
                            } else {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, datAportacionFA.getAdicional(), 0);
                            }
                        }

                        //APORTACION EXTRAORDINARIA
                        if (datAportacionFA.getExtraordinaria() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1026, datAportacionFA.getExtraordinaria(), 0);
                        }
                    } else {

                        //APORTACION DE LA EMPRESA
                        if (datAportacionFA.getEmpresa() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1001, datAportacionFA.getEmpresa(), 0);
                        }
                        //APORTACION DEL EMPLEADO
                        if (datAportacionFA.getEmpleado() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1002, datAportacionFA.getEmpleado(), 0);
                        }
                        //APORTACION VOLUNTARIA
                        if (datAportacionFA.getAdicional() != 0.0) {
                            if (((String) parametros.get("59")).equals("4")) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, (datAportacionFA.getAdicional() * (double) 5 / 6), 0);
                                apartadoFonac += (datAportacionFA.getAdicional() * (double) 1 / 6);
                            } else {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, datAportacionFA.getAdicional(), 0);
                            }
                        }

                        //APORTACION EXTRAORDINARIA
                        if (datAportacionFA.getExtraordinaria() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1026, datAportacionFA.getExtraordinaria(), 0);
                        }

                    }
imprimeSI(i==1);
                    if (actualizarNombres != null) {
                        if (((String) parametros.get("59")).equals("3") | ((String) parametros.get("59")).equals("6")) {
                            actualizarNombresParticipantes(ps10, idGrupo, idParticipante2, datAportacionFA.getNombre(), datAportacionFA.getRfc(), datAportacionFA.getNumeroDeCuenta(), datAportacionFA.getClaveSpei());
                        } else {
                            actualizarNombresParticipantes2(ps10a, idGrupo, idParticipante2, datAportacionFA.getNombre(), datAportacionFA.getRfc());
                        }
                    }
imprimeSI(i==1);
                    if (((String) parametros.get("185")).equals("Si")) {
                        actualizarPasswordOriginal(ps11, idGrupo, idParticipante2, datClasificacionParticipante.getRegion() + "." + datClasificacionParticipante.getSucursal() + "." + datClasificacionParticipante.getTipoNomina() + "." + datClasificacionParticipante.getTipoContrato() + "." + datClasificacionParticipante.getTipoParticipante() + "." + datClasificacionParticipante.getTipoPuesto() + ".");
                    }
                }
System.out.println("Ok5 nuevos>"+nuevos.size());
                for (int i = 0; i < nuevos.size(); i++) {
                    try {
                        DatAportacionFA datAportacionFA = (DatAportacionFA) nuevos.elementAt(i);
                        DatClasificacionParticipante datClasificacionParticipante = (DatClasificacionParticipante) nuevosClasif.elementAt(i);

                        int idParticipante = -1;
                        int idCuenta = -1;

                        psInsertarParticipante.setString(2, datAportacionFA.getClave());
                        psInsertarParticipante.setString(3, datAportacionFA.getNombre());
                        psInsertarParticipante.setString(4, datAportacionFA.getRFC());

                        String nuevoPassword = NegPassword.generaPasswordParticipante();

                        if (((String) parametros.get("212")).equals("Si")) {
                            psInsertarParticipante.setString(5, datAportacionFA.getRFC());
                            psInsertarParticipante.setString(6, sis.neg.HerramientasStrings.eliminaCaracteresFecha(datAportacionFA.getCurp()));
                        } else {
                            psInsertarParticipante.setString(5, NegLogin.generaLoginParticipante("" + ran.nextInt(10000), datAportacionFA.getNombre(), idGrupo));
                            psInsertarParticipante.setString(6, nuevoPassword);
                        }

                        psInsertarParticipante.setString(7, "" + fecha.getTime());
                        psInsertarParticipante.setString(9, "" + datAportacionFA.getSalarioBruto());
                        psInsertarParticipante.setString(10, "" + datAportacionFA.getSalarioNeto());

                        /*Aqui se guardara la Clasificacion*/
                        if (((String) parametros.get("185")).equals("Si")) {
                            psInsertarParticipante.setString(11, datClasificacionParticipante.getRegion() + "." + datClasificacionParticipante.getSucursal() + "." + datClasificacionParticipante.getTipoNomina() + "." + datClasificacionParticipante.getTipoContrato() + "." + datClasificacionParticipante.getTipoParticipante() + "." + datClasificacionParticipante.getTipoPuesto() + ".");
                        } else {
                            psInsertarParticipante.setString(11, nuevoPassword);
                        }

                        psInsertarParticipante.setString(12, datAportacionFA.getNumeroDeCuenta());
                        psInsertarParticipante.setString(13, datAportacionFA.getClaveSpei());
                        psInsertarParticipante.execute();

                        ps3.setString(2, datAportacionFA.getClave());

                        rst = ps3.executeQuery();
                        if (rst.next()) {
                            idParticipante = rst.getInt(1);
                        }
                        rst.close();

                        insertaClasificacion(ps2Clasif, idParticipante, idGrupo, datClasificacionParticipante);

                        psInsertCuentas.setInt(1, idParticipante);
                        psInsertCuentas.setLong(2, fecha.getTime());
                        psInsertCuentas.execute();

                        ps5.setInt(1, idParticipante);

                        rst = ps5.executeQuery();
                        if (rst.next()) {
                            idCuenta = rst.getInt(1);
                        }
                        rst.close();

                        if (((String) parametros.get("212")).equals("Si")) {
                            ps12.setInt(1, idParticipante);
                            ps12.setInt(2, 46);//Fecha de Nacimiento
                            ps12.setString(3, datAportacionFA.getCurp());
                            ps12.executeUpdate();
                        }

                        if ((plan.equals("3") & ((String) parametros.get("59")).equals("3")) | plan.equals("4")) {
                            //Se genera el digito verificador
                            DigitoVerificador digitoverificador = new DigitoVerificador();
                            ps7.setInt(1, idCuenta);
                            ps7.setInt(2, idParticipante);
                            String generador = "";
                            if (((String) parametros.get("75")).equals("idParticipante")) {
                                generador = String.valueOf(idParticipante);
                            }
                            if (((String) parametros.get("75")).equals("claveParticipante")) {
                                generador = String.valueOf(datAportacionFA.getClave());
                            }
                            String digito = digitoverificador.obtenReferenciaConDigito(generador);
                            ps7.setString(3, digito);
                            ps7.executeUpdate();
                        }

                        //EY Mancera Nuevo - Nuevos
                        if (((String) parametros.get("40")).equals("10")) {
                            double descuentoPensionadas = 0;
                            if (informacionPensionadas.get("" + idParticipante) != null) {
                                //Obtener Pensionadas
                                Vector listaObjPC = ejbParamCuentas.traerParametrosDeCuenta(idParticipante, plan, "Pensionada");
                                for (int j = 0; j < listaObjPC.size(); j++) {
                                    int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(j)).getValor());
                                    ObjBeneficiario objBeneficiario = ejbBeneficiarios.traerBeneficiario(idBeneficiario);

                                    int idCuentaPensionada = ejbCuentas.obtieneIdCuenta(objBeneficiario.getDescripcion(), plan, idGrupo);

                                    if (idCuentaPensionada > 0) {
                                        descuentoPensionadas += objBeneficiario.getPorcentaje();
                                        //APORTACION DE LA EMPRESA
                                        if (datAportacionFA.getEmpresa() != 0.0) {
                                            insertaMovimiento(ps6, fecha.getTime() - 2, idCuentaPensionada, 1001, (datAportacionFA.getEmpresa() * (objBeneficiario.getPorcentaje() / 100)), 0);
                                        }
                                        //APORTACION DEL EMPLEADO
                                        if (datAportacionFA.getEmpleado() != 0.0) {
                                            insertaMovimiento(ps6, fecha.getTime() - 4, idCuentaPensionada, 1002, (datAportacionFA.getEmpleado() * (objBeneficiario.getPorcentaje() / 100)), 0);
                                        }
                                    }
                                }

                            }

                            //APORTACION DE LA EMPRESA
                            if (datAportacionFA.getEmpresa() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1001, (datAportacionFA.getEmpresa() * ((100 - descuentoPensionadas) / 100)), 0);
                            }
                            //APORTACION DEL EMPLEADO
                            if (datAportacionFA.getEmpleado() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1002, (datAportacionFA.getEmpleado() * ((100 - descuentoPensionadas) / 100)), 0);
                            }
                            //APORTACION VOLUNTARIA
                            if (datAportacionFA.getAdicional() != 0.0) {
                                if (((String) parametros.get("59")).equals("4")) {
                                    insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, (datAportacionFA.getAdicional() * (double) 5 / 6), 0);
                                    apartadoFonac += (datAportacionFA.getAdicional() * (double) 1 / 6);
                                } else {
                                    insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, datAportacionFA.getAdicional(), 0);
                                }
                            }

                            //APORTACION EXTRAORDINARIA
                            if (datAportacionFA.getExtraordinaria() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1026, datAportacionFA.getExtraordinaria(), 0);
                            }

                        } else {

                            //APORTACION DE LA EMPRESA
                            if (datAportacionFA.getEmpresa() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1001, datAportacionFA.getEmpresa(), 0);
                            }
                            //APORTACION DEL EMPLEADO
                            if (datAportacionFA.getEmpleado() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1002, datAportacionFA.getEmpleado(), 0);
                            }
                            //APORTACION VOLUNTARIA
                            if (datAportacionFA.getAdicional() != 0.0) {
                                if (((String) parametros.get("59")).equals("4")) {
                                    insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, (datAportacionFA.getAdicional() * (double) 5 / 6), 0);
                                    apartadoFonac += (datAportacionFA.getAdicional() * (double) 1 / 6);
                                } else {
                                    insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, datAportacionFA.getAdicional(), 0);
                                }
                            }

                            //APORTACION EXTRAORDINARIA
                            if (datAportacionFA.getExtraordinaria() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1026, datAportacionFA.getExtraordinaria(), 0);
                            }

                        }

                        if (((String) parametros.get("59")).equals("4")) {
                            if (datAportacionFA.getInicial() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1026, datAportacionFA.getInicial(), 0);
                            }
                        }
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                }
System.out.println("Ok6 reingresos::"+reingresos.size());
                for (int i = 0; i < reingresos.size(); i++) {
                    DatAportacionFA datAportacionFA = (DatAportacionFA) reingresos.elementAt(i);
                    int idParticipante = -1, idCuenta = -1;

                    DatClasificacionParticipante datClasificacionParticipante = (DatClasificacionParticipante) reingresosClasif.elementAt(i);

                    String nuevoPassword = NegPassword.generaPasswordParticipante();

                    psInsertarParticipante.setString(2, datAportacionFA.getClave());
                    psInsertarParticipante.setString(3, datAportacionFA.getNombre());
                    psInsertarParticipante.setString(4, datAportacionFA.getRFC());

                    if (((String) parametros.get("212")).equals("Si")) {
                        psInsertarParticipante.setString(5, datAportacionFA.getRFC());
                        psInsertarParticipante.setString(6, sis.neg.HerramientasStrings.eliminaCaracteresFecha(datAportacionFA.getCurp()));
                    } else {
                        psInsertarParticipante.setString(5, NegLogin.generaLoginParticipante("" + ran.nextInt(10000), datAportacionFA.getNombre(), idGrupo));
                        psInsertarParticipante.setString(6, nuevoPassword);
                    }

                    psInsertarParticipante.setString(7, "" + fecha.getTime());
                    psInsertarParticipante.setString(9, "" + datAportacionFA.getSalarioBruto());
                    psInsertarParticipante.setString(10, "" + datAportacionFA.getSalarioNeto());

                    if (((String) parametros.get("185")).equals("Si")) {
                        psInsertarParticipante.setString(11, datClasificacionParticipante.getRegion() + "." + datClasificacionParticipante.getSucursal() + "." + datClasificacionParticipante.getTipoNomina() + "." + datClasificacionParticipante.getTipoContrato() + "." + datClasificacionParticipante.getTipoParticipante() + "." + datClasificacionParticipante.getTipoPuesto() + ".");
                    } else {
                        psInsertarParticipante.setString(11, nuevoPassword);
                    }

                    psInsertarParticipante.setString(12, datAportacionFA.getNumeroDeCuenta());
                    psInsertarParticipante.setString(13, datAportacionFA.getClaveSpei());
                    psInsertarParticipante.execute();

                    ps3.setString(2, datAportacionFA.getClave());
                    rst = ps3.executeQuery();
                    if (rst.next()) {
                        idParticipante = rst.getInt(1);
                    }

                    psInsertCuentas.setInt(1, idParticipante);
                    psInsertCuentas.setLong(2, fecha.getTime());
                    psInsertCuentas.execute();
                    ps5.setInt(1, idParticipante);

                    rst = ps5.executeQuery();
                    if (rst.next()) {
                        idCuenta = rst.getInt(1);
                    }

                    if (((String) parametros.get("212")).equals("Si")) {
                        ps12.setInt(1, idParticipante);
                        ps12.setInt(2, 46);//Fecha de Nacimiento
                        ps12.setString(3, datAportacionFA.getCurp());
                        ps12.executeUpdate();
                    }

                    insertaClasificacion(ps2Clasif, idParticipante, idGrupo, datClasificacionParticipante);

                    //EY Mancera Nuevo - Reingresos
                    if (((String) parametros.get("40")).equals("10")) {
                        double descuentoPensionadas = 0;
                        if (informacionPensionadas.get("" + idParticipante) != null) {
                            //Obtener Pensionadas
                            Vector listaObjPC = ejbParamCuentas.traerParametrosDeCuenta(idParticipante, plan, "Pensionada");
                            for (int j = 0; j < listaObjPC.size(); j++) {
                                int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(j)).getValor());
                                ObjBeneficiario objBeneficiario = ejbBeneficiarios.traerBeneficiario(idBeneficiario);

                                int idCuentaPensionada = ejbCuentas.obtieneIdCuenta(objBeneficiario.getDescripcion(), plan, idGrupo);

                                if (idCuentaPensionada > 0) {
                                    descuentoPensionadas += objBeneficiario.getPorcentaje();
                                    //APORTACION DE LA EMPRESA
                                    if (datAportacionFA.getEmpresa() != 0.0) {
                                        insertaMovimiento(ps6, fecha.getTime() - 2, idCuentaPensionada, 1001, (datAportacionFA.getEmpresa() * (objBeneficiario.getPorcentaje() / 100)), 0);
                                    }
                                    //APORTACION DEL EMPLEADO
                                    if (datAportacionFA.getEmpleado() != 0.0) {
                                        insertaMovimiento(ps6, fecha.getTime() - 4, idCuentaPensionada, 1002, (datAportacionFA.getEmpleado() * (objBeneficiario.getPorcentaje() / 100)), 0);
                                    }
                                }
                            }

                        }

                        //APORTACION DE LA EMPRESA
                        if (datAportacionFA.getEmpresa() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1001, (datAportacionFA.getEmpresa() * ((100 - descuentoPensionadas) / 100)), 0);
                        }
                        //APORTACION DEL EMPLEADO
                        if (datAportacionFA.getEmpleado() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1002, (datAportacionFA.getEmpleado() * ((100 - descuentoPensionadas) / 100)), 0);
                        }
                        //APORTACION VOLUNTARIA
                        if (datAportacionFA.getAdicional() != 0.0) {
                            if (((String) parametros.get("59")).equals("4")) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, (datAportacionFA.getAdicional() * (double) 5 / 6), 0);
                                apartadoFonac += (datAportacionFA.getAdicional() * (double) 1 / 6);
                            } else {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, datAportacionFA.getAdicional(), 0);
                            }
                        }

                        //APORTACION EXTRAORDINARIA
                        if (datAportacionFA.getExtraordinaria() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1026, datAportacionFA.getExtraordinaria(), 0);
                        }

                    } else {

                        //APORTACION DE LA EMPRESA
                        if (datAportacionFA.getEmpresa() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1001, datAportacionFA.getEmpresa(), 0);
                        }
                        //APORTACION DEL EMPLEADO
                        if (datAportacionFA.getEmpleado() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1002, datAportacionFA.getEmpleado(), 0);
                        }
                        //APORTACION VOLUNTARIA
                        if (datAportacionFA.getAdicional() != 0.0) {
                            if (((String) parametros.get("59")).equals("4")) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, (datAportacionFA.getAdicional() * (double) 5 / 6), 0);
                                apartadoFonac += (datAportacionFA.getAdicional() * (double) 1 / 6);
                            } else {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, datAportacionFA.getAdicional(), 0);
                            }
                        }

                        //APORTACION EXTRAORDINARIA
                        if (datAportacionFA.getExtraordinaria() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1026, datAportacionFA.getExtraordinaria(), 0);
                        }

                    }

                }

                if (((String) parametros.get("59")).equals("4")) {
                    int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().buscaIdCuentaPorClave("999999999", idGrupo, "1");
                    new sis.ejb.AccesoEJB().inicializaEjbMovimientos().insertaMovimiento(fecha.getTime(), idCuenta, 1020, apartadoFonac, 0);
                }

            } else if (plan.equals("2")) {

                //Verifica los saldos anteriores relacionados a las cuentas de los participantes
                //para verificar un limite de no aportar mas de N salarios minimos en la
                //aportacion empleado complementaria
                String movimientosAConsultar = "";
                Hashtable informacionSaldoMovimientos = null;
                double montoAportacionEmpleadoComplementaria = 0;
                double maximoAportacionComplementaria = (Double.parseDouble((String) parametros.get("126"))) * (Double.parseDouble((String) parametros.get("127"))) * (Double.parseDouble((String) parametros.get("128")));

                if (normales.size() > 0) {
                    movimientosAConsultar = String.valueOf(NegConstantes.movimientosPP.APORTACION_EMPLEADO_COMPLEMENTARIA);
                    informacionSaldoMovimientos = new MbdMovimientos().obtenerSumaSaldoDeParticipantesMovsEspecificos(idGrupo, movimientosAConsultar);
                }

                for (int i = 0; i < normales.size(); i++) {
                    DatAportacionPP datAportacionPP = (DatAportacionPP) normales.elementAt(i);
                    int idCuenta = -1;
                    int idParticipante = -1;

                    ps3.setString(2, datAportacionPP.getRFC());
                    rst = ps3.executeQuery();
                    if (rst.next()) {
                        idParticipante = rst.getInt(1);
                    }

                    //Se busca el IdCuenta del participante
                    ps.setString(2, datAportacionPP.getClave());
                    rst = ps.executeQuery();
                    if (rst.next()) {
                        idCuenta = rst.getInt(1);
                    }

                    //APORTACION DE LA EMPRESA BASICA
                    if (datAportacionPP.getEmpresaBasica() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPRESA_BASICA, datAportacionPP.getEmpresaBasica(), 0);
                    }
                    //APORTACION DE LA EMPRESA ADICIONAL
                    if (datAportacionPP.getEmpresaAdicional() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPRESA_ADICIONAL, datAportacionPP.getEmpresaAdicional(), 0);
                    }
                    //APORTACION DEL EMPLEADO BASICA
                    if (datAportacionPP.getEmpleadoBasica() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_BASICA, datAportacionPP.getEmpleadoBasica(), 0);
                    }
                    //APORTACION DEL EMPLEADO ADICIONAL
                    if (datAportacionPP.getEmpleadoAdicional() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_ADICIONAL, datAportacionPP.getEmpleadoAdicional(), 0);
                    }
                    //APORTACION DEL EMPLEADO COMPLEMENTARIA
                    if (datAportacionPP.getEmpleadoComplementaria() != 0.0) {
                        if (null != informacionSaldoMovimientos.get("" + idCuenta)) {
                            montoAportacionEmpleadoComplementaria = ((Double.valueOf((String) informacionSaldoMovimientos.get("" + idCuenta)))).doubleValue();
                        }
                        if ((montoAportacionEmpleadoComplementaria + datAportacionPP.getEmpleadoComplementaria()) < maximoAportacionComplementaria) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_COMPLEMENTARIA, datAportacionPP.getEmpleadoComplementaria(), 0);
                        } else {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_COMPLEMENTARIA, (maximoAportacionComplementaria - montoAportacionEmpleadoComplementaria), 0);
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_COMPLEMENTARIA_EXCEDIDA, datAportacionPP.getEmpleadoComplementaria() - (maximoAportacionComplementaria - montoAportacionEmpleadoComplementaria), 0);
                        }
                    }

                    if (actualizarNombres != null) {
                        actualizarNombresParticipantesPensiones(ps10b, idGrupo, idParticipante, datAportacionPP.getNombre());
                    }

                }

                for (int i = 0; i < nuevos.size(); i++) {
                    DatAportacionPP datAportacionPP = (DatAportacionPP) nuevos.elementAt(i);

                    int idCuenta = -1;
                    String nuevoPassword = NegPassword.generaPasswordParticipante();

                    psInsertarParticipante.setString(2, datAportacionPP.getClave());
                    psInsertarParticipante.setString(3, datAportacionPP.getNombre());
                    psInsertarParticipante.setString(4, datAportacionPP.getRFC());
                    psInsertarParticipante.setString(5, NegLogin.generaLoginParticipante("" + ran.nextInt(10000), datAportacionPP.getNombre(), idGrupo));
                    psInsertarParticipante.setString(6, nuevoPassword);
                    psInsertarParticipante.setLong(7, HerramientasFecha.convierteCadenaCortaALongReal(datAportacionPP.getFechaAlta()));
                    psInsertarParticipante.setString(9, "0");
                    psInsertarParticipante.setString(10, "0");
                    psInsertarParticipante.setString(11, nuevoPassword);
                    psInsertarParticipante.setString(12, "");
                    psInsertarParticipante.setString(13, "");
                    psInsertarParticipante.execute();

                    int idParticipante = -1;
                    ps3.setString(2, datAportacionPP.getRFC());

                    rst = ps3.executeQuery();
                    if (rst.next()) {
                        idParticipante = rst.getInt(1);
                    }

                    psInsertCuentas.setInt(1, idParticipante);
                    psInsertCuentas.setLong(2, fecha.getTime());
                    psInsertCuentas.execute();

                    ps5.setInt(1, idParticipante);
                    rst = ps5.executeQuery();
                    if (rst.next()) {
                        idCuenta = rst.getInt(1);
                    }

                    //APORTACION DE LA EMPRESA BASICA
                    if (datAportacionPP.getEmpresaBasica() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPRESA_BASICA, datAportacionPP.getEmpresaBasica(), 0);
                    }
                    //APORTACION DE LA EMPRESA ADICIONAL
                    if (datAportacionPP.getEmpresaAdicional() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPRESA_ADICIONAL, datAportacionPP.getEmpresaAdicional(), 0);
                    }
                    //APORTACION DEL EMPLEADO BASICA
                    if (datAportacionPP.getEmpleadoBasica() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_BASICA, datAportacionPP.getEmpleadoBasica(), 0);
                    }
                    //APORTACION DEL EMPLEADO ADICIONAL
                    if (datAportacionPP.getEmpleadoAdicional() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_ADICIONAL, datAportacionPP.getEmpleadoAdicional(), 0);
                    }
                    //APORTACION DEL EMPLEADO COMPLEMENTARIA
                    if (datAportacionPP.getEmpleadoComplementaria() != 0.0) {
                        if (datAportacionPP.getEmpleadoComplementaria() < maximoAportacionComplementaria) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_COMPLEMENTARIA, datAportacionPP.getEmpleadoComplementaria(), 0);
                        } else {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_COMPLEMENTARIA, maximoAportacionComplementaria, 0);
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_COMPLEMENTARIA_EXCEDIDA, datAportacionPP.getEmpleadoComplementaria() - maximoAportacionComplementaria, 0);
                        }
                    }
                }

                for (int i = 0; i < reingresos.size(); i++) {
                    DatAportacionPP datAportacionPP = (DatAportacionPP) reingresos.elementAt(i);
                    int idParticipante = -1, idCuenta = -1;

                    String nuevoPassword = NegPassword.generaPasswordParticipante();

                    psInsertarParticipante.setString(2, datAportacionPP.getClave());
                    psInsertarParticipante.setString(3, datAportacionPP.getNombre());
                    psInsertarParticipante.setString(4, datAportacionPP.getRFC());
                    psInsertarParticipante.setString(5, NegLogin.generaLoginParticipante("" + ran.nextInt(10000), datAportacionPP.getNombre(), idGrupo));
                    psInsertarParticipante.setString(6, NegPassword.generaPasswordParticipante());
                    psInsertarParticipante.setLong(7, HerramientasFecha.convierteCadenaCortaALongReal(datAportacionPP.getFechaAlta()));
                    psInsertarParticipante.setString(9, "0");
                    psInsertarParticipante.setString(10, "0");
                    psInsertarParticipante.setString(11, nuevoPassword);
                    psInsertarParticipante.setString(12, "");
                    psInsertarParticipante.setString(13, "");
                    psInsertarParticipante.execute();

                    ps3.setString(2, datAportacionPP.getRFC());
                    rst = ps3.executeQuery();
                    if (rst.next()) {
                        idParticipante = rst.getInt(1);
                    }

                    psInsertCuentas.setInt(1, idParticipante);
                    psInsertCuentas.setLong(2, fecha.getTime());
                    psInsertCuentas.execute();

                    ps5.setInt(1, idParticipante);

                    rst = ps5.executeQuery();
                    if (rst.next()) {
                        idCuenta = rst.getInt(1);
                    }

                    //APORTACION DE LA EMPRESA BASICA
                    if (datAportacionPP.getEmpresaBasica() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPRESA_BASICA, datAportacionPP.getEmpresaBasica(), 0);
                    }
                    //APORTACION DE LA EMPRESA ADICIONAL
                    if (datAportacionPP.getEmpresaAdicional() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPRESA_ADICIONAL, datAportacionPP.getEmpresaAdicional(), 0);
                    }
                    //APORTACION DEL EMPLEADO BASICA
                    if (datAportacionPP.getEmpleadoBasica() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_BASICA, datAportacionPP.getEmpleadoBasica(), 0);
                    }
                    //APORTACION DEL EMPLEADO ADICIONAL
                    if (datAportacionPP.getEmpleadoAdicional() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_ADICIONAL, datAportacionPP.getEmpleadoAdicional(), 0);
                    }
                    //APORTACION DEL EMPLEADO COMPLEMENTARIA
                    if (datAportacionPP.getEmpleadoAdicional() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_COMPLEMENTARIA, datAportacionPP.getEmpleadoComplementaria(), 0);
                    }
                }
            }
             System.out.println("Ok7 finalizando");
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, psInsertarParticipante, rst, stmt);
            returnConexion(conn, ps2Clasif, rst, stmt);
            returnConexion(conn, ps3, rst, stmt);
            returnConexion(conn, psInsertCuentas, rst, stmt);
            returnConexion(conn, ps5, rst, stmt);
            returnConexion(conn, ps6, rst, stmt);
            returnConexion(conn, ps7, rst, stmt);
            returnConexion(conn, ps8, rst, stmt);
            returnConexion(conn, ps9, rst, stmt);
            returnConexion(conn, ps10, rst, stmt);
            returnConexion(conn, ps10a, rst, stmt);
            returnConexion(conn, ps10b, rst, stmt);
            returnConexion(conn, ps11, rst, stmt);
            returnConexion(conn, ps12, rst, stmt);
             returnConexion(conn, psCambiarEstatusAportacionNormal, rst, stmt);
        }
        System.out.println("Ok8 FINAL");
    }

    public void aportarNormalArrayList(int idGrupo, ArrayList normales, ArrayList reingresos, ArrayList nuevosTodo, java.util.Date fecha, String plan, String actualizarNombres) throws SQLException, NamingException, RemoteException {

        PreparedStatement psInsertarParticipante = null;
        PreparedStatement ps2Clasif = null;
        PreparedStatement psUpdateClasif = null;
        PreparedStatement ps3 = null;
        PreparedStatement psInsertCuentas = null;
        PreparedStatement ps5 = null;
        PreparedStatement ps6 = null;
        PreparedStatement ps7 = null;
        PreparedStatement ps8 = null;
        PreparedStatement ps9 = null;
        PreparedStatement ps10 = null;
        PreparedStatement ps10a = null;
        PreparedStatement ps10b = null;
        PreparedStatement ps11 = null;
        PreparedStatement ps12 = null;

        Hashtable parametros = null;

        ArrayList nuevos = (ArrayList) nuevosTodo.get(0);
        ArrayList nuevosClasif = (ArrayList) nuevosTodo.get(1);
        ArrayList normalesClasif = (ArrayList) nuevosTodo.get(2);
        ArrayList reingresosClasif = (ArrayList) nuevosTodo.get(3);

        Random ran = new Random();

        try {
            getConexion();
            parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            double apartadoFonac = 0.0;

            ps = conn.prepareStatement("SELECT cuentas.idCuenta FROM participantes,cuentas WHERE "
                    + " participantes.idGrupo = ? "
                    + " AND participantes.claveParticipante = ? "
                    + " AND participantes.estadoDeRegistro = 1 "
                    + " AND participantes.idParticipante = cuentas.idParticipante "
                    + " AND cuentas.plan = ? "
                    + " AND cuentas.estatus = 1 AND cuentas.estadoDeRegistro = 1");
            psInsertarParticipante = conn.prepareStatement("INSERT INTO participantes (idParticipante,idGrupo,claveParticipante,nombreParticipante,rfc,loginParticipante,passwordParticipante,fechaDeIngreso,salarioBruto,salarioNeto,passwordOriginal,idStatus,estadoDeRegistro,clabe,spei) VALUES('',?,?,?,?,?,?,?,?,?,?,1,1,?,?)");///*Cesar 270607*/
            ps2Clasif = conn.prepareStatement("INSERT INTO clasificacionParticipante (idParticipante,idGrupo,tipo,subTipo,descripcion,estadoDeRegistro) VALUES(?,?,?,?,?,1)");
            psUpdateClasif = conn.prepareStatement("update clasificacionParticipante set subtipo = ?, descripcion = ? where idParticipante = ? and idGrupo = ? and tipo = ?");
            if (plan.equals("2")) {
                ps3 = conn.prepareStatement("SELECT idParticipante FROM participantes WHERE idGrupo = ? AND rfc = ? AND estadoDeRegistro = 1 ORDER BY idParticipante DESC");
            } else {
                ps3 = conn.prepareStatement("SELECT idParticipante FROM participantes WHERE idGrupo = ? AND claveParticipante = ? AND fechaDeIngreso = " + fecha.getTime() + " AND estadoDeRegistro = 1 ORDER BY idParticipante DESC");
            }
            psInsertCuentas = conn.prepareStatement("INSERT INTO cuentas (idCuenta,idParticipante,fechaIngreso,estatus,plan,estadoDeRegistro) VALUES ('',?,?,?,?,1)");
            ps5 = conn.prepareStatement("SELECT idCuenta FROM cuentas WHERE idParticipante = ? AND plan = ? AND estatus = '1' AND estadoDeRegistro = 1");
            ps6 = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");
            ps7 = conn.prepareStatement("INSERT INTO digitosVerificadores (idCuenta, idParticipante, digito, estadoDeRegistro) VALUES(?,?,?,1)");
            ps8 = conn.prepareStatement("SELECT participantes.idParticipante,participantes.rfc FROM participantes,cuentas WHERE cuentas.idCuenta = ? AND cuentas.plan = ? AND cuentas.estadoDeRegistro = 1 AND participantes.idParticipante = cuentas.idParticipante AND participantes.idGrupo = ? AND participantes.estadoDeRegistro = 1");
            ps9 = conn.prepareStatement("UPDATE participantes SET rfc = ? WHERE participantes.idParticipante = ? AND participantes.idGrupo = ? AND participantes.estadoDeRegistro = 1");

            /*Para Cajas de Ahorro Flexibles*/
            ps10 = conn.prepareStatement("UPDATE participantes SET nombreParticipante = ?, rfc= ?, clabe = ?, spei = ? WHERE idGrupo = ? AND idParticipante = ? AND estadoDeRegistro = 1");
            /*Para otros Planes*/
            ps10a = conn.prepareStatement("UPDATE participantes SET nombreParticipante = ?, rfc= ? WHERE idGrupo = ? AND idParticipante = ? AND estadoDeRegistro = 1");
            ps10b = conn.prepareStatement("UPDATE participantes SET nombreParticipante = ? WHERE idGrupo = ? AND idParticipante = ? AND estadoDeRegistro = 1");
            ps11 = conn.prepareStatement("UPDATE participantes SET passwordOriginal = ? WHERE idGrupo = ? AND idParticipante = ? AND estadoDeRegistro = 1");
            ps12 = conn.prepareStatement("INSERT INTO informacionparticipantes (idparticipante,id_tipo,valor,estadoDeRegistro) VALUES (?,?,?,1)");

            ps.setInt(1, idGrupo);
            ps.setString(3, plan);
            psInsertarParticipante.setInt(1, idGrupo);
            ps3.setInt(1, idGrupo);
            psInsertCuentas.setInt(3, 1);
            psInsertCuentas.setString(4, plan);
            ps5.setString(2, plan);

            //EY Mancera Nuevo
            Hashtable informacionPensionadas = new Hashtable();
            sis.ejb.EjbParametrosCuentasRemote ejbParamCuentas = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas();
            sis.ejb.EjbBeneficiariosRemote ejbBeneficiarios = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios();
            sis.ejb.EjbCuentasRemote ejbCuentas = new sis.ejb.AccesoEJB().inicializaEjbCuentas();

            if (((String) parametros.get("40")).equals("10")) {
                informacionPensionadas = ejbParamCuentas.getParticipantesConBeneficiarios(idGrupo, 5, 1);
            }

            if (plan.equals("1") || plan.equals("3") || plan.equals("4")) {

                for (int i = 0; i < normales.size(); i++) {
                    DatAportacionFA datAportacionFA = (DatAportacionFA) normales.get(i);
                    int idCuenta = -1;
                    String rfc = null;

                    ps.setString(2, datAportacionFA.getClave());
                    rst = ps.executeQuery();
                    if (rst.next()) {
                        idCuenta = rst.getInt(1);
                    }

                    int idParticipante2 = 0;
                    ps8.setInt(1, idCuenta);
                    ps8.setString(2, plan);
                    ps8.setInt(3, idGrupo);
                    rst = ps8.executeQuery();

                    if (rst.next()) {
                        idParticipante2 = rst.getInt(1);
                        rfc = rst.getString(2);
                    }
                    if (!(rfc.equals(datAportacionFA.getRfc()))) {
                        ps9.setString(1, datAportacionFA.getRfc());
                        ps9.setInt(2, idParticipante2);
                        ps9.setInt(3, idGrupo);
                        ps9.execute();
                    }

                    DatClasificacionParticipante datClasificacionParticipante = (DatClasificacionParticipante) normalesClasif.get(i);

                    if (!datClasificacionParticipante.getRegion().equals("0") | !datClasificacionParticipante.getSucursal().equals("0")) {//Faltan las otras cuatro regiones
                        actualizaClasificacion(psUpdateClasif, idParticipante2, idGrupo, datClasificacionParticipante);
                    }

                    //EY Mancera Nuevo - Normales
                    if (((String) parametros.get("40")).equals("10")) {
                        double descuentoPensionadas = 0;
                        if (informacionPensionadas.get("" + idParticipante2) != null) {
                            //Obtener Pensionadas
                            ArrayList listaObjPC = ejbParamCuentas.traerParametrosDeCuentaArrayList(idParticipante2, plan, "Pensionada");
                            for (int j = 0; j < listaObjPC.size(); j++) {
                                int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(j)).getValor());
                                ObjBeneficiario objBeneficiario = ejbBeneficiarios.traerBeneficiario(idBeneficiario);

                                int idCuentaPensionada = ejbCuentas.obtieneIdCuenta(objBeneficiario.getDescripcion(), plan, idGrupo);

                                if (idCuentaPensionada > 0) {
                                    descuentoPensionadas += objBeneficiario.getPorcentaje();

                                    //APORTACION DE LA EMPRESA
                                    if (datAportacionFA.getEmpresa() != 0.0) {
                                        insertaMovimiento(ps6, fecha.getTime() - 2, idCuentaPensionada, 1001, (datAportacionFA.getEmpresa() * (objBeneficiario.getPorcentaje() / 100)), 0);
                                    }
                                    //APORTACION DEL EMPLEADO
                                    if (datAportacionFA.getEmpleado() != 0.0) {
                                        insertaMovimiento(ps6, fecha.getTime() - 4, idCuentaPensionada, 1002, (datAportacionFA.getEmpleado() * (objBeneficiario.getPorcentaje() / 100)), 0);
                                    }
                                }
                            }

                        }
                        //APORTACION DE LA EMPRESA
                        if (datAportacionFA.getEmpresa() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1001, (datAportacionFA.getEmpresa() * ((100 - descuentoPensionadas) / 100)), 0);
                        }
                        //APORTACION DEL EMPLEADO
                        if (datAportacionFA.getEmpleado() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1002, (datAportacionFA.getEmpleado() * ((100 - descuentoPensionadas) / 100)), 0);
                        }
                        //APORTACION VOLUNTARIA
                        if (datAportacionFA.getAdicional() != 0.0) {
                            if (((String) parametros.get("59")).equals("4")) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, (datAportacionFA.getAdicional() * (double) 5 / 6), 0);
                                apartadoFonac += (datAportacionFA.getAdicional() * (double) 1 / 6);
                            } else {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, datAportacionFA.getAdicional(), 0);
                            }
                        }

                        //APORTACION EXTRAORDINARIA
                        if (datAportacionFA.getExtraordinaria() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1026, datAportacionFA.getExtraordinaria(), 0);
                        }
                    } else {

                        //APORTACION DE LA EMPRESA
                        if (datAportacionFA.getEmpresa() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1001, datAportacionFA.getEmpresa(), 0);
                        }
                        //APORTACION DEL EMPLEADO
                        if (datAportacionFA.getEmpleado() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1002, datAportacionFA.getEmpleado(), 0);
                        }
                        //APORTACION VOLUNTARIA
                        if (datAportacionFA.getAdicional() != 0.0) {
                            if (((String) parametros.get("59")).equals("4")) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, (datAportacionFA.getAdicional() * (double) 5 / 6), 0);
                                apartadoFonac += (datAportacionFA.getAdicional() * (double) 1 / 6);
                            } else {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, datAportacionFA.getAdicional(), 0);
                            }
                        }

                        //APORTACION EXTRAORDINARIA
                        if (datAportacionFA.getExtraordinaria() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1026, datAportacionFA.getExtraordinaria(), 0);
                        }

                    }

                    if (actualizarNombres != null) {
                        if (((String) parametros.get("59")).equals("3") | ((String) parametros.get("59")).equals("6")) {
                            actualizarNombresParticipantes(ps10, idGrupo, idParticipante2, datAportacionFA.getNombre(), datAportacionFA.getRfc(), datAportacionFA.getNumeroDeCuenta(), datAportacionFA.getClaveSpei());
                        } else {
                            actualizarNombresParticipantes2(ps10a, idGrupo, idParticipante2, datAportacionFA.getNombre(), datAportacionFA.getRfc());
                        }
                    }

                    if (((String) parametros.get("185")).equals("Si")) {
                        actualizarPasswordOriginal(ps11, idGrupo, idParticipante2, datClasificacionParticipante.getRegion() + "." + datClasificacionParticipante.getSucursal() + "." + datClasificacionParticipante.getTipoNomina() + "." + datClasificacionParticipante.getTipoContrato() + "." + datClasificacionParticipante.getTipoParticipante() + "." + datClasificacionParticipante.getTipoPuesto() + ".");
                    }
                }

                for (int i = 0; i < nuevos.size(); i++) {
                    String consulta = "";
                    try {
                        DatAportacionFA datAportacionFA = (DatAportacionFA) nuevos.get(i);
                        DatClasificacionParticipante datClasificacionParticipante = (DatClasificacionParticipante) nuevosClasif.get(i);

                        int idParticipante = -1;
                        int idCuenta = -1;
                        consulta = "INSERT INTO participantes (idParticipante,idGrupo,claveParticipante,nombreParticipante,rfc,loginParticipante,passwordParticipante,fechaDeIngreso,salarioBruto,salarioNeto,passwordOriginal,estadoDeRegistro,clabe,spei) "
                                + "VALUES(''," + idGrupo + ",'" + datAportacionFA.getClave() + "','" + datAportacionFA.getNombre() + "','" + datAportacionFA.getRFC();
                        psInsertarParticipante.setString(2, datAportacionFA.getClave());
                        psInsertarParticipante.setString(3, datAportacionFA.getNombre());
                        psInsertarParticipante.setString(4, datAportacionFA.getRFC());

                        String nuevoPassword = NegPassword.generaPasswordParticipante();

                        if (((String) parametros.get("212")).equals("Si")) {
                            psInsertarParticipante.setString(5, datAportacionFA.getRFC());
                            psInsertarParticipante.setString(6, sis.neg.HerramientasStrings.eliminaCaracteresFecha(datAportacionFA.getCurp()));
                            consulta += "','" + datAportacionFA.getRFC() + "','" + sis.neg.HerramientasStrings.eliminaCaracteresFecha(datAportacionFA.getCurp()) + "',?,?,?,?,1,?,?)";
                        } else {
                            psInsertarParticipante.setString(5, NegLogin.generaLoginParticipante("" + ran.nextInt(10000), datAportacionFA.getNombre(), idGrupo));
                            psInsertarParticipante.setString(6, nuevoPassword);
                            consulta += "','" + NegLogin.generaLoginParticipante("" + ran.nextInt(10000), datAportacionFA.getNombre(), idGrupo) + "','" + nuevoPassword;
                        }

                        psInsertarParticipante.setLong(7, fecha.getTime());
                        psInsertarParticipante.setDouble(8, datAportacionFA.getSalarioBruto());
                        psInsertarParticipante.setDouble(9, datAportacionFA.getSalarioNeto());
                        consulta += "'," + fecha.getTime() + "," + datAportacionFA.getSalarioBruto() + "," + datAportacionFA.getSalarioNeto();

                        /*Aqui se guardara la Clasificacion*/
                        if (((String) parametros.get("185")).equals("Si")) {
                            psInsertarParticipante.setString(10, datClasificacionParticipante.getRegion() + "." + datClasificacionParticipante.getSucursal() + "." + datClasificacionParticipante.getTipoNomina() + "." + datClasificacionParticipante.getTipoContrato() + "." + datClasificacionParticipante.getTipoParticipante() + "." + datClasificacionParticipante.getTipoPuesto() + ".");
                            consulta += ",'" + datClasificacionParticipante.getRegion() + "." + datClasificacionParticipante.getSucursal() + "." + datClasificacionParticipante.getTipoNomina() + "." + datClasificacionParticipante.getTipoContrato() + "." + datClasificacionParticipante.getTipoParticipante() + "." + datClasificacionParticipante.getTipoPuesto() + ".'";
                        } else {
                            psInsertarParticipante.setString(10, nuevoPassword);
                            consulta += ",'" + nuevoPassword + "'";
                        }

                        psInsertarParticipante.setString(11, datAportacionFA.getNumeroDeCuenta());
                        psInsertarParticipante.setString(12, datAportacionFA.getClaveSpei());
                        consulta += ",1,1,'" + datAportacionFA.getNumeroDeCuenta() + "','" + datAportacionFA.getClaveSpei() + "')";
                        psInsertarParticipante.execute();

                        ps3.setString(2, datAportacionFA.getClave());

                        rst = ps3.executeQuery();
                        if (rst.next()) {
                            idParticipante = rst.getInt(1);
                        }
                        rst.close();

                        insertaClasificacion(ps2Clasif, idParticipante, idGrupo, datClasificacionParticipante);

                        psInsertCuentas.setInt(1, idParticipante);
                        psInsertCuentas.setLong(2, fecha.getTime());
                        psInsertCuentas.execute();

                        ps5.setInt(1, idParticipante);

                        rst = ps5.executeQuery();
                        if (rst.next()) {
                            idCuenta = rst.getInt(1);
                        }
                        rst.close();

                        if (((String) parametros.get("212")).equals("Si")) {
                            ps12.setInt(1, idParticipante);
                            ps12.setInt(2, 46);//Fecha de Nacimiento
                            ps12.setString(3, datAportacionFA.getCurp());
                            ps12.executeUpdate();
                        }

                        if ((plan.equals("3") & ((String) parametros.get("59")).equals("3")) | plan.equals("4")) {
                            //Se genera el digito verificador
                            DigitoVerificador digitoverificador = new DigitoVerificador();
                            ps7.setInt(1, idCuenta);
                            ps7.setInt(2, idParticipante);
                            String generador = "";
                            if (((String) parametros.get("75")).equals("idParticipante")) {
                                generador = String.valueOf(idParticipante);
                            }
                            if (((String) parametros.get("75")).equals("claveParticipante")) {
                                generador = String.valueOf(datAportacionFA.getClave());
                            }
                            String digito = digitoverificador.obtenReferenciaConDigito(generador);
                            ps7.setString(3, digito);
                            ps7.executeUpdate();
                        }

                        //EY Mancera Nuevo - Nuevos
                        if (((String) parametros.get("40")).equals("10")) {
                            double descuentoPensionadas = 0;
                            if (informacionPensionadas.get("" + idParticipante) != null) {
                                //Obtener Pensionadas
                                ArrayList listaObjPC = ejbParamCuentas.traerParametrosDeCuentaArrayList(idParticipante, plan, "Pensionada");
                                for (int j = 0; j < listaObjPC.size(); j++) {
                                    int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(j)).getValor());
                                    ObjBeneficiario objBeneficiario = ejbBeneficiarios.traerBeneficiario(idBeneficiario);

                                    int idCuentaPensionada = ejbCuentas.obtieneIdCuenta(objBeneficiario.getDescripcion(), plan, idGrupo);

                                    if (idCuentaPensionada > 0) {
                                        descuentoPensionadas += objBeneficiario.getPorcentaje();
                                        //APORTACION DE LA EMPRESA
                                        if (datAportacionFA.getEmpresa() != 0.0) {
                                            insertaMovimiento(ps6, fecha.getTime() - 2, idCuentaPensionada, 1001, (datAportacionFA.getEmpresa() * (objBeneficiario.getPorcentaje() / 100)), 0);
                                        }
                                        //APORTACION DEL EMPLEADO
                                        if (datAportacionFA.getEmpleado() != 0.0) {
                                            insertaMovimiento(ps6, fecha.getTime() - 4, idCuentaPensionada, 1002, (datAportacionFA.getEmpleado() * (objBeneficiario.getPorcentaje() / 100)), 0);
                                        }
                                    }
                                }

                            }

                            //APORTACION DE LA EMPRESA
                            if (datAportacionFA.getEmpresa() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1001, (datAportacionFA.getEmpresa() * ((100 - descuentoPensionadas) / 100)), 0);
                            }
                            //APORTACION DEL EMPLEADO
                            if (datAportacionFA.getEmpleado() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1002, (datAportacionFA.getEmpleado() * ((100 - descuentoPensionadas) / 100)), 0);
                            }
                            //APORTACION VOLUNTARIA
                            if (datAportacionFA.getAdicional() != 0.0) {
                                if (((String) parametros.get("59")).equals("4")) {
                                    insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, (datAportacionFA.getAdicional() * (double) 5 / 6), 0);
                                    apartadoFonac += (datAportacionFA.getAdicional() * (double) 1 / 6);
                                } else {
                                    insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, datAportacionFA.getAdicional(), 0);
                                }
                            }

                            //APORTACION EXTRAORDINARIA
                            if (datAportacionFA.getExtraordinaria() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1026, datAportacionFA.getExtraordinaria(), 0);
                            }

                        } else {

                            //APORTACION DE LA EMPRESA
                            if (datAportacionFA.getEmpresa() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1001, datAportacionFA.getEmpresa(), 0);
                            }
                            //APORTACION DEL EMPLEADO
                            if (datAportacionFA.getEmpleado() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1002, datAportacionFA.getEmpleado(), 0);
                            }
                            //APORTACION VOLUNTARIA
                            if (datAportacionFA.getAdicional() != 0.0) {
                                if (((String) parametros.get("59")).equals("4")) {
                                    insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, (datAportacionFA.getAdicional() * (double) 5 / 6), 0);
                                    apartadoFonac += (datAportacionFA.getAdicional() * (double) 1 / 6);
                                } else {
                                    insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, datAportacionFA.getAdicional(), 0);
                                }
                            }

                            //APORTACION EXTRAORDINARIA
                            if (datAportacionFA.getExtraordinaria() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1026, datAportacionFA.getExtraordinaria(), 0);
                            }

                        }

                        if (((String) parametros.get("59")).equals("4")) {
                            if (datAportacionFA.getInicial() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1026, datAportacionFA.getInicial(), 0);
                            }
                        }
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                }

                for (int i = 0; i < reingresos.size(); i++) {
                    DatAportacionFA datAportacionFA = (DatAportacionFA) reingresos.get(i);
                    int idParticipante = -1, idCuenta = -1;

                    DatClasificacionParticipante datClasificacionParticipante = (DatClasificacionParticipante) reingresosClasif.get(i);

                    String nuevoPassword = NegPassword.generaPasswordParticipante();

                    psInsertarParticipante.setString(2, datAportacionFA.getClave());
                    psInsertarParticipante.setString(3, datAportacionFA.getNombre());
                    psInsertarParticipante.setString(4, datAportacionFA.getRFC());

                    if (((String) parametros.get("212")).equals("Si")) {
                        psInsertarParticipante.setString(5, datAportacionFA.getRFC());
                        psInsertarParticipante.setString(6, sis.neg.HerramientasStrings.eliminaCaracteresFecha(datAportacionFA.getCurp()));
                    } else {
                        psInsertarParticipante.setString(5, NegLogin.generaLoginParticipante("" + ran.nextInt(10000), datAportacionFA.getNombre(), idGrupo));
                        psInsertarParticipante.setString(6, nuevoPassword);
                    }

                    psInsertarParticipante.setString(7, "" + fecha.getTime());
                    psInsertarParticipante.setString(8, "" + datAportacionFA.getSalarioBruto());
                    psInsertarParticipante.setString(9, "" + datAportacionFA.getSalarioNeto());

                    if (((String) parametros.get("185")).equals("Si")) {
                        psInsertarParticipante.setString(10, datClasificacionParticipante.getRegion() + "." + datClasificacionParticipante.getSucursal() + "." + datClasificacionParticipante.getTipoNomina() + "." + datClasificacionParticipante.getTipoContrato() + "." + datClasificacionParticipante.getTipoParticipante() + "." + datClasificacionParticipante.getTipoPuesto() + ".");
                    } else {
                        psInsertarParticipante.setString(10, nuevoPassword);
                    }

                    psInsertarParticipante.setString(11, datAportacionFA.getNumeroDeCuenta());
                    psInsertarParticipante.setString(12, datAportacionFA.getClaveSpei());
                    psInsertarParticipante.execute();

                    ps3.setString(2, datAportacionFA.getClave());
                    rst = ps3.executeQuery();
                    if (rst.next()) {
                        idParticipante = rst.getInt(1);
                    }

                    psInsertCuentas.setInt(1, idParticipante);
                    psInsertCuentas.setLong(2, fecha.getTime());
                    psInsertCuentas.execute();
                    ps5.setInt(1, idParticipante);

                    rst = ps5.executeQuery();
                    if (rst.next()) {
                        idCuenta = rst.getInt(1);
                    }

                    if (((String) parametros.get("212")).equals("Si")) {
                        ps12.setInt(1, idParticipante);
                        ps12.setInt(2, 46);//Fecha de Nacimiento
                        ps12.setString(3, datAportacionFA.getCurp());
                        ps12.executeUpdate();
                    }

                    insertaClasificacion(ps2Clasif, idParticipante, idGrupo, datClasificacionParticipante);

                    //EY Mancera Nuevo - Reingresos
                    if (((String) parametros.get("40")).equals("10")) {
                        double descuentoPensionadas = 0;
                        if (informacionPensionadas.get("" + idParticipante) != null) {
                            //Obtener Pensionadas
                            ArrayList listaObjPC = ejbParamCuentas.traerParametrosDeCuentaArrayList(idParticipante, plan, "Pensionada");
                            for (int j = 0; j < listaObjPC.size(); j++) {
                                int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(j)).getValor());
                                ObjBeneficiario objBeneficiario = ejbBeneficiarios.traerBeneficiario(idBeneficiario);

                                int idCuentaPensionada = ejbCuentas.obtieneIdCuenta(objBeneficiario.getDescripcion(), plan, idGrupo);

                                if (idCuentaPensionada > 0) {
                                    descuentoPensionadas += objBeneficiario.getPorcentaje();
                                    //APORTACION DE LA EMPRESA
                                    if (datAportacionFA.getEmpresa() != 0.0) {
                                        insertaMovimiento(ps6, fecha.getTime() - 2, idCuentaPensionada, 1001, (datAportacionFA.getEmpresa() * (objBeneficiario.getPorcentaje() / 100)), 0);
                                    }
                                    //APORTACION DEL EMPLEADO
                                    if (datAportacionFA.getEmpleado() != 0.0) {
                                        insertaMovimiento(ps6, fecha.getTime() - 4, idCuentaPensionada, 1002, (datAportacionFA.getEmpleado() * (objBeneficiario.getPorcentaje() / 100)), 0);
                                    }
                                }
                            }

                        }

                        //APORTACION DE LA EMPRESA
                        if (datAportacionFA.getEmpresa() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1001, (datAportacionFA.getEmpresa() * ((100 - descuentoPensionadas) / 100)), 0);
                        }
                        //APORTACION DEL EMPLEADO
                        if (datAportacionFA.getEmpleado() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1002, (datAportacionFA.getEmpleado() * ((100 - descuentoPensionadas) / 100)), 0);
                        }
                        //APORTACION VOLUNTARIA
                        if (datAportacionFA.getAdicional() != 0.0) {
                            if (((String) parametros.get("59")).equals("4")) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, (datAportacionFA.getAdicional() * (double) 5 / 6), 0);
                                apartadoFonac += (datAportacionFA.getAdicional() * (double) 1 / 6);
                            } else {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, datAportacionFA.getAdicional(), 0);
                            }
                        }

                        //APORTACION EXTRAORDINARIA
                        if (datAportacionFA.getExtraordinaria() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1026, datAportacionFA.getExtraordinaria(), 0);
                        }

                    } else {

                        //APORTACION DE LA EMPRESA
                        if (datAportacionFA.getEmpresa() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1001, datAportacionFA.getEmpresa(), 0);
                        }
                        //APORTACION DEL EMPLEADO
                        if (datAportacionFA.getEmpleado() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1002, datAportacionFA.getEmpleado(), 0);
                        }
                        //APORTACION VOLUNTARIA
                        if (datAportacionFA.getAdicional() != 0.0) {
                            if (((String) parametros.get("59")).equals("4")) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, (datAportacionFA.getAdicional() * (double) 5 / 6), 0);
                                apartadoFonac += (datAportacionFA.getAdicional() * (double) 1 / 6);
                            } else {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, datAportacionFA.getAdicional(), 0);
                            }
                        }

                        //APORTACION EXTRAORDINARIA
                        if (datAportacionFA.getExtraordinaria() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1026, datAportacionFA.getExtraordinaria(), 0);
                        }

                    }

                }

                if (((String) parametros.get("59")).equals("4")) {
                    int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().buscaIdCuentaPorClave("999999999", idGrupo, "1");
                    new sis.ejb.AccesoEJB().inicializaEjbMovimientos().insertaMovimiento(fecha.getTime(), idCuenta, 1020, apartadoFonac, 0);
                }

            } else if (plan.equals("2")) {

                //Verifica los saldos anteriores relacionados a las cuentas de los participantes
                //para verificar un limite de no aportar mas de N salarios minimos en la
                //aportacion empleado complementaria
                String movimientosAConsultar = "";
                Hashtable informacionSaldoMovimientos = null;
                double montoAportacionEmpleadoComplementaria = 0;
                double maximoAportacionComplementaria = (Double.parseDouble((String) parametros.get("126"))) * (Double.parseDouble((String) parametros.get("127"))) * (Double.parseDouble((String) parametros.get("128")));

                if (normales.size() > 0) {
                    movimientosAConsultar = String.valueOf(NegConstantes.movimientosPP.APORTACION_EMPLEADO_COMPLEMENTARIA);
                    informacionSaldoMovimientos = new MbdMovimientos().obtenerSumaSaldoDeParticipantesMovsEspecificos(idGrupo, movimientosAConsultar);
                }

                for (int i = 0; i < normales.size(); i++) {
                    DatAportacionPP datAportacionPP = (DatAportacionPP) normales.get(i);
                    int idCuenta = -1;
                    int idParticipante = -1;

                    ps3.setString(2, datAportacionPP.getRFC());
                    rst = ps3.executeQuery();
                    if (rst.next()) {
                        idParticipante = rst.getInt(1);
                    }

                    //Se busca el IdCuenta del participante
                    ps.setString(2, datAportacionPP.getClave());
                    rst = ps.executeQuery();
                    if (rst.next()) {
                        idCuenta = rst.getInt(1);
                    }

                    //APORTACION DE LA EMPRESA BASICA
                    if (datAportacionPP.getEmpresaBasica() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPRESA_BASICA, datAportacionPP.getEmpresaBasica(), 0);
                    }
                    //APORTACION DE LA EMPRESA ADICIONAL
                    if (datAportacionPP.getEmpresaAdicional() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPRESA_ADICIONAL, datAportacionPP.getEmpresaAdicional(), 0);
                    }
                    //APORTACION DEL EMPLEADO BASICA
                    if (datAportacionPP.getEmpleadoBasica() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_BASICA, datAportacionPP.getEmpleadoBasica(), 0);
                    }
                    //APORTACION DEL EMPLEADO ADICIONAL
                    if (datAportacionPP.getEmpleadoAdicional() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_ADICIONAL, datAportacionPP.getEmpleadoAdicional(), 0);
                    }
                    //APORTACION DEL EMPLEADO COMPLEMENTARIA
                    if (datAportacionPP.getEmpleadoComplementaria() != 0.0) {
                        if (null != informacionSaldoMovimientos.get("" + idCuenta)) {
                            montoAportacionEmpleadoComplementaria = ((Double.valueOf((String) informacionSaldoMovimientos.get("" + idCuenta)))).doubleValue();
                        }
                        if ((montoAportacionEmpleadoComplementaria + datAportacionPP.getEmpleadoComplementaria()) < maximoAportacionComplementaria) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_COMPLEMENTARIA, datAportacionPP.getEmpleadoComplementaria(), 0);
                        } else {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_COMPLEMENTARIA, (maximoAportacionComplementaria - montoAportacionEmpleadoComplementaria), 0);
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_COMPLEMENTARIA_EXCEDIDA, datAportacionPP.getEmpleadoComplementaria() - (maximoAportacionComplementaria - montoAportacionEmpleadoComplementaria), 0);
                        }
                    }

                    if (actualizarNombres != null) {
                        actualizarNombresParticipantesPensiones(ps10b, idGrupo, idParticipante, datAportacionPP.getNombre());
                    }

                }

                for (int i = 0; i < nuevos.size(); i++) {
                    DatAportacionPP datAportacionPP = (DatAportacionPP) nuevos.get(i);

                    int idCuenta = -1;
                    String nuevoPassword = NegPassword.generaPasswordParticipante();

                    psInsertarParticipante.setString(2, datAportacionPP.getClave());
                    psInsertarParticipante.setString(3, datAportacionPP.getNombre());
                    psInsertarParticipante.setString(4, datAportacionPP.getRFC());
                    psInsertarParticipante.setString(5, NegLogin.generaLoginParticipante("" + ran.nextInt(10000), datAportacionPP.getNombre(), idGrupo));
                    psInsertarParticipante.setString(6, nuevoPassword);
                    psInsertarParticipante.setLong(7, HerramientasFecha.convierteCadenaCortaALongReal(datAportacionPP.getFechaAlta()));
                    psInsertarParticipante.setString(8, "0");
                    psInsertarParticipante.setString(9, "0");
                    psInsertarParticipante.setString(10, nuevoPassword);
                    psInsertarParticipante.setString(11, "");
                    psInsertarParticipante.setString(12, "");
                    psInsertarParticipante.execute();

                    int idParticipante = -1;
                    ps3.setString(2, datAportacionPP.getRFC());

                    rst = ps3.executeQuery();
                    if (rst.next()) {
                        idParticipante = rst.getInt(1);
                    }

                    psInsertCuentas.setInt(1, idParticipante);
                    psInsertCuentas.setLong(2, fecha.getTime());
                    psInsertCuentas.execute();

                    ps5.setInt(1, idParticipante);
                    rst = ps5.executeQuery();
                    if (rst.next()) {
                        idCuenta = rst.getInt(1);
                    }

                    //APORTACION DE LA EMPRESA BASICA
                    if (datAportacionPP.getEmpresaBasica() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPRESA_BASICA, datAportacionPP.getEmpresaBasica(), 0);
                    }
                    //APORTACION DE LA EMPRESA ADICIONAL
                    if (datAportacionPP.getEmpresaAdicional() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPRESA_ADICIONAL, datAportacionPP.getEmpresaAdicional(), 0);
                    }
                    //APORTACION DEL EMPLEADO BASICA
                    if (datAportacionPP.getEmpleadoBasica() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_BASICA, datAportacionPP.getEmpleadoBasica(), 0);
                    }
                    //APORTACION DEL EMPLEADO ADICIONAL
                    if (datAportacionPP.getEmpleadoAdicional() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_ADICIONAL, datAportacionPP.getEmpleadoAdicional(), 0);
                    }
                    //APORTACION DEL EMPLEADO COMPLEMENTARIA
                    if (datAportacionPP.getEmpleadoComplementaria() != 0.0) {
                        if (datAportacionPP.getEmpleadoComplementaria() < maximoAportacionComplementaria) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_COMPLEMENTARIA, datAportacionPP.getEmpleadoComplementaria(), 0);
                        } else {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_COMPLEMENTARIA, maximoAportacionComplementaria, 0);
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_COMPLEMENTARIA_EXCEDIDA, datAportacionPP.getEmpleadoComplementaria() - maximoAportacionComplementaria, 0);
                        }
                    }
                }

                for (int i = 0; i < reingresos.size(); i++) {
                    DatAportacionPP datAportacionPP = (DatAportacionPP) reingresos.get(i);
                    int idParticipante = -1, idCuenta = -1;

                    String nuevoPassword = NegPassword.generaPasswordParticipante();

                    psInsertarParticipante.setString(2, datAportacionPP.getClave());
                    psInsertarParticipante.setString(3, datAportacionPP.getNombre());
                    psInsertarParticipante.setString(4, datAportacionPP.getRFC());
                    psInsertarParticipante.setString(5, NegLogin.generaLoginParticipante("" + ran.nextInt(10000), datAportacionPP.getNombre(), idGrupo));
                    psInsertarParticipante.setString(6, NegPassword.generaPasswordParticipante());
                    psInsertarParticipante.setLong(7, HerramientasFecha.convierteCadenaCortaALongReal(datAportacionPP.getFechaAlta()));
                    psInsertarParticipante.setString(8, "0");
                    psInsertarParticipante.setString(9, "0");
                    psInsertarParticipante.setString(10, nuevoPassword);
                    psInsertarParticipante.setString(11, "");
                    psInsertarParticipante.setString(12, "");
                    psInsertarParticipante.execute();

                    ps3.setString(2, datAportacionPP.getRFC());
                    rst = ps3.executeQuery();
                    if (rst.next()) {
                        idParticipante = rst.getInt(1);
                    }

                    psInsertCuentas.setInt(1, idParticipante);
                    psInsertCuentas.setLong(2, fecha.getTime());
                    psInsertCuentas.execute();

                    ps5.setInt(1, idParticipante);

                    rst = ps5.executeQuery();
                    if (rst.next()) {
                        idCuenta = rst.getInt(1);
                    }

                    //APORTACION DE LA EMPRESA BASICA
                    if (datAportacionPP.getEmpresaBasica() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPRESA_BASICA, datAportacionPP.getEmpresaBasica(), 0);
                    }
                    //APORTACION DE LA EMPRESA ADICIONAL
                    if (datAportacionPP.getEmpresaAdicional() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPRESA_ADICIONAL, datAportacionPP.getEmpresaAdicional(), 0);
                    }
                    //APORTACION DEL EMPLEADO BASICA
                    if (datAportacionPP.getEmpleadoBasica() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_BASICA, datAportacionPP.getEmpleadoBasica(), 0);
                    }
                    //APORTACION DEL EMPLEADO ADICIONAL
                    if (datAportacionPP.getEmpleadoAdicional() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_ADICIONAL, datAportacionPP.getEmpleadoAdicional(), 0);
                    }
                    //APORTACION DEL EMPLEADO COMPLEMENTARIA
                    if (datAportacionPP.getEmpleadoAdicional() != 0.0) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, NegConstantes.movimientosPP.APORTACION_EMPLEADO_COMPLEMENTARIA, datAportacionPP.getEmpleadoComplementaria(), 0);
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, psInsertarParticipante, rst, stmt);
            returnConexion(conn, ps2Clasif, rst, stmt);
            returnConexion(conn, ps3, rst, stmt);
            returnConexion(conn, psInsertCuentas, rst, stmt);
            returnConexion(conn, ps5, rst, stmt);
            returnConexion(conn, ps6, rst, stmt);
            returnConexion(conn, ps7, rst, stmt);
            returnConexion(conn, ps8, rst, stmt);
            returnConexion(conn, ps9, rst, stmt);
            returnConexion(conn, ps10, rst, stmt);
            returnConexion(conn, ps10a, rst, stmt);
            returnConexion(conn, ps10b, rst, stmt);
            returnConexion(conn, ps11, rst, stmt);
            returnConexion(conn, ps12, rst, stmt);
        }
    }

    private void actualizarNombresParticipantes(PreparedStatement ps10, int idGrupo, int idParticipante, String nombre, String rfc, String clabeBancaria, String clabeSpei) {
        try {
            ps10.setString(1, nombre);
            ps10.setString(2, rfc);
            ps10.setString(3, clabeBancaria);
            ps10.setString(4, clabeSpei);
            ps10.setInt(5, idGrupo);
            ps10.setInt(6, idParticipante);
            ps10.execute();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    private void actualizarNombresParticipantes2(PreparedStatement ps10a, int idGrupo, int idParticipante, String nombre, String rfc) {
        try {
            ps10a.setString(1, nombre);
            ps10a.setString(2, rfc);
            ps10a.setInt(3, idGrupo);
            ps10a.setInt(4, idParticipante);
            ps10a.execute();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    private void actualizarNombresParticipantesPensiones(PreparedStatement ps10b, int idGrupo, int idParticipante, String nombre) {
        try {
            ps10b.setString(1, nombre);
            ps10b.setInt(2, idGrupo);
            ps10b.setInt(3, idParticipante);
            ps10b.execute();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    private void actualizarPasswordOriginal(PreparedStatement ps11, int idGrupo, int idParticipante, String password) {
        try {
            ps11.setString(1, password);
            ps11.setInt(2, idGrupo);
            ps11.setInt(3, idParticipante);
            ps11.execute();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    void insertaClasificacion(PreparedStatement ps2Clasif, int idParticipante, int idGrupo, DatClasificacionParticipante datClasificacionParticipante) throws SQLException {
        //Esto es nuevo para meter los datos nuevos del layout de aportaciones

        ps2Clasif.setInt(1, idParticipante);
        ps2Clasif.setInt(2, idGrupo);
        ps2Clasif.setInt(3, 1);
        ps2Clasif.setInt(4, 0);
        ps2Clasif.setString(5, datClasificacionParticipante.getRegion());
        ps2Clasif.execute(); //Region

        ps2Clasif.setInt(1, idParticipante);
        ps2Clasif.setInt(2, idGrupo);
        ps2Clasif.setInt(3, 2);
        ps2Clasif.setInt(4, 0);
        ps2Clasif.setString(5, datClasificacionParticipante.getSucursal());
        ps2Clasif.execute(); //Sucursal

        ps2Clasif.setInt(1, idParticipante);
        ps2Clasif.setInt(2, idGrupo);
        ps2Clasif.setInt(3, 3);
        ps2Clasif.setInt(4, datClasificacionParticipante.getTipoNomina());
        ps2Clasif.setString(5, String.valueOf(datClasificacionParticipante.getTipoNomina()));
        ps2Clasif.execute(); //nomina

        ps2Clasif.setInt(1, idParticipante);
        ps2Clasif.setInt(2, idGrupo);
        ps2Clasif.setInt(3, 4);
        ps2Clasif.setInt(4, datClasificacionParticipante.getTipoContrato());
        ps2Clasif.setString(5, String.valueOf(datClasificacionParticipante.getTipoContrato()));
        ps2Clasif.execute(); //contrato

        ps2Clasif.setInt(1, idParticipante);
        ps2Clasif.setInt(2, idGrupo);
        ps2Clasif.setInt(3, 5);
        ps2Clasif.setInt(4, datClasificacionParticipante.getTipoParticipante());
        ps2Clasif.setString(5, String.valueOf(datClasificacionParticipante.getTipoParticipante()));
        ps2Clasif.execute(); //tipoParticipante

        ps2Clasif.setInt(1, idParticipante);
        ps2Clasif.setInt(2, idGrupo);
        ps2Clasif.setInt(3, 6);
        ps2Clasif.setInt(4, datClasificacionParticipante.getTipoPuesto());
        ps2Clasif.setString(5, String.valueOf(datClasificacionParticipante.getTipoPuesto()));
        ps2Clasif.execute(); //tipoPuesto
    }

    public void insertaClasificacionSeg(PreparedStatement ps2Clasif, int idParticipante, int idGrupo, String claveParticipante, Hashtable parametros) throws SQLException, RemoteException, NamingException {
        //ps2Clasif = conn.prepareStatement("INSERT INTO clasificacionParticipante (idParticipante,idGrupo,tipo,subTipo,descripcion,estadoDeRegistro) VALUES(?,?,?,?,?,1)");

        //Determinar cuantas segmentaciones serán ingresadas
        int numeroSegmentos = 0;
        String segmentos = "";

        if (!parametros.get("93").equals("No")) {
            segmentos = (String) parametros.get("93");
            for (int j = 0; j < segmentos.length(); j++) {
                if (segmentos.charAt(j) == '1') {
                    numeroSegmentos++;
                }
            }
        }

        String clasific = "";
        int inicio = 0, fin = 3;
        int id = 0;

        for (int g = 0; g < numeroSegmentos; g++) {
            id++;
            clasific = claveParticipante.substring(inicio, fin);

            ps2Clasif.setInt(1, idParticipante);
            ps2Clasif.setInt(2, idGrupo);
            ps2Clasif.setInt(3, id);
            ps2Clasif.setInt(4, 0);
            ps2Clasif.setString(5, clasific);
            ps2Clasif.execute();

            ps2Clasif.addBatch();

            inicio += 3;
            fin += 3;
        }

        ps2Clasif.executeBatch();
        ps2Clasif.clearBatch();

    }

    void actualizaClasificacionSeg(PreparedStatement ps2Clasif, int idParticipante, int idGrupo, String claveParticipante, Hashtable parametros) throws SQLException {
        //update clasificacionParticipante set subtipo = ?, descripcion = ? where idParticipante = ? and idGrupo = ? and tipo = ?

        //Determinar cuantas segmentaciones serán ingresadas
        int numeroSegmentos = 0;
        String segmentos = "";

        if (!parametros.get("93").equals("No")) {
            segmentos = (String) parametros.get("93");
            for (int j = 0; j < segmentos.length(); j++) {
                if (segmentos.charAt(j) == '1') {
                    numeroSegmentos++;
                }
            }
        }

        String clasific = "";
        int inicio = 0, fin = 3;
        int id = 0;

        for (int g = 0; g < numeroSegmentos; g++) {
            id++;
            clasific = claveParticipante.substring(inicio, fin);

            ps2Clasif.setInt(1, 0);
            ps2Clasif.setString(2, clasific);
            ps2Clasif.setInt(3, idParticipante);
            ps2Clasif.setInt(4, idGrupo);
            ps2Clasif.setInt(5, id);
            ps2Clasif.addBatch();

            inicio += 3;
            fin += 3;
        }

        ps2Clasif.executeBatch();
        ps2Clasif.clearBatch();
    }

    //MAG
    void actualizaClasificacion(PreparedStatement ps2Clasif, int idParticipante, int idGrupo, DatClasificacionParticipante datClasificacionParticipante) throws SQLException {
        //Esto es nuevo para actualizar los datos del layout de aportaciones
        //usando la sentencia
        //update subtipo, descripcion where idParticipante = ? and idGrupo = ? and tipo = ?
        int idx = 1;

        ps2Clasif.setInt(idx++, 0); //subtipo
        ps2Clasif.setString(idx++, datClasificacionParticipante.getRegion()); //descripcion
        ps2Clasif.setInt(idx++, idParticipante);
        ps2Clasif.setInt(idx++, idGrupo);
        ps2Clasif.setInt(idx++, 1); //tipo
        ps2Clasif.execute(); //Region

        idx = 1;
        ps2Clasif.setInt(idx++, 0); //subtipo
        ps2Clasif.setString(idx++, datClasificacionParticipante.getSucursal());
        ps2Clasif.setInt(idx++, idParticipante);
        ps2Clasif.setInt(idx++, idGrupo);
        ps2Clasif.setInt(idx++, 2); //tipo
        ps2Clasif.execute(); //Sucursal

        idx = 1;
        ps2Clasif.setInt(idx++, datClasificacionParticipante.getTipoNomina()); //subtipo
        ps2Clasif.setString(idx++, String.valueOf(datClasificacionParticipante.getTipoNomina())); //descripcion
        ps2Clasif.setInt(idx++, idParticipante);
        ps2Clasif.setInt(idx++, idGrupo);
        ps2Clasif.setInt(idx++, 3); //tipo
        ps2Clasif.execute(); //nomina

        idx = 1;
        ps2Clasif.setInt(idx++, datClasificacionParticipante.getTipoContrato()); //subtipo
        ps2Clasif.setString(idx++, String.valueOf(datClasificacionParticipante.getTipoContrato())); //Descripcion
        ps2Clasif.setInt(idx++, idParticipante);
        ps2Clasif.setInt(idx++, idGrupo);
        ps2Clasif.setInt(idx++, 4); //tipo
        ps2Clasif.execute(); //contrato

        idx = 1;
        ps2Clasif.setInt(idx++, datClasificacionParticipante.getTipoParticipante()); //subtipo
        ps2Clasif.setString(idx++, String.valueOf(datClasificacionParticipante.getTipoParticipante())); //Descripcion
        ps2Clasif.setInt(idx++, idParticipante);
        ps2Clasif.setInt(idx++, idGrupo);
        ps2Clasif.setInt(idx++, 5); //tipo
        ps2Clasif.execute(); //tipoParticipante

        idx = 1;
        ps2Clasif.setInt(idx++, datClasificacionParticipante.getTipoPuesto()); //Subtipo
        ps2Clasif.setString(idx++, String.valueOf(datClasificacionParticipante.getTipoPuesto())); //descripcion
        ps2Clasif.setInt(idx++, idParticipante);
        ps2Clasif.setInt(idx++, idGrupo);
        ps2Clasif.setInt(idx++, 6); //tipo
        ps2Clasif.execute(); //tipoPuesto
    }

    //Selene 09-05-07
    //Descripcion: Agregar este metodo
    public void aportarConPrepago(Hashtable prepagos, ObjGrupo objGrupo, java.util.Date fecha, String plan) throws SQLException, NamingException, RemoteException {
        Vector participantesNormal = new Vector();
        Vector participantesExcedido = new Vector();
        Vector participantesSinPrestamo = new Vector();
        participantesNormal = (Vector) prepagos.get("participantesNormal");
        participantesExcedido = (Vector) prepagos.get("participantesExcedido");
        participantesSinPrestamo = (Vector) prepagos.get("participantesSinPrestamo");
        //Obtener los idCuentas de todos los participantes y agregarlos a los prepagos
        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

        try {

            for (int i = 0; i < participantesNormal.size(); i++) {
                ObjPrepago objPrepago = (ObjPrepago) participantesNormal.elementAt(i);
                ObjParticipanteCuenta opc = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipanteConCuenta(objPrepago.getClaveParticipante(), objPrepago.getIdGrupo(), plan, (String) parametros.get("82"));
                if (opc != null) {
                    objPrepago.setIdCuenta(opc.getIdCuenta());
                }
                objPrepago.setFecha(fecha.getTime());
            }
            for (int i = 0; i < participantesSinPrestamo.size(); i++) {
                ObjPrepago objPrepago = (ObjPrepago) participantesSinPrestamo.elementAt(i);
                ObjParticipanteCuenta opc = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipanteConCuenta(objPrepago.getClaveParticipante(), objPrepago.getIdGrupo(), plan, (String) parametros.get("82"));
                if (opc != null) {
                    objPrepago.setIdCuenta(opc.getIdCuenta());
                }
                objPrepago.setFecha(fecha.getTime());
            }
            for (int i = 0; i < participantesExcedido.size(); i++) {
                ObjPrepago objPrepago = (ObjPrepago) participantesExcedido.elementAt(i);
                ObjParticipanteCuenta opc = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipanteConCuenta(objPrepago.getClaveParticipante(), objPrepago.getIdGrupo(), plan, (String) parametros.get("82"));
                if (opc != null) {
                    objPrepago.setIdCuenta(opc.getIdCuenta());
                }
                objPrepago.setFecha(fecha.getTime());
            }
            ///

            if (participantesNormal.size() > 0) {
                new sis.ejb.AccesoEJB().inicializaEjbPrepagos().
                        insertarPrepagosEnMovimientosExcedido(participantesNormal,
                                objGrupo.getIdGrupo(), plan);
            }

            if (participantesSinPrestamo.size() > 0) {
                new sis.ejb.AccesoEJB().inicializaEjbPrepagos().
                        insertarPrepagosEnMovimientosSinPrestamo(participantesSinPrestamo,
                                objGrupo.getIdGrupo(), plan);
            }

            if (participantesExcedido.size() > 0) {
                new sis.ejb.AccesoEJB().inicializaEjbPrepagos().
                        insertarPrepagosEnMovimientosExcedido(participantesExcedido,
                                objGrupo.getIdGrupo(), plan);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void aportarConPrepagoArrayList(Hashtable prepagos, ObjGrupo objGrupo, java.util.Date fecha, String plan) throws SQLException, NamingException, RemoteException {
        ArrayList participantesNormal = new ArrayList();
        ArrayList participantesExcedido = new ArrayList();
        ArrayList participantesSinPrestamo = new ArrayList();
        participantesNormal = (ArrayList) prepagos.get("participantesNormal");
        participantesExcedido = (ArrayList) prepagos.get("participantesExcedido");
        participantesSinPrestamo = (ArrayList) prepagos.get("participantesSinPrestamo");
        //Obtener los idCuentas de todos los participantes y agregarlos a los prepagos
        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

        try {

            for (int i = 0; i < participantesNormal.size(); i++) {
                ObjPrepago objPrepago = (ObjPrepago) participantesNormal.get(i);
                ObjParticipanteCuenta opc = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipanteConCuenta(objPrepago.getClaveParticipante(), objPrepago.getIdGrupo(), plan, (String) parametros.get("82"));
                if (opc != null) {
                    objPrepago.setIdCuenta(opc.getIdCuenta());
                }
                objPrepago.setFecha(fecha.getTime());
            }
            for (int i = 0; i < participantesSinPrestamo.size(); i++) {
                ObjPrepago objPrepago = (ObjPrepago) participantesSinPrestamo.get(i);
                ObjParticipanteCuenta opc = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipanteConCuenta(objPrepago.getClaveParticipante(), objPrepago.getIdGrupo(), plan, (String) parametros.get("82"));
                if (opc != null) {
                    objPrepago.setIdCuenta(opc.getIdCuenta());
                }
                objPrepago.setFecha(fecha.getTime());
            }
            for (int i = 0; i < participantesExcedido.size(); i++) {
                ObjPrepago objPrepago = (ObjPrepago) participantesExcedido.get(i);
                ObjParticipanteCuenta opc = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipanteConCuenta(objPrepago.getClaveParticipante(), objPrepago.getIdGrupo(), plan, (String) parametros.get("82"));
                if (opc != null) {
                    objPrepago.setIdCuenta(opc.getIdCuenta());
                }
                objPrepago.setFecha(fecha.getTime());
            }
            ///

            if (participantesNormal.size() > 0) {
                new sis.ejb.AccesoEJB().inicializaEjbPrepagos().
                        insertarPrepagosEnMovimientosExcedidoArrayList(participantesNormal,
                                objGrupo.getIdGrupo(), plan);
            }

            if (participantesSinPrestamo.size() > 0) {
                new sis.ejb.AccesoEJB().inicializaEjbPrepagos().
                        insertarPrepagosEnMovimientosSinPrestamoArrayList(participantesSinPrestamo,
                                objGrupo.getIdGrupo(), plan);
            }

            if (participantesExcedido.size() > 0) {
                new sis.ejb.AccesoEJB().inicializaEjbPrepagos().
                        insertarPrepagosEnMovimientosExcedidoArrayList(participantesExcedido,
                                objGrupo.getIdGrupo(), plan);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    private void insertaSaldoDeBeneficiariosUniversidades(PreparedStatement ps, int idCuenta, int idParticipante, long fecha, String plan, double montoAportacion) throws
            RemoteException, NamingException, SQLException {

        double montoTotal = 0.0;
        Vector listaObjPC = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(idCuenta, "Beneficiario");
        Vector listaBeneficiarios = new Vector();
        for (int i = 0; i < listaObjPC.size(); i++) {
            int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(i)).getValor());
            ObjBeneficiario objBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().traerBeneficiario(idBeneficiario);
            listaBeneficiarios.add(objBeneficiario);
            montoTotal += objBeneficiario.getPorcentaje();
        }

        for (int i = 0; i < listaBeneficiarios.size(); i++) {
            ObjBeneficiario objBeneficiario = (ObjBeneficiario) listaBeneficiarios.elementAt(i);
            String idCuentaString = "";
            idCuentaString += idCuenta + "000" + objBeneficiario.getIdBeneficiario();

            ps.setLong(1, fecha);
            //ps.setInt(2,Integer.parseInt(idCuentaString));
            ps.setLong(2, Long.parseLong(idCuentaString));
            ps.setInt(3, 1001);
            ps.setDouble(4, ((objBeneficiario.getPorcentaje() * montoAportacion) / montoTotal));
            ps.execute();
        }
    }

    private void insertaBeneficiarioSeguro(Vector vecSeguroBeneficiario, int idCuenta, int idParticipante, PreparedStatement ps6, java.util.Date fecha, int idGrupo, Hashtable parametros) {
        try {
            sis.ejb.EjbBeneficiariosRemote ebr = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios();
            sis.ejb.EjbParametrosCuentasRemote epcr = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas();
            sis.ejb.EjbSegurosRemote esr = new sis.ejb.AccesoEJB().inicializaEjbSeguros();
            sis.ejb.EjbCuentasRemote ecr = new sis.ejb.AccesoEJB().inicializaEjbCuentas();

            for (int j = 0; j < vecSeguroBeneficiario.size(); j++) {
                ObjSeguroBeneficiario objSeguroBeneficiario = (ObjSeguroBeneficiario) vecSeguroBeneficiario.elementAt(j);
                int tipoA = objSeguroBeneficiario.getTipoDeRegistro();
                int tipoB = objSeguroBeneficiario.getTipo();
                objSeguroBeneficiario.setIdCuenta(idCuenta);
                objSeguroBeneficiario.setIdParticipante(idParticipante);

                if (tipoA == 1 & tipoB == 1) {
                    int idBeneficiario = ebr.insertaBeneficiario(objSeguroBeneficiario);
                    ObjParametroCuenta objParametroCuenta = new ObjParametroCuenta();
                    objParametroCuenta.setIdCuenta(idCuenta);
                    objParametroCuenta.setIdTipoParametroCuenta(1);
                    objParametroCuenta.setValor(String.valueOf(idBeneficiario));
                    objParametroCuenta.setIdParticipante(idParticipante);
                    epcr.insertarParametroCuenta(objParametroCuenta);
                } else if (tipoA == 1 & tipoB == 2) {
                    int idBeneficiario = ebr.insertaBeneficiario(objSeguroBeneficiario);
                    ObjParametroCuenta objParametroCuenta = new ObjParametroCuenta();
                    objParametroCuenta.setIdCuenta(idCuenta);
                    objParametroCuenta.setIdTipoParametroCuenta(3);
                    objParametroCuenta.setValor(String.valueOf(idBeneficiario));
                    objParametroCuenta.setIdParticipante(idParticipante);
                    epcr.insertarParametroCuenta(objParametroCuenta);
                } else if (tipoA == 1 & tipoB == 3) {
                    int idBeneficiario = ebr.insertaBeneficiario(objSeguroBeneficiario);
                    ObjParametroCuenta objParametroCuenta = new ObjParametroCuenta();
                    objParametroCuenta.setIdCuenta(idCuenta);
                    objParametroCuenta.setIdTipoParametroCuenta(4);
                    objParametroCuenta.setValor(String.valueOf(idBeneficiario));
                    objParametroCuenta.setIdParticipante(idParticipante);
                    epcr.insertarParametroCuenta(objParametroCuenta);
                } else if (tipoA == 2 & tipoB == 1) {
                    ObjSeguro objSeguro = new ObjSeguro();
                    objSeguro.setMecanica(objSeguroBeneficiario.getDescripcion());
                    objSeguro.setFormaPago("");
                    objSeguro.setMonto(objSeguroBeneficiario.getMonto());
                    objSeguro.setNumeroPoliza(objSeguroBeneficiario.getPoliza());
                    objSeguro.setAseguradora(objSeguroBeneficiario.getAseguradora());
                    objSeguro.setIdCuenta(idCuenta);
                    objSeguro.setIdParticipante(idParticipante);
                    objSeguro.setFormaPago(objSeguroBeneficiario.getFormaDePago());
                    objSeguro.setInicioVigencia(objSeguroBeneficiario.getInicioVigencia());
                    objSeguro.setFinVigemcia(objSeguroBeneficiario.getFinVigencia());
                    esr.insertaSeguro(objSeguro);
                    if ((objSeguroBeneficiario.getFormaDePago()).equals("1")) {
                        insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1031, objSeguroBeneficiario.getMonto(), 0);
                        boolean inserta = ecr.insertarMovimientoCuentaEmpresa(idGrupo, 1, objSeguroBeneficiario.getMonto(), "Seguro de vida", fecha.getTime());
                    }

                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } catch (NamingException e) {
            e.printStackTrace();
        } catch (RemoteException e) {
            e.printStackTrace();
        }
    }

    private double obtenUltimoSaldoPorMovimiento(ResultSet rst, Statement stmt, int idCuenta, int tipo) throws SQLException {
        long ultimaFecha = 0;
        double saldo = 0.0;
        rst = stmt.executeQuery("SELECT MAX(fecha) FROM movimientos WHERE idCuenta = " + idCuenta + " AND tipo = " + tipo + " AND estadoDeRegistro = 1");
        if (rst.next()) {
            ultimaFecha = rst.getLong(1);
        }
        rst = stmt.executeQuery("SELECT saldo FROM movimientos WHERE idCuenta = " + idCuenta + " AND fecha = " + ultimaFecha + " AND estadoDeRegistro = 1");
        if (rst.next()) {
            saldo = rst.getDouble(1);
        }
        return saldo;
    }

    private void insertaMovimiento(PreparedStatement ps, long fecha, int idCuenta, int idTipoMovimiento, double monto, double saldo) throws SQLException,
            NamingException {
//        INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)
        try {
            ps.setLong(1, fecha);
            ps.setInt(2, idCuenta);
            ps.setInt(3, idTipoMovimiento);
            ps.setDouble(4, monto);
            ps.setDouble(5, saldo);
            ps.setLong(6, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    /*Ernesto 06/06/07*/
    public void aportarParticipanteNoIdentificado(Vector participantesNoIdentificados, int idGrupo, String plan) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();
        Random ran = new Random();
        PreparedStatement psInsertarParticipante = null;
        PreparedStatement ps3 = null;
        PreparedStatement psInsertCuentas = null;
        PreparedStatement ps5 = null;
        PreparedStatement ps6 = null;
        PreparedStatement ps8 = null;

        psInsertarParticipante = conn.prepareStatement("INSERT INTO participantes (idParticipante,idGrupo,nombreParticipante,rfc,loginParticipante,passwordParticipante,fechaDeIngreso,idStatus,estadoDeRegistro,passwordOriginal) VALUES('',?,?,?,?,?,?,?,1,?)");
        ps3 = conn.prepareStatement("SELECT idParticipante FROM participantes WHERE idGrupo = ? AND loginParticipante = ? AND fechaDeIngreso = ? AND estadoDeRegistro = 1");
        psInsertCuentas = conn.prepareStatement("INSERT INTO cuentas (idCuenta,idParticipante,fechaIngreso,estatus,plan,estadoDeRegistro) VALUES (?,?,?,?,?,1)");
        ps5 = conn.prepareStatement("SELECT idCuenta FROM cuentas WHERE idParticipante = ? AND plan = ? AND estatus = '0' AND estadoDeRegistro = 1");
        ps6 = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");
        ps8 = conn.prepareStatement("SELECT participantes.idParticipante FROM participantes,cuentas WHERE cuentas.idCuenta = ? AND cuentas.plan = ? AND participantes.estadoDeRegistro = 1 AND cuentas.estadoDeRegistro = 1 AND participantes.idParticipante = cuentas.idParticipante AND participantes.idGrupo = ?");
        try {
            psInsertarParticipante.setInt(1, idGrupo);
            psInsertarParticipante.setString(7, "0");
            ps3.setInt(1, idGrupo);
            psInsertCuentas.setInt(4, 0);
            psInsertCuentas.setString(5, plan);
            ps5.setString(2, plan);

            for (int i = 0; i < participantesNoIdentificados.size(); i++) {
                ObjParticipante objParticipante = (ObjParticipante) participantesNoIdentificados.elementAt(i);
                int idParticipante = -1;
                int idCuenta = -1;

                psInsertarParticipante.setString(2, objParticipante.getNombre());//Nombre
                psInsertarParticipante.setString(3, objParticipante.getRfc());//RFC
                String login = NegLogin.generaLoginParticipante("" + ran.nextInt(10000), objParticipante.getNombre(), idGrupo);
                psInsertarParticipante.setString(4, login);
                String nuevoPassword = NegPassword.generaPasswordParticipante();///*Cesar 270607*/
                psInsertarParticipante.setString(5, nuevoPassword);///*Cesar 270607*/
                psInsertarParticipante.setString(6, "" + objParticipante.getFechaIngreso());
                psInsertarParticipante.setString(8, nuevoPassword);///*Cesar 270607*/
                psInsertarParticipante.execute();

                ps8.setInt(1, idCuenta);
                ps8.setString(2, plan);
                ps8.setInt(3, idGrupo);
                rst = ps8.executeQuery();
                if (rst.next()) {
                    idParticipante = rst.getInt(1);
                }
                objParticipante.setLogin(login);
                ps3.setString(2, objParticipante.getLogin());
                ps3.setLong(3, objParticipante.getFechaIngreso());
                rst = ps3.executeQuery();
                while (rst.next()) {//Revisar, le puse while y antes le puse if, haber si asi se asignan ids unicos
                    idParticipante = rst.getInt(1);
                }
                psInsertCuentas.setInt(1, idParticipante);
                psInsertCuentas.setLong(2, objParticipante.getFechaIngreso());
                psInsertCuentas.execute();
                ps5.setInt(1, idParticipante);
                rst = ps5.executeQuery();
                if (rst.next()) {
                    idCuenta = rst.getInt(1);
                }

                //APORTACION EXTRAORDINARIA
                if (objParticipante.getSalarioBruto() != 0.0) {
                    insertaMovimiento(ps6, objParticipante.getFechaIngreso(), idCuenta, 1026, objParticipante.getSalarioBruto(), 0);//Aqui meti el monto como puente
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, psInsertarParticipante, rst, stmt);
            returnConexion(conn, ps3, rst, stmt);
            returnConexion(conn, psInsertCuentas, rst, stmt);
            returnConexion(conn, ps5, rst, stmt);
            returnConexion(conn, ps6, rst, stmt);
            returnConexion(conn, ps8, rst, stmt);
        }
    }

    public String verificaParticipantesAportacionesPensionesPLSQL(final int ID_GRUPO, final String plan, final String NOMBRE_ARCHIVO) throws SQLException, RemoteException, NamingException {
        String resultado = null;
        try {
            getConexion();

            CallableStatement cs = conn.prepareCall("{ ? = call PO_APORTACIONES.F_VERIF_PART_PENSIONES  (?,?,?) }");
            cs.registerOutParameter(1, Types.VARCHAR);
            cs.setString(2, NOMBRE_ARCHIVO);
            cs.setLong(3, ID_GRUPO);
            cs.setString(4, plan);

            cs.execute();

            resultado = cs.getString(1);

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt, ocs);
        }

        return resultado;
    }

    public void aportacionPensionesPLSQL(final int ID_GRUPO, final String plan, final String NOMBRE_ARCHIVO, long fecha) throws SQLException, RemoteException, NamingException {
        String resultado = null;

        try {
            getConexion();

            CallableStatement cs = conn.prepareCall("{ ? = call PO_APORTACIONES.F_APORTA_PENSIONES(?,?,?,?) }");
            cs.registerOutParameter(1, Types.VARCHAR);
            cs.setLong(2, ID_GRUPO);
            cs.setLong(3, Long.parseLong(plan));
            cs.setString(4, NOMBRE_ARCHIVO);
            cs.setLong(5, fecha);

            cs.execute();

            resultado = cs.getString(1);

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public boolean insertaArchivoTemporal(ObjArchivo objArchivo) throws NamingException, SQLException, FileNotFoundException, RemoteException {
        getConexion();
        stmt = conn.createStatement();

        boolean exito = false;
        try {
            /*
             java.io.InputStream in = objArchivo.getArchivo().;
             isr = new InputStreamReader(in);
             reader = new BufferedReader(isr);
             */

            FileReader fr = new FileReader(objArchivo.getNombreArchivo());
            BufferedReader br = new BufferedReader(fr);

            ps = conn.prepareStatement("insert into archivosTemporales values (?,?)");
            ps.setString(1, objArchivo.getNombreArchivo());
            //ps.setBytes (2, (objArchivo.getArchivo()));
            //ps.setClob(arg0, arg1) .setCharacterStream(2, br);
            ps.executeUpdate();
            ps.close();
            exito = true;
        } catch (SQLException e) {
            e.printStackTrace();
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return exito;
    }

    public ArrayList leerArchivo(String nombreArchivo) throws SQLException, NamingException, IOException, IOException, RemoteException {
        java.sql.Clob clob = null;
        InputStreamReader isr = null;
        BufferedReader reader = null;
        ArrayList arrayList = new ArrayList();

        try {
            getConexion();
            stmt = conn.createStatement();

            consultaSQL = "SELECT archivo FROM archivosTemporales WHERE nombre = '" + nombreArchivo + "'";
            rst = stmt.executeQuery(consultaSQL);

            while (rst.next()) {
                try {
                    clob = rst.getClob(1);
                } catch (SQLException e) {
                }

                java.io.InputStream in = clob.getAsciiStream();
                isr = new InputStreamReader(in);
                reader = new BufferedReader(isr);
            }
            if (reader != null) {
                String linea = reader.readLine();
                while (linea != null) {
                    arrayList.add(linea);
                    linea = reader.readLine();
                }
            }

        } catch (SQLException sqe) {
            String metodo = "InputStream leerBitacora()";
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return arrayList;
    }

    /**
     * Este método trae todas las solicitudes de aportación para el grupo dado
     * generadas después de la fecha indicada
     */
    public ArrayList traerSolicitudesAportacion(int idGrupo, long fechaAplicacion) throws SQLException, RemoteException, NamingException {
        ArrayList arregloArchivosAportacion = new ArrayList();
        getConexion();
        try {
            stmt = conn.createStatement();
            ps = conn.prepareStatement("SELECT IDARCHIVO, NOMBREARCHIVO, NUMREGISTROS, ESTATUS, FECHAAPLICACION "
                    + "FROM FONDOS.ARCHIVOAPORTACION WHERE IDGRUPO=? AND FECHAAPLICACION>?");

            ps.setInt(1, idGrupo);
            ps.setTimestamp(2, new Timestamp(fechaAplicacion));
            rst = ps.executeQuery();
            while (rst.next()) {
                ObjArchivoAportacion objArchivoAportacion = new ObjArchivoAportacion();
                objArchivoAportacion.setIdArchivo(rst.getInt(1));
                objArchivoAportacion.setNombreArchivo(rst.getString(2));
                objArchivoAportacion.setNumRegistros(rst.getInt(3));
                objArchivoAportacion.setEstatus(rst.getInt(4));
                objArchivoAportacion.setFechaAplicacion(rst.getTimestamp(5).getTime());
                objArchivoAportacion.setIdGrupo(idGrupo);
                arregloArchivosAportacion.add(objArchivoAportacion);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return arregloArchivosAportacion;
    }
 public ArrayList traerArchivosParaRevisionDeSolicitudCargaInicial(int estatus) throws SQLException, RemoteException, NamingException {
        ArrayList listaArchivosSolicitud = new ArrayList();
        getConexion();
        try {
            stmt = conn.createStatement();
            ps = conn.prepareStatement("SELECT ID_ARCHIVO, TIPO_NOMINA, ESTATUS, ESTADODEREGISTRO FROM FONDOS.CARGA_INICIAL WHERE ESTATUS=?");

            ps.setInt(1, estatus);
            rst = ps.executeQuery();
            while (rst.next()) {
                ObjElementoCargaInicial objElementoCargaInicial = new ObjElementoCargaInicial();
                objElementoCargaInicial.setIdArchivo(rst.getInt(1));

                objElementoCargaInicial.setTipoNomina(rst.getString(2));
                objElementoCargaInicial.setEstatus(rst.getInt(3));
                objElementoCargaInicial.setEstadoDeRegistro(rst.getInt(4));
//                objElementoCargaInicial.setFechaAplicacion(rst.getTimestamp(5).getTime());
//                objElementoCargaInicial.setEstatus(rst.getInt(6));

                listaArchivosSolicitud.add(objElementoCargaInicial);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return listaArchivosSolicitud;
    }

    /**
     * Este método trae un conteo de los elementos procesados para las
     * solicitudes de aportación para el grupo dado generadas después de la
     * fecha indicada
     */
    public HashMap traerSolicitudAportacionPorStatus(int idGrupo, int idArchivo) throws SQLException, RemoteException, NamingException {
        HashMap mapaEstatus = new HashMap();         
        getConexion();
        try {
            
            stmt = conn.createStatement();
            ps = conn.prepareStatement("SELECT COUNT(estatus),estatus from FONDOS.VERIFICACIONAPORTACION where idarchivo=? group by estatus");
                   
            ps.setInt(1, idArchivo);
          
            rst = ps.executeQuery();           
            while (rst.next()) {
 
                ObjArchivoAportacion objArchivoAportacion = new ObjArchivoAportacion();               
                objArchivoAportacion.setNumRegistros(rst.getInt(1));                
                objArchivoAportacion.setEstatus(rst.getInt(2));                
                mapaEstatus.put(""+objArchivoAportacion.getEstatus(), objArchivoAportacion);               
            }
     
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return mapaEstatus;
    }

    //NUEVO MÉTODO CARGA INICIAL
    public HashMap traerSolicitudAportacionPorStatusCargaInicial(int idGrupo, int idArchivo) throws SQLException, RemoteException, NamingException {
        HashMap mapaEstatus = new HashMap();
        getConexion();
        try {
            stmt = conn.createStatement();
            ps = conn.prepareStatement("SELECT COUNT(estatus) from FONDOS.CARGA_INICIAL "
                    + "where id_archivo=?");

            ps.setInt(1, idArchivo);
            rst = ps.executeQuery();
            while (rst.next()) {
             ObjElementoCargaInicial objElementoCargaInicial = new ObjElementoCargaInicial();
                objElementoCargaInicial.setNumRegistros(rst.getInt(1));
               // objElementoCargaInicial.setEstatus(rst.getInt(2));

                mapaEstatus.put("" + objElementoCargaInicial.getEstatus(), objElementoCargaInicial);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return mapaEstatus;
    }

    public ObjArchivoAportacion traerSolicitudAportacion(int idGrupo, int idArchivo) throws SQLException, RemoteException, NamingException {
        ObjArchivoAportacion objArchivoAportacion = new ObjArchivoAportacion();
        getConexion();
        try {
            stmt = conn.createStatement();
            ps = conn.prepareStatement("SELECT IDARCHIVO, NOMBREARCHIVO, NUMREGISTROS, ESTATUS, FECHAAPLICACION "
                    + "FROM FONDOS.ARCHIVOAPORTACION WHERE IDGRUPO=? AND IDARCHIVO=?");

            ps.setInt(1, idGrupo);
            ps.setLong(2, idArchivo);
            rst = ps.executeQuery();
            if (rst.next()) {
                objArchivoAportacion.setIdArchivo(rst.getInt(1));
                objArchivoAportacion.setNombreArchivo(rst.getString(2));
                objArchivoAportacion.setNumRegistros(rst.getInt(3));
                objArchivoAportacion.setEstatus(rst.getInt(4));
                objArchivoAportacion.setFechaAplicacion(rst.getTimestamp(5).getTime());
                objArchivoAportacion.setIdGrupo(idGrupo);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return objArchivoAportacion;
    }

    //NUEVO METODO QUE APUNTE A LA NUEVA TABLA FONDOS.CARGA_INICIAL
    public ObjElementoCargaInicial traerSolicitudAportacionCargaInicial(int idGrupo, int idArchivo) throws SQLException, RemoteException, NamingException {
        ObjElementoCargaInicial objElementoCargaInicial = new ObjElementoCargaInicial();
        ObjArchivoAportacion objArchivoAportacion = new ObjArchivoAportacion();
        getConexion();
        try {
            stmt = conn.createStatement();
            ps = conn.prepareStatement("SELECT c.ID_ARCHIVO, a.FECHAAPLICACION, a.NOMBREARCHIVO, a.NUMREGISTROS, "
                    + "c.ESTATUS, a.FECHAAPLICACION FROM FONDOS.ARCHIVOAPORTACION a , FONDOS.CARGA_INICIAL c WHERE a.IDGRUPO = ? AND c.ID_ARCHIVO= ?");

            ps.setInt(1, idGrupo);
            ps.setLong(2, idArchivo);
            rst = ps.executeQuery();
            if (rst.next()) {
                objElementoCargaInicial.setIdArchivo(rst.getInt(1));
                objArchivoAportacion.setNombreArchivo(rst.getString(2));
                objArchivoAportacion.setNumRegistros(rst.getInt(3));
                objElementoCargaInicial.setEstatus(rst.getInt(4));
                objArchivoAportacion.setFechaAplicacion(rst.getTimestamp(5).getTime());
                objArchivoAportacion.setIdGrupo(idGrupo);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return objElementoCargaInicial;
    }

    public void enviarSolicitudesAportacionAProcesamiento(int idGrupo, int idArchivo, long fechaAportacion) throws SQLException, RemoteException, NamingException {
        getConexion();
        try {
            stmt = conn.createStatement();

            ps = conn.prepareStatement("UPDATE FONDOS.ARCHIVOAPORTACION SET ESTATUS=?,FECHAAPLICACION=? WHERE IDGRUPO=? AND IDARCHIVO=?");
            ps.setInt(1, NegConstantes.SolicitudAportacion.ARCHIVO_EN_REVISION);
            ps.setTimestamp(2, new Timestamp(fechaAportacion));
            ps.setInt(3, idGrupo);
            ps.setLong(4, idArchivo);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

    public void rechazarSolicitudesAportacion(int idGrupo, int idArchivo) throws SQLException, RemoteException, NamingException {
        getConexion();
        try {
            stmt = conn.createStatement();

            ps = conn.prepareStatement("UPDATE FONDOS.ARCHIVOAPORTACION SET ESTATUS=? WHERE IDGRUPO=? AND IDARCHIVO=?");
            ps.setInt(1, NegConstantes.SolicitudAportacion.ARCHIVO_RECHAZADO);
            ps.setInt(2, idGrupo);
            ps.setLong(3, idArchivo);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

    public ArrayList traerArchivosParaRevisionDeSolicitudAportacion(int estatus) throws SQLException, RemoteException, NamingException {
     
         ArrayList  listaArchivosSolicitud = new ArrayList();
          
        
        getConexion();
        try {
          
            stmt = conn.createStatement();
           
            ps = conn.prepareStatement("SELECT IDARCHIVO, NOMBREARCHIVO, NUMREGISTROS, IDGRUPO, ESTATUS, FECHAAPLICACION "
                    + "FROM FONDOS.ARCHIVOAPORTACION WHERE ESTATUS=?");
            ps.setInt(1, estatus);
           
            rst = ps.executeQuery();
          
            while (rst.next()) {
              
               
               
                 ObjArchivoAportacion objArchivoAportacion = new ObjArchivoAportacion();
            
                objArchivoAportacion.setIdArchivo(rst.getInt(1));
                objArchivoAportacion.setNombreArchivo(rst.getString(2));
                objArchivoAportacion.setNumRegistros(rst.getInt(3));
                objArchivoAportacion.setIdGrupo(rst.getInt(4));
                objArchivoAportacion.setEstatus(rst.getInt(5));
                objArchivoAportacion.setFechaAplicacion(rst.getTimestamp(6).getTime());
             
                listaArchivosSolicitud.add(objArchivoAportacion);
              
            
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return listaArchivosSolicitud;
    }

    //NUEVO ELEMENTO PARA APORTACION ARCHIVO
    
    public void cambiarEstatusElementosCargaInicial(List elementosValidados, int idArchivo, int estatus) throws SQLException, RemoteException, NamingException {
        if (elementosValidados.size() <= 0) {
            return;
        }
        getConexion();
        try {
            int tamMaximoIN = 800;
            stmt = conn.createStatement();
            List  elementosAProcesar;
            do {
                if (elementosValidados.size() > tamMaximoIN) {
                    elementosAProcesar = elementosValidados.subList(0, tamMaximoIN);
                    elementosValidados = elementosValidados.subList(tamMaximoIN, elementosValidados.size());
                } else {
                    elementosAProcesar = elementosValidados;
                }

                StringBuffer in = new StringBuffer("UPDATE FONDOS.CARGA_INICIAL SET ESTATUS=? WHERE ID_ARCHIVO=? AND ID_PARTICIPANTE IN (");
                
                 for (int i = 0; i < elementosAProcesar.size(); i++) {
                ObjElementoCargaInicial objElementoCargaInicial = (ObjElementoCargaInicial) elementosAProcesar.get(i);
                  in.append("'").append(objElementoCargaInicial.getIdParticipante()).append("',");
             
                  
                }
                String sIn = in.substring(0, in.length() - 1) + ")";
              
                consultaSQL = sIn;               
                ps = conn.prepareStatement(consultaSQL);               
                ps.setInt(1, estatus);          
                ps.setInt(2, idArchivo);            
                ps.executeUpdate();
//                 ps.executeUpdate(); 

               
            } while (elementosValidados.size() > tamMaximoIN);
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {

            returnConexion(conn, ps, rst, stmt);

        }
      
    }
    
     public void cambiarEstatusArchivoAportacion(List elementosValidados, int idArchivo, int estatus) throws SQLException, RemoteException, NamingException {
       if (elementosValidados.size() <= 0) {  //MONEXCAMBIOS8 SE CAMBIÓ A IF =, ANTES ESTABA UN FOR QUE NO DEJABA CAMBIAR EL ESTATUS CUANDO ERA EL CASO 
            return;
        }
       
        getConexion();
        try {
            int tamMaximoIN = 800;
            stmt = conn.createStatement();
            List elementosAProcesar;
            do {
                if (elementosValidados.size() > tamMaximoIN) {
                    elementosAProcesar = elementosValidados.subList(0, tamMaximoIN);
                    elementosValidados = elementosValidados.subList(tamMaximoIN, elementosValidados.size());
                } else {
                    elementosAProcesar = elementosValidados;
                }
                String in = "UPDATE FONDOS.ARCHIVOAPORTACION SET ESTATUS=? WHERE IDARCHIVO=?";
             

                
                consultaSQL = in;

                ps = conn.prepareStatement(consultaSQL);
                ps.setInt(1, estatus);
                ps.setInt(2, idArchivo);
                ps.executeUpdate();
            } while (elementosValidados.size() > tamMaximoIN);
        } catch (SQLException e) {
            Logger.getLogger(MbdAportacion.class).error("Error Consulta cambiar estatus aportacion: " + consultaSQL, e);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }
    
    
    
    
     public ArrayList traerElementosParaRevisionDeCargaInicial(int idArchivo, int estatus) throws SQLException, RemoteException, NamingException {
        ArrayList listaElementosSolicitud = new ArrayList();
        getConexion();
        try {
            stmt = conn.createStatement();
            ps = conn.prepareStatement("SELECT TIPO_NOMINA, ID_PARTICIPANTE, NOMBRE_PARTICIPANTE, COMPANIA, SERVIDOR, AHORRO_MINIMO, AHORRO_EXCEDENTE, INT_AHORRO_MINIMO,\n"
                    + "INT_AHORRO_EXCEDENTE, INT_RECIBIDOS_PRESTAMOS, MONTO_PRESTAMO, INTERES_DE_PRESTAMO, NUM_PAGOS_FALTANTES, PAGO_CAPITAL, PAGO_INTERES,\n"
                    + "ID_ARCHIVO, ESTATUS, ESTADODEREGISTRO, OBSERVACIONES FROM FONDOS.CARGA_INICIAL WHERE ID_ARCHIVO=? AND ESTATUS=?");
            ps.setInt(1, idArchivo);
            ps.setInt(2, estatus);
           
            rst = ps.executeQuery();

            while (rst.next()) {
                ObjElementoCargaInicial objElementoCargaInicial = new ObjElementoCargaInicial();
                objElementoCargaInicial.setTipoNomina(rst.getString("TIPO_NOMINA"));
                objElementoCargaInicial.setIdParticipante(rst.getString("ID_PARTICIPANTE"));
                objElementoCargaInicial.setNombreParticipante(rst.getString("NOMBRE_PARTICIPANTE"));
                objElementoCargaInicial.setCompania(rst.getString("COMPANIA"));
                objElementoCargaInicial.setServidor(rst.getString("SERVIDOR"));
                objElementoCargaInicial.setAhorroMinimo(rst.getDouble("AHORRO_MINIMO"));
                objElementoCargaInicial.setAhorroExcedente(rst.getDouble("AHORRO_EXCEDENTE"));

                objElementoCargaInicial.setIntAhorroMinimo(rst.getDouble("INT_AHORRO_MINIMO"));
                objElementoCargaInicial.setIntAhorroExcedente(rst.getDouble("INT_AHORRO_EXCEDENTE"));
                objElementoCargaInicial.setIntRecibidosPrestamos(rst.getDouble("INT_RECIBIDOS_PRESTAMOS"));
                objElementoCargaInicial.setMontoPrestamo(rst.getDouble("MONTO_PRESTAMO"));
                objElementoCargaInicial.setInteresDePrestamo(rst.getDouble("INTERES_DE_PRESTAMO"));
                objElementoCargaInicial.setNumPagosFaltantes(rst.getInt("NUM_PAGOS_FALTANTES"));
                objElementoCargaInicial.setPagoCapital(rst.getDouble("PAGO_CAPITAL"));
                objElementoCargaInicial.setPagoInteres(rst.getInt("PAGO_INTERES"));
                objElementoCargaInicial.setIdArchivo(rst.getInt("ID_ARCHIVO"));
                objElementoCargaInicial.setEstatus(rst.getInt("ESTATUS"));
                objElementoCargaInicial.setEstadoDeRegistro(rst.getInt("ESTADODEREGISTRO"));
                objElementoCargaInicial.setObservaciones(rst.getString("OBSERVACIONES"));

                listaElementosSolicitud.add(objElementoCargaInicial);

            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return listaElementosSolicitud;
    }
     
      public ArrayList traerElementosParaRevisionDeSolicitudAportacion(int idArchivo, int estatus) throws SQLException, RemoteException, NamingException {
        ArrayList listaElementosSolicitud = new ArrayList();
        getConexion();
        try {

            stmt = conn.createStatement();
            ps = conn.prepareStatement("SELECT IDPARTICIPANTE, NOMBREPARTICIPANTE, RFC, REGION, SUCURSAL, TIPONOMINA, SUELDO, FECHAINGRESO, SPEI, "
                    + "APORTACIONPATRIMONIAL, APORTACIONORDINARIA, APORTACIONUNIVERSITARIA, APORTACIONEXTRAORDINARIA, IDARCHIVO, ESTATUS, NOMBRE_BANCO, OBSERVACIONES " //MODIFICACIONWL8 19/07/018
                    + "FROM FONDOS.VERIFICACIONAPORTACION WHERE IDARCHIVO=? AND ESTATUS=?");
            ps.setInt(1, idArchivo);
            ps.setInt(2, estatus);
            rst = ps.executeQuery();

            while (rst.next()) {
                 ObjElementoArchivoAportacion objElementoArchivoAportacion = new ObjElementoArchivoAportacion();

                objElementoArchivoAportacion.setIdParticipante(rst.getString("IDPARTICIPANTE"));
                objElementoArchivoAportacion.setNombreParticipante(rst.getString("NOMBREPARTICIPANTE"));
                objElementoArchivoAportacion.setRfc(rst.getString("RFC"));
                objElementoArchivoAportacion.setRegion(rst.getString("REGION"));
                objElementoArchivoAportacion.setSucursal(rst.getString("SUCURSAL"));
                objElementoArchivoAportacion.setTipoNomina(rst.getInt("TIPONOMINA"));

                objElementoArchivoAportacion.setSueldo(rst.getDouble("SUELDO"));
                objElementoArchivoAportacion.setFechaIngreso(rst.getTimestamp("FECHAINGRESO").getTime());
                objElementoArchivoAportacion.setSpei(rst.getLong("SPEI"));
                objElementoArchivoAportacion.setAportacionPatrimonial(rst.getDouble("APORTACIONPATRIMONIAL"));
                objElementoArchivoAportacion.setAportacionOrdinaria(rst.getDouble("APORTACIONORDINARIA"));
                objElementoArchivoAportacion.setAportacionUniversitaria(rst.getDouble("APORTACIONUNIVERSITARIA"));
                objElementoArchivoAportacion.setAportacionExtraordinaria(rst.getDouble("APORTACIONEXTRAORDINARIA"));
                objElementoArchivoAportacion.setIdArchivo(rst.getInt("IDARCHIVO"));
                objElementoArchivoAportacion.setEstatus(rst.getInt("ESTATUS"));
                objElementoArchivoAportacion.setBanco(rst.getString("NOMBRE_BANCO"));
                objElementoArchivoAportacion.setObservaciones(rst.getString("OBSERVACIONES"));
               
                listaElementosSolicitud.add(objElementoArchivoAportacion);
               
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return listaElementosSolicitud;
    }
     
    public void cambiarEstatusElementosAportacion(List elementosValidados, int idArchivo, int estatus) throws SQLException, RemoteException, NamingException {
        if (elementosValidados.size() <= 0) {
           return;
       }
      
        getConexion();
        try {
 int tamMaximoIN = 800;
            stmt = conn.createStatement();
            List  elementosAProcesar;
            do {
                if (elementosValidados.size() > tamMaximoIN) {
                    elementosAProcesar = elementosValidados.subList(0, tamMaximoIN);
                    elementosValidados = (List) elementosValidados.subList(tamMaximoIN, elementosValidados.size());
                } else {
                    elementosAProcesar = elementosValidados;
                }

               StringBuffer in = new StringBuffer("UPDATE FONDOS.VERIFICACIONAPORTACION SET ESTATUS=? WHERE IDARCHIVO=? AND IDPARTICIPANTE IN (");
               
                 for (int i = 0; i < elementosAProcesar.size(); i++) {
                      ObjElementoArchivoAportacion objElementoArchivoAportacion = (ObjElementoArchivoAportacion) elementosAProcesar.get(i);
                   in.append("'").append(objElementoArchivoAportacion.getIdParticipante()).append("',");
                }
             
                  
                
                String sIn = in.substring(0, in.length() - 1) + ")";
              
                consultaSQL = sIn;               
                ps = conn.prepareStatement(consultaSQL);               
                ps.setInt(1, estatus);          
                ps.setInt(2, idArchivo);            
                ps.executeUpdate();
             
            } while (elementosValidados.size() > tamMaximoIN);
        } catch (SQLException e) {
            e.printStackTrace();
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }
    
       public void cambiarEstatusElementosPagos(List elementosValidados, int idArchivo, int estatus) throws SQLException, RemoteException, NamingException {
        if (elementosValidados.size() <= 0) {
           return;
       }
      
        getConexion();
        try {
 int tamMaximoIN = 800;
            stmt = conn.createStatement();
            List  elementosAProcesar;
            do {
                if (elementosValidados.size() > tamMaximoIN) {
                    elementosAProcesar = elementosValidados.subList(0, tamMaximoIN);
                    elementosValidados = (List) elementosValidados.subList(tamMaximoIN, elementosValidados.size());
                } else {
                    elementosAProcesar = elementosValidados;
                }

               StringBuffer in = new StringBuffer("UPDATE FONDOS.VERIFICACION_PAGOS SET ESTATUS=? WHERE ID_ARCHIVO=? AND ID_PARTICIPANTE IN (");
               
                 for (int i = 0; i < elementosAProcesar.size(); i++) {
                      ObjElementoArchivoAportacion objElementoArchivoAportacion = (ObjElementoArchivoAportacion) elementosAProcesar.get(i);
                   in.append("'").append(objElementoArchivoAportacion.getIdParticipante()).append("',");
                }
             
                  
                
                String sIn = in.substring(0, in.length() - 1) + ")";
              
                consultaSQL = sIn;               
                ps = conn.prepareStatement(consultaSQL);               
                ps.setInt(1, estatus);          
                ps.setInt(2, idArchivo);            
                ps.executeUpdate();
             
            } while (elementosValidados.size() > tamMaximoIN);
        } catch (SQLException e) {
            e.printStackTrace();
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

     public void actualizarSolicitudesAportacion(int idGrupo, int idArchivo, int estatus) throws SQLException, RemoteException, NamingException {
        getConexion();
        try {
            stmt = conn.createStatement();
            ps = conn.prepareStatement("UPDATE FONDOS.ARCHIVOAPORTACION SET ESTATUS=? WHERE IDGRUPO=? AND IDARCHIVO=?");
            ps.setInt(1, estatus);
            ps.setInt(2, idGrupo);
            ps.setLong(3, idArchivo);
            
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

    //Método verificaReingresosPorSolicitud
    public ObjInsertaAportacion verificarReingresosPorSolicitud(int idGrupo, String plan, ArrayList elementosAportacion) throws SQLException, NamingException, RemoteException {
       
        ObjInsertaAportacion objInsertaAportacion = new ObjInsertaAportacion();
        long t1 = System.currentTimeMillis();
        getConexion();
        stmt = conn.createStatement();

        //En esta consulta eliminamos el segundo PS que solamente incluía el caso de que el participante estuviera liquidado y la comparación se hace durante la comparación
        ps = conn.prepareStatement("SELECT cuentas.idParticipante,cuentas.estatus FROM participantes,cuentas WHERE"
                + " participantes.idGrupo = ?"
                + " AND participantes.claveParticipante = ?"
                + " AND participantes.estadoDeRegistro = 1 "
                + " AND participantes.idParticipante = cuentas.idParticipante"
                + " AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312' OR cuentas.estatus='3') AND cuentas.plan = ?"
                + " AND cuentas.estadoDeRegistro = 1  order by cuentas.fechaIngreso desc");

        ArrayList reingresos;
        ArrayList normales;
        ArrayList nuevos;
        ArrayList beneficiarios;
        ArrayList conPrepago;
        HashMap resultado;

        ArrayList nuevosClasif;
        ArrayList normalesClasif;
        ArrayList reingresosClasif;
        try {
            reingresos = new ArrayList();
            normales = new ArrayList();
            nuevos = new ArrayList();
            beneficiarios = new ArrayList();
            conPrepago = new ArrayList(); //Selene 09-05-07
            resultado = new HashMap();

            nuevosClasif = new ArrayList();
            normalesClasif = new ArrayList();
            reingresosClasif = new ArrayList();

            ps.setInt(1, idGrupo);
            ps.setString(3, plan);

            long t2 = System.currentTimeMillis();
            
            t1 = t2;
            if (plan.equals("1") || plan.equals("3") || plan.equals("4")) {
                for (int i = 0; i < elementosAportacion.size(); i++) {
                    ObjElementoArchivoAportacion objElementoArhcivoAportacion = (ObjElementoArchivoAportacion) elementosAportacion.get(i);
//                    DatAportacionFA datAportacionFA = (DatAportacionFA) elementoAportacion.elementAt(i);
//                    DatClasificacionParticipante datClasificacionParticipante = (DatClasificacionParticipante) elementoClasificacion.elementAt(i);
                    ps.setString(2, objElementoArhcivoAportacion.getDatAportacionFA().getClave());
                    rst = ps.executeQuery();
                    if (rst.next()) {
                        int estatusCuenta = rst.getInt(2);
                        if (estatusCuenta == 3) {
                            reingresos.add(objElementoArhcivoAportacion.getDatAportacionFA());
                            reingresosClasif.add(objElementoArhcivoAportacion.getDatClasificacionParticipante());

                        } else {
                            normales.add(objElementoArhcivoAportacion.getDatAportacionFA());
                            normalesClasif.add(objElementoArhcivoAportacion.getDatClasificacionParticipante());
                        }
                    } else {
                        nuevos.add(objElementoArhcivoAportacion.getDatAportacionFA());
                        nuevosClasif.add(objElementoArhcivoAportacion.getDatClasificacionParticipante());
                    }
                    //Selene 09-05-07
                    if (objElementoArhcivoAportacion.getDatAportacionFA().getPrepago() != 0.0) {
                        conPrepago.add(objElementoArhcivoAportacion.getDatAportacionFA());
                    }

                }
            }
            objInsertaAportacion.setNormales(normales);
            objInsertaAportacion.setNuevos(nuevos);
            objInsertaAportacion.setReingresos(reingresos);
            objInsertaAportacion.setConPrepago(conPrepago);
            objInsertaAportacion.setNormalesClasif(normalesClasif);
            objInsertaAportacion.setNuevosClasif(nuevosClasif);
            objInsertaAportacion.setReingresosClasif(reingresosClasif);

            //Selene 09-05-07*/
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        // HashMap<String,ArrayList<ObjElementoArchivoAportacion>>
        return objInsertaAportacion;
    }

    public void aportarNormalBatch(int idGrupo, ObjInsertaAportacion objInsertaAportacion, java.util.Date fecha, String plan, String actualizarNombres, int idArchivo) throws SQLException, NamingException, RemoteException {

        PreparedStatement psInsertarParticipante = null;
        PreparedStatement ps2Clasif = null;
        PreparedStatement psUpdateClasif = null;
        PreparedStatement ps3 = null;
        PreparedStatement psInsertCuentas = null;
        PreparedStatement ps5 = null;
        PreparedStatement ps6 = null;
        PreparedStatement ps7 = null;
        PreparedStatement ps8 = null;
        PreparedStatement ps9 = null;
        PreparedStatement ps10 = null;
        PreparedStatement ps10a = null;
        PreparedStatement ps10b = null;
        PreparedStatement ps11 = null;
        PreparedStatement ps12 = null;
        PreparedStatement psBanco = null;
        Hashtable parametros = null;
         PreparedStatement psCambiarEstatusAportacionNormal = null;
          PreparedStatement psCambiarEstatusArchivoAportacion = null;

        ArrayList nuevos = objInsertaAportacion.getNuevos();
        ArrayList nuevosClasif = objInsertaAportacion.getNuevosClasif();
        ArrayList normalesClasif = objInsertaAportacion.getNormalesClasif();
        ArrayList reingresosClasif = objInsertaAportacion.getReingresosClasif();

        ArrayList reingresos = objInsertaAportacion.getReingresos();
        ArrayList normales = objInsertaAportacion.getNormales();
        Random ran = new Random();

        try {
          getConexion();
            parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            double apartadoFonac = 0.0;

            ps = conn.prepareStatement("SELECT cuentas.idCuenta FROM participantes,cuentas WHERE "
                    + " participantes.idGrupo = ? "
                    + " AND participantes.claveParticipante = ? "
                    + " AND participantes.estadoDeRegistro = 1 "
                    + " AND participantes.idParticipante = cuentas.idParticipante "
                    + " AND cuentas.plan = ? "
                    + " AND cuentas.estatus = 1 AND cuentas.estadoDeRegistro = 1");
            psInsertarParticipante = conn.prepareStatement("INSERT INTO participantes (idParticipante,idGrupo,claveParticipante,nombreParticipante,rfc,loginParticipante,passwordParticipante,fechaDeIngreso,idStatus,salarioBruto,salarioNeto,estadoDeRegistro,passwordOriginal,clabe,spei) VALUES('',?,?,?,?,?,?,?,1,?,?,1,?,?,?)");///*Cesar 270607*/
            ps2Clasif = conn.prepareStatement("INSERT INTO clasificacionParticipante (idParticipante,idGrupo,tipo,subTipo,descripcion,estadoDeRegistro) VALUES(?,?,?,?,?,1)");
            psUpdateClasif = conn.prepareStatement("update clasificacionParticipante set subtipo = ?, descripcion = ? where idParticipante = ? and idGrupo = ? and tipo = ?");
            if (plan.equals("2")) {
                ps3 = conn.prepareStatement("SELECT idParticipante FROM participantes WHERE idGrupo = ? AND rfc = ? AND estadoDeRegistro = 1 ORDER BY idParticipante DESC");
            } else {
                ps3 = conn.prepareStatement("SELECT idParticipante FROM participantes WHERE idGrupo = ? AND claveParticipante = ? AND fechaDeIngreso = " + fecha.getTime() + " AND estadoDeRegistro = 1 ORDER BY idParticipante DESC");
            }
            psInsertCuentas = conn.prepareStatement("INSERT INTO cuentas (idCuenta,idParticipante,fechaIngreso,estatus,plan,estadoDeRegistro) VALUES ('',?,?,?,?,1)");
            ps5 = conn.prepareStatement("SELECT idCuenta FROM cuentas WHERE idParticipante = ? AND plan = ? AND estatus = '1' AND estadoDeRegistro = 1");
            ps6 = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");
            ps7 = conn.prepareStatement("INSERT INTO digitosVerificadores (idCuenta, idParticipante, digito, estadoDeRegistro) VALUES(?,?,?,1)");
            ps8 = conn.prepareStatement("SELECT participantes.idParticipante,participantes.rfc FROM participantes,cuentas WHERE cuentas.idCuenta = ? AND cuentas.plan = ? AND cuentas.estadoDeRegistro = 1 AND participantes.idParticipante = cuentas.idParticipante AND participantes.idGrupo = ? AND participantes.estadoDeRegistro = 1");
            ps9 = conn.prepareStatement("UPDATE participantes SET rfc = ? WHERE participantes.idParticipante = ? AND participantes.idGrupo = ? AND participantes.estadoDeRegistro = 1");

            /*Para Cajas de Ahorro Flexibles*/
            ps10 = conn.prepareStatement("UPDATE participantes SET nombreParticipante = ?, rfc= ?, clabe = ?, spei = ? WHERE idGrupo = ? AND idParticipante = ? AND estadoDeRegistro = 1");
            /*Para otros Planes*/
            ps10a = conn.prepareStatement("UPDATE participantes SET nombreParticipante = ?, rfc= ? WHERE idGrupo = ? AND idParticipante = ? AND estadoDeRegistro = 1");
            ps10b = conn.prepareStatement("UPDATE participantes SET nombreParticipante = ? WHERE idGrupo = ? AND idParticipante = ? AND estadoDeRegistro = 1");
            ps11 = conn.prepareStatement("UPDATE participantes SET passwordOriginal = ? WHERE idGrupo = ? AND idParticipante = ? AND estadoDeRegistro = 1");
            ps12 = conn.prepareStatement("INSERT INTO informacionparticipantes (idparticipante,id_tipo,valor,estadoDeRegistro) VALUES (?,?,?,1)");
            psBanco = conn.prepareStatement("INSERT INTO informacionparticipantes (idparticipante,id_tipo,valor,estadoDeRegistro) VALUES (?,2,?,1)");
            psCambiarEstatusArchivoAportacion = conn.prepareStatement("UPDATE FONDOS.ARCHIVOAPORTACION SET ESTATUS=? WHERE IDGRUPO=? AND IDARCHIVO =?");
           psCambiarEstatusAportacionNormal = conn.prepareStatement("UPDATE FONDOS.VERIFICACIONAPORTACION  SET ESTATUS=? WHERE IDARCHIVO=?");
            ps.setInt(1, idGrupo);
            ps.setString(3, plan);
            psInsertarParticipante.setInt(1, idGrupo);
            ps3.setInt(1, idGrupo);
            psInsertCuentas.setInt(3, 1);
            psInsertCuentas.setString(4, plan);
            ps5.setString(2, plan);

            //EY Mancera Nuevo
            Hashtable informacionPensionadas = new Hashtable();
            sis.ejb.EjbParametrosCuentasRemote ejbParamCuentas = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas();
            sis.ejb.EjbBeneficiariosRemote ejbBeneficiarios = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios();
            sis.ejb.EjbCuentasRemote ejbCuentas = new sis.ejb.AccesoEJB().inicializaEjbCuentas();

            if (((String) parametros.get("40")).equals("10")) {
                informacionPensionadas = ejbParamCuentas.getParticipantesConBeneficiarios(idGrupo, 5, 1);
            }

            if (plan.equals("1") || plan.equals("3") || plan.equals("4")) {
                for (int i = 0; i < normales.size(); i++) {
                    DatAportacionFA datAportacionFA = (DatAportacionFA) normales.get(i);
                    int idCuenta = -1;
                    String rfc = null;

                    ps.setString(2, datAportacionFA.getClave());
                    rst = ps.executeQuery();
                    if (rst.next()) {
                        idCuenta = rst.getInt(1);
                    }

                    if (idCuenta > 0) {

                        int idParticipante2 = 0;
                        ps8.setInt(1, idCuenta);
                        ps8.setString(2, plan);
                        ps8.setInt(3, idGrupo);
                        rst = ps8.executeQuery();

                        if (rst.next()) {
                            idParticipante2 = rst.getInt(1);
                            rfc = rst.getString(2);
                        }
                        if (!(rfc.equals(datAportacionFA.getRfc()))) {
                            ps9.setString(1, datAportacionFA.getRfc());
                            ps9.setInt(2, idParticipante2);
                            ps9.setInt(3, idGrupo);
                            ps9.executeUpdate();
                        }

                        DatClasificacionParticipante datClasificacionParticipante = (DatClasificacionParticipante) normalesClasif.get(i);

                        if (!datClasificacionParticipante.getRegion().equals("0") | !datClasificacionParticipante.getSucursal().equals("0")) {//Faltan las otras cuatro regiones
                            actualizaClasificacion(psUpdateClasif, idParticipante2, idGrupo, datClasificacionParticipante);
                        }

                        //EY Mancera Nuevo - Normales
                        if (((String) parametros.get("40")).equals("10")) {
                            double descuentoPensionadas = 0;
                            if (informacionPensionadas.get("" + idParticipante2) != null) {
                                //Obtener Pensionadas
                                ArrayList listaObjPC = ejbParamCuentas.traerParametrosDeCuentaArrayList(idParticipante2, plan, "Pensionada");
                                for (int j = 0; j < listaObjPC.size(); j++) {
                                    int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(j)).getValor());
                                    ObjBeneficiario objBeneficiario = ejbBeneficiarios.traerBeneficiario(idBeneficiario);

                                    int idCuentaPensionada = ejbCuentas.obtieneIdCuenta(objBeneficiario.getDescripcion(), plan, idGrupo);

                                    if (idCuentaPensionada > 0) {
                                        descuentoPensionadas += objBeneficiario.getPorcentaje();

                                        //APORTACION DE LA EMPRESA
                                        if (datAportacionFA.getEmpresa() != 0.0) {
                                            insertaMovimiento(ps6, fecha.getTime() - 2, idCuentaPensionada, 1001, (datAportacionFA.getEmpresa() * (objBeneficiario.getPorcentaje() / 100)), 0);
                                        }
                                        //APORTACION DEL EMPLEADO
                                        if (datAportacionFA.getEmpleado() != 0.0) {
                                            insertaMovimiento(ps6, fecha.getTime() - 4, idCuentaPensionada, 1002, (datAportacionFA.getEmpleado() * (objBeneficiario.getPorcentaje() / 100)), 0);
                                        }
                                    }
                                }

                            }
                            //APORTACION DE LA EMPRESA
                            if (datAportacionFA.getEmpresa() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1001, (datAportacionFA.getEmpresa() * ((100 - descuentoPensionadas) / 100)), 0);
                            }
                            //APORTACION DEL EMPLEADO
                            if (datAportacionFA.getEmpleado() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1002, (datAportacionFA.getEmpleado() * ((100 - descuentoPensionadas) / 100)), 0);
                            }
                            //APORTACION VOLUNTARIA
                            if (datAportacionFA.getAdicional() != 0.0) {
                                if (((String) parametros.get("59")).equals("4")) {
                                    insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, (datAportacionFA.getAdicional() * (double) 5 / 6), 0);
                                    apartadoFonac += (datAportacionFA.getAdicional() * (double) 1 / 6);
                                } else {
                                    insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, datAportacionFA.getAdicional(), 0);
                                }
                            }

                            //APORTACION EXTRAORDINARIA
                            if (datAportacionFA.getExtraordinaria() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1026, datAportacionFA.getExtraordinaria(), 0);
                            }
                        } else {

                            //APORTACION DE LA EMPRESA
                            if (datAportacionFA.getEmpresa() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1001, datAportacionFA.getEmpresa(), 0);
                            }
                            //APORTACION DEL EMPLEADO
                            if (datAportacionFA.getEmpleado() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1002, datAportacionFA.getEmpleado(), 0);
                            }
                            //APORTACION VOLUNTARIA
                            if (datAportacionFA.getAdicional() != 0.0) {
                                if (((String) parametros.get("59")).equals("4")) {
                                    insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, (datAportacionFA.getAdicional() * (double) 5 / 6), 0);
                                    apartadoFonac += (datAportacionFA.getAdicional() * (double) 1 / 6);
                                } else {
                                    insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, datAportacionFA.getAdicional(), 0);
                                }
                            }

                            //APORTACION EXTRAORDINARIA
                            if (datAportacionFA.getExtraordinaria() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1026, datAportacionFA.getExtraordinaria(), 0);
                            }

                        }

                        if (actualizarNombres != null) {
                            if (((String) parametros.get("59")).equals("3") | ((String) parametros.get("59")).equals("6")) {
                                actualizarNombresParticipantes(ps10, idGrupo, idParticipante2, datAportacionFA.getNombre(), datAportacionFA.getRfc(), datAportacionFA.getNumeroDeCuenta(), datAportacionFA.getClaveSpei());
                            } else {
                                actualizarNombresParticipantes2(ps10a, idGrupo, idParticipante2, datAportacionFA.getNombre(), datAportacionFA.getRfc());
                            }
                        }

                        if (((String) parametros.get("185")).equals("Si")) {
                            actualizarPasswordOriginal(ps11, idGrupo, idParticipante2, datClasificacionParticipante.getRegion() + "." + datClasificacionParticipante.getSucursal() + "." + datClasificacionParticipante.getTipoNomina() + "." + datClasificacionParticipante.getTipoContrato() + "." + datClasificacionParticipante.getTipoParticipante() + "." + datClasificacionParticipante.getTipoPuesto() + ".");
                        }
                    }//Condición para garantizar que la cuenta tenga valor
                }
                for (int i = 0; i < nuevos.size(); i++) {
                    String consulta = "";
                    try {
                        DatAportacionFA datAportacionFA = (DatAportacionFA) nuevos.get(i);
                        DatClasificacionParticipante datClasificacionParticipante = (DatClasificacionParticipante) nuevosClasif.get(i);

                        int idParticipante = -1;
                        int idCuenta = -1;
                        consulta = "INSERT INTO participantes (idParticipante,idGrupo,claveParticipante,nombreParticipante,rfc,loginParticipante,passwordParticipante,fechaDeIngreso,salarioBruto,salarioNeto,passwordOriginal,estadoDeRegistro,clabe,spei) "
                                + "VALUES('', " + idGrupo + ",'" + datAportacionFA.getClave() + "','" + datAportacionFA.getNombre() + "','" + datAportacionFA.getRFC();
                        psInsertarParticipante.setString(2, datAportacionFA.getClave());
                        psInsertarParticipante.setString(3, datAportacionFA.getNombre());
                        psInsertarParticipante.setString(4, datAportacionFA.getRFC());

                        String nuevoPassword = NegPassword.generaPasswordParticipante();

                        if (((String) parametros.get("212")).equals("Si")) {
                            psInsertarParticipante.setString(5, datAportacionFA.getRFC());
                            psInsertarParticipante.setString(6, sis.neg.HerramientasStrings.eliminaCaracteresFecha(datAportacionFA.getCurp()));
                            consulta += "','" + datAportacionFA.getRFC() + "','" + sis.neg.HerramientasStrings.eliminaCaracteresFecha(datAportacionFA.getCurp()) + "',?,?,?,?,1,?,?)";
                        } else {
                            psInsertarParticipante.setString(5, NegLogin.generaLoginParticipante("" + ran.nextInt(10000), datAportacionFA.getNombre(), idGrupo));
                            psInsertarParticipante.setString(6, nuevoPassword);
                            consulta += "','" + NegLogin.generaLoginParticipante("" + ran.nextInt(10000), datAportacionFA.getNombre(), idGrupo) + "','" + nuevoPassword;
                        }

                        psInsertarParticipante.setLong(7, fecha.getTime());
                        psInsertarParticipante.setDouble(8, datAportacionFA.getSalarioBruto());
                        psInsertarParticipante.setDouble(9, datAportacionFA.getSalarioNeto());
                        consulta += "'," + fecha.getTime() + "," + datAportacionFA.getSalarioBruto() + "," + datAportacionFA.getSalarioNeto();

                        /*Aqui se guardara la Clasificacion*/
                        if (((String) parametros.get("185")).equals("Si")) {
                            psInsertarParticipante.setString(10, datClasificacionParticipante.getRegion() + "." + datClasificacionParticipante.getSucursal() + "." + datClasificacionParticipante.getTipoNomina() + "." + datClasificacionParticipante.getTipoContrato() + "." + datClasificacionParticipante.getTipoParticipante() + "." + datClasificacionParticipante.getTipoPuesto() + ".");
                            consulta += ",'" + datClasificacionParticipante.getRegion() + "." + datClasificacionParticipante.getSucursal() + "." + datClasificacionParticipante.getTipoNomina() + "." + datClasificacionParticipante.getTipoContrato() + "." + datClasificacionParticipante.getTipoParticipante() + "." + datClasificacionParticipante.getTipoPuesto() + ".'";
                        } else {
                            psInsertarParticipante.setString(10, nuevoPassword);
                            consulta += ",'" + nuevoPassword + "'";
                        }

                        psInsertarParticipante.setString(11, datAportacionFA.getNumeroDeCuenta());
                        psInsertarParticipante.setString(12, datAportacionFA.getClaveSpei());
                        consulta += ",1,1,'" + datAportacionFA.getNumeroDeCuenta() + "','" + datAportacionFA.getClaveSpei() + "')";
                        psInsertarParticipante.executeUpdate();

                        ps3.setString(2, datAportacionFA.getClave());

                        rst = ps3.executeQuery();
                        if (rst.next()) {
                            idParticipante = rst.getInt(1);
                        }
                        rst.close();

                        insertaClasificacion(ps2Clasif, idParticipante, idGrupo, datClasificacionParticipante);

                        psInsertCuentas.setInt(1, idParticipante);
                        psInsertCuentas.setLong(2, fecha.getTime());
                        psInsertCuentas.executeUpdate();

                        ps5.setInt(1, idParticipante);

                        rst = ps5.executeQuery();
                        if (rst.next()) {
                            idCuenta = rst.getInt(1);
                        }
                        rst.close();

                        if (((String) parametros.get("212")).equals("Si")) {
                            ps12.setInt(1, idParticipante);
                            ps12.setInt(2, 46);//Fecha de Nacimiento
                            ps12.setString(3, datAportacionFA.getCurp());
                            ps12.executeUpdate();
                        }

                        if (datAportacionFA.getBanco() != null && !datAportacionFA.getBanco().equals("")) {
                            psBanco.setInt(1, idParticipante);
                            psBanco.setString(2, datAportacionFA.getBanco());
                            psBanco.executeUpdate();
                        }

                        if ((plan.equals("3") & ((String) parametros.get("59")).equals("3")) | plan.equals("4")) {
                            //Se genera el digito verificador
                            DigitoVerificador digitoverificador = new DigitoVerificador();
                            ps7.setInt(1, idCuenta);
                            ps7.setInt(2, idParticipante);
                            String generador = "";
                            if (((String) parametros.get("75")).equals("idParticipante")) {
                                generador = String.valueOf(idParticipante);
                            }
                            if (((String) parametros.get("75")).equals("claveParticipante")) {
                                generador = String.valueOf(datAportacionFA.getClave());
                            }
                            String digito = digitoverificador.obtenReferenciaConDigito(generador);
                            ps7.setString(3, digito);
                            ps7.executeUpdate();
                        }

                        //EY Mancera Nuevo - Nuevos
                        if (((String) parametros.get("40")).equals("10")) {
                            double descuentoPensionadas = 0;
                            if (informacionPensionadas.get("" + idParticipante) != null) {
                                //Obtener Pensionadas
                                ArrayList listaObjPC = ejbParamCuentas.traerParametrosDeCuentaArrayList(idParticipante, plan, "Pensionada");
                                for (int j = 0; j < listaObjPC.size(); j++) {
                                    int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(j)).getValor());
                                    ObjBeneficiario objBeneficiario = ejbBeneficiarios.traerBeneficiario(idBeneficiario);

                                    int idCuentaPensionada = ejbCuentas.obtieneIdCuenta(objBeneficiario.getDescripcion(), plan, idGrupo);

                                    if (idCuentaPensionada > 0) {
                                        descuentoPensionadas += objBeneficiario.getPorcentaje();
                                        //APORTACION DE LA EMPRESA
                                        if (datAportacionFA.getEmpresa() != 0.0) {
                                            insertaMovimiento(ps6, fecha.getTime() - 2, idCuentaPensionada, 1001, (datAportacionFA.getEmpresa() * (objBeneficiario.getPorcentaje() / 100)), 0);
                                        }
                                        //APORTACION DEL EMPLEADO
                                        if (datAportacionFA.getEmpleado() != 0.0) {
                                            insertaMovimiento(ps6, fecha.getTime() - 4, idCuentaPensionada, 1002, (datAportacionFA.getEmpleado() * (objBeneficiario.getPorcentaje() / 100)), 0);
                                        }
                                    }
                                }

                            }

                            //APORTACION DE LA EMPRESA
                            if (datAportacionFA.getEmpresa() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1001, (datAportacionFA.getEmpresa() * ((100 - descuentoPensionadas) / 100)), 0);
                            }
                            //APORTACION DEL EMPLEADO
                            if (datAportacionFA.getEmpleado() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1002, (datAportacionFA.getEmpleado() * ((100 - descuentoPensionadas) / 100)), 0);
                            }
                            //APORTACION VOLUNTARIA
                            if (datAportacionFA.getAdicional() != 0.0) {
                                if (((String) parametros.get("59")).equals("4")) {
                                    insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, (datAportacionFA.getAdicional() * (double) 5 / 6), 0);
                                    apartadoFonac += (datAportacionFA.getAdicional() * (double) 1 / 6);
                                } else {
                                    insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, datAportacionFA.getAdicional(), 0);
                                }
                            }

                            //APORTACION EXTRAORDINARIA
                            if (datAportacionFA.getExtraordinaria() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1026, datAportacionFA.getExtraordinaria(), 0);
                            }

                        } else {

                            //APORTACION DE LA EMPRESA
                            if (datAportacionFA.getEmpresa() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1001, datAportacionFA.getEmpresa(), 0);
                            }
                            //APORTACION DEL EMPLEADO
                            if (datAportacionFA.getEmpleado() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1002, datAportacionFA.getEmpleado(), 0);
                            }
                            //APORTACION VOLUNTARIA
                            if (datAportacionFA.getAdicional() != 0.0) {
                                if (((String) parametros.get("59")).equals("4")) {
                                    insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, (datAportacionFA.getAdicional() * (double) 5 / 6), 0);
                                    apartadoFonac += (datAportacionFA.getAdicional() * (double) 1 / 6);
                                } else {
                                    insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, datAportacionFA.getAdicional(), 0);
                                }
                            }

                            //APORTACION EXTRAORDINARIA
                            if (datAportacionFA.getExtraordinaria() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1026, datAportacionFA.getExtraordinaria(), 0);
                            }

                        }

                        if (((String) parametros.get("59")).equals("4")) {
                            if (datAportacionFA.getInicial() != 0.0) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1026, datAportacionFA.getInicial(), 0);
                            }
                        }
                    } catch (SQLException e) {
                       
                        e.printStackTrace();
                    }
                }

                for (int i = 0; i < reingresos.size(); i++) {
                    DatAportacionFA datAportacionFA = (DatAportacionFA) reingresos.get(i);
                    int idParticipante = -1, idCuenta = -1;

                    DatClasificacionParticipante datClasificacionParticipante = (DatClasificacionParticipante) reingresosClasif.get(i);

                    String nuevoPassword = NegPassword.generaPasswordParticipante();

                    psInsertarParticipante.setString(2, datAportacionFA.getClave());
                    psInsertarParticipante.setString(3, datAportacionFA.getNombre());
                    psInsertarParticipante.setString(4, datAportacionFA.getRFC());

                    if (((String) parametros.get("212")).equals("Si")) {
                        psInsertarParticipante.setString(5, datAportacionFA.getRFC());
                        psInsertarParticipante.setString(6, sis.neg.HerramientasStrings.eliminaCaracteresFecha(datAportacionFA.getCurp()));
                    } else {
                        psInsertarParticipante.setString(5, NegLogin.generaLoginParticipante("" + ran.nextInt(10000), datAportacionFA.getNombre(), idGrupo));
                        psInsertarParticipante.setString(6, nuevoPassword);
                    }

                    psInsertarParticipante.setString(7, "" + fecha.getTime());
                    psInsertarParticipante.setString(8, "" + datAportacionFA.getSalarioBruto());//MODIFICACIONWL8 19/07/018
                    psInsertarParticipante.setString(9, "" + datAportacionFA.getSalarioNeto());//MODIFICACIONWL8 19/07/018

                    if (((String) parametros.get("185")).equals("Si")) {//Cambio. Llevar a WL12
                        psInsertarParticipante.setString(10, datClasificacionParticipante.getRegion() + "." + datClasificacionParticipante.getSucursal() + "." + datClasificacionParticipante.getTipoNomina() + "." + datClasificacionParticipante.getTipoContrato() + "." + datClasificacionParticipante.getTipoParticipante() + "." + datClasificacionParticipante.getTipoPuesto() + ".");
                    } else {
                        psInsertarParticipante.setString(10, nuevoPassword);
                    }

                    psInsertarParticipante.setString(11, datAportacionFA.getNumeroDeCuenta());//MODIFICACIONWL8 19/07/018
                    psInsertarParticipante.setString(12, datAportacionFA.getClaveSpei());//MODIFICACIONWL8 19/07/018
                    psInsertarParticipante.executeUpdate();

                    ps3.setString(2, datAportacionFA.getClave());
                    rst = ps3.executeQuery();
                    if (rst.next()) {
                        idParticipante = rst.getInt(1);
                    }

                    psInsertCuentas.setInt(1, idParticipante);
                    psInsertCuentas.setLong(2, fecha.getTime());
                    psInsertCuentas.executeUpdate();
                    ps5.setInt(1, idParticipante);

                    rst = ps5.executeQuery();
                    if (rst.next()) {
                        idCuenta = rst.getInt(1);
                    }

                    if (((String) parametros.get("212")).equals("Si")) {
                        ps12.setInt(1, idParticipante);
                        ps12.setInt(2, 46);//Fecha de Nacimiento
                        ps12.setString(3, datAportacionFA.getCurp());
                        ps12.executeUpdate();
                    }

                    if (datAportacionFA.getBanco() != null && !datAportacionFA.getBanco().equals("")) {
                        psBanco.setInt(1, idParticipante);
                        psBanco.setString(2, datAportacionFA.getBanco());
                        psBanco.executeUpdate();
                    }

                    insertaClasificacion(ps2Clasif, idParticipante, idGrupo, datClasificacionParticipante);

                    //EY Mancera Nuevo - Reingresos
                    if (((String) parametros.get("40")).equals("10")) {
                        double descuentoPensionadas = 0;
                        if (informacionPensionadas.get("" + idParticipante) != null) {
                            //Obtener Pensionadas
                            ArrayList listaObjPC = ejbParamCuentas.traerParametrosDeCuentaArrayList(idParticipante, plan, "Pensionada");
                            for (int j = 0; j < listaObjPC.size(); j++) {
                                int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(j)).getValor());
                                ObjBeneficiario objBeneficiario = ejbBeneficiarios.traerBeneficiario(idBeneficiario);

                                int idCuentaPensionada = ejbCuentas.obtieneIdCuenta(objBeneficiario.getDescripcion(), plan, idGrupo);

                                if (idCuentaPensionada > 0) {
                                    descuentoPensionadas += objBeneficiario.getPorcentaje();
                                    //APORTACION DE LA EMPRESA
                                    if (datAportacionFA.getEmpresa() != 0.0) {
                                        insertaMovimiento(ps6, fecha.getTime() - 2, idCuentaPensionada, 1001, (datAportacionFA.getEmpresa() * (objBeneficiario.getPorcentaje() / 100)), 0);
                                    }
                                    //APORTACION DEL EMPLEADO
                                    if (datAportacionFA.getEmpleado() != 0.0) {
                                        insertaMovimiento(ps6, fecha.getTime() - 4, idCuentaPensionada, 1002, (datAportacionFA.getEmpleado() * (objBeneficiario.getPorcentaje() / 100)), 0);
                                    }
                                }
                            }

                        }

                        //APORTACION DE LA EMPRESA
                        if (datAportacionFA.getEmpresa() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1001, (datAportacionFA.getEmpresa() * ((100 - descuentoPensionadas) / 100)), 0);
                        }
                        //APORTACION DEL EMPLEADO
                        if (datAportacionFA.getEmpleado() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1002, (datAportacionFA.getEmpleado() * ((100 - descuentoPensionadas) / 100)), 0);
                        }
                        //APORTACION VOLUNTARIA
                        if (datAportacionFA.getAdicional() != 0.0) {
                            if (((String) parametros.get("59")).equals("4")) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, (datAportacionFA.getAdicional() * (double) 5 / 6), 0);
                                apartadoFonac += (datAportacionFA.getAdicional() * (double) 1 / 6);
                            } else {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, datAportacionFA.getAdicional(), 0);
                            }
                        }

                        //APORTACION EXTRAORDINARIA
                        if (datAportacionFA.getExtraordinaria() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1026, datAportacionFA.getExtraordinaria(), 0);
                        }

                    } else {

                        //APORTACION DE LA EMPRESA
                        if (datAportacionFA.getEmpresa() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1001, datAportacionFA.getEmpresa(), 0);
                        }
                        //APORTACION DEL EMPLEADO
                        if (datAportacionFA.getEmpleado() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1002, datAportacionFA.getEmpleado(), 0);
                        }
                        //APORTACION VOLUNTARIA
                        if (datAportacionFA.getAdicional() != 0.0) {
                            if (((String) parametros.get("59")).equals("4")) {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, (datAportacionFA.getAdicional() * (double) 5 / 6), 0);
                                apartadoFonac += (datAportacionFA.getAdicional() * (double) 1 / 6);
                            } else {
                                insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1003, datAportacionFA.getAdicional(), 0);
                            }
                        }

                        //APORTACION EXTRAORDINARIA
                        if (datAportacionFA.getExtraordinaria() != 0.0) {
                            insertaMovimiento(ps6, fecha.getTime(), idCuenta, 1026, datAportacionFA.getExtraordinaria(), 0);
                        }

                    }

                }

                if (((String) parametros.get("59")).equals("4")) {
                    int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().buscaIdCuentaPorClave("999999999", idGrupo, "1");
                    new sis.ejb.AccesoEJB().inicializaEjbMovimientos().insertaMovimiento(fecha.getTime(), idCuenta, 1020, apartadoFonac, 0);
                }
psCambiarEstatusAportacionNormal.setInt(1, NegConstantes.SolicitudAportacion.ELEMENTO_APORTADO);
                       psCambiarEstatusAportacionNormal.setInt(2, idArchivo);
                       psCambiarEstatusAportacionNormal.executeUpdate();
                       psCambiarEstatusAportacionNormal.executeUpdate();
                        psCambiarEstatusAportacionNormal.executeBatch();
                        
                         psCambiarEstatusArchivoAportacion.setInt(1, NegConstantes.SolicitudAportacion.ARCHIVO_APORTADO);
                        psCambiarEstatusArchivoAportacion.setInt(2, idGrupo);
                        psCambiarEstatusArchivoAportacion.setInt(3, idArchivo);
                        psCambiarEstatusArchivoAportacion.executeUpdate();
                       
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, psInsertarParticipante, rst, stmt);
            returnConexion(conn, ps2Clasif, rst, stmt);
            returnConexion(conn, ps3, rst, stmt);
            returnConexion(conn, psInsertCuentas, rst, stmt);
            returnConexion(conn, ps5, rst, stmt);
            returnConexion(conn, ps6, rst, stmt);
            returnConexion(conn, ps7, rst, stmt);
            returnConexion(conn, ps8, rst, stmt);
            returnConexion(conn, ps9, rst, stmt);
            returnConexion(conn, ps10, rst, stmt);
            returnConexion(conn, ps10a, rst, stmt);
            returnConexion(conn, ps10b, rst, stmt);
            returnConexion(conn, ps11, rst, stmt);
            returnConexion(conn, ps12, rst, stmt);
             returnConexion(conn, psCambiarEstatusAportacionNormal, rst, stmt);
        }
    }

    //NUEVO METODO APORTAR NORMAL PARA LA FONDOS.CARGA_INICIAL*******
    
       public void aportarNormalCargaInicial(int idGrupo, int idArchivo, ArrayList arrElementoCargaInicial, java.util.Date fecha, String plan, String actualizarNombres) throws SQLException, NamingException, RemoteException {

        PreparedStatement psInsertarParticipanteCargaInicial = null;
        PreparedStatement ps2Clasif = null;
        PreparedStatement psObtenerParticipantes = null;
        PreparedStatement psInsertarCuenta = null;
        PreparedStatement psObtenerCuentas = null;
        PreparedStatement psInsertarMovimientos = null;
      PreparedStatement psInsertarDigitosVerificadores = null;
        PreparedStatement psInsertarPrestamo = null;
        PreparedStatement psSelectPrestamoInsertado = null;
        PreparedStatement psSelectRepetidos = null;
        PreparedStatement psCambiarEstatusCargaInicial = null;
        PreparedStatement psCambiarEstatusArchivoCargaInicial = null;

        Hashtable parametros = null;

        Random ran = new Random();
       try {
            getConexion();
            parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
           
            ps = conn.prepareStatement("SELECT cuentas.idCuenta FROM participantes,cuentas WHERE "
                    + " participantes.idGrupo = ? "
                    + " AND participantes.claveParticipante = ? "
                    + " AND participantes.estadoDeRegistro = 1 "
                    + " AND participantes.idParticipante = cuentas.idParticipante "
                    + " AND cuentas.plan = ? "
                    + " AND cuentas.estatus = 1 AND cuentas.estadoDeRegistro = 1");
           
            psInsertarParticipanteCargaInicial = conn.prepareStatement("INSERT INTO participantes (idParticipante,idGrupo,claveParticipante,nombreParticipante,rfc,loginParticipante,passwordParticipante,fechaDeIngreso,idStatus,salarioBruto,salarioNeto,estadoDeRegistro,passwordOriginal,clabe,spei) VALUES('',?,?,?,?,?,?,?,1,0,0,1,?,?,?)");///*Cesar 270607*/

            ps2Clasif = conn.prepareStatement("INSERT INTO clasificacionParticipante (idParticipante,idGrupo,tipo,subTipo,descripcion,estadoDeRegistro) VALUES(?,?,?,?,?,1)");

            if (plan.equals("2")) {
                psObtenerParticipantes = conn.prepareStatement("SELECT idParticipante FROM participantes WHERE idGrupo = ? AND rfc = ? AND estadoDeRegistro = 1 ORDER BY idParticipante DESC");
            } else {
                psObtenerParticipantes = conn.prepareStatement("SELECT idParticipante FROM participantes WHERE idGrupo = ? AND claveParticipante = ? AND fechaDeIngreso = " + fecha.getTime() + " AND estadoDeRegistro = 1 ORDER BY idParticipante DESC");
            }
            
            psInsertarCuenta = conn.prepareStatement("INSERT INTO cuentas (idCuenta,idParticipante,fechaIngreso,estatus,plan,estadoDeRegistro) VALUES ('',?,?,?,?,1)");
         
            psObtenerCuentas = conn.prepareStatement("SELECT idCuenta FROM cuentas WHERE idParticipante = ? AND plan = ? AND estatus = '1' AND estadoDeRegistro = 1");
           
            psInsertarMovimientos = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");
            
            psInsertarDigitosVerificadores = conn.prepareStatement("INSERT INTO digitosVerificadores (idCuenta, idParticipante, digito, estadoDeRegistro) VALUES(?,?,?,1)");
            
            psInsertarPrestamo = conn.prepareStatement("INSERT INTO prestamos(idCuenta,fecha,direccionCorreo,telefono,monto,tasa,comision,numeroDePagos,formaDeposito,estatus,tipo,estadoDeRegistro,FOLIO,TIPONOMINA,id,fechaAplicacion,ID_DESCRIPCION) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,null,?,?)");
          
            psSelectPrestamoInsertado = conn.prepareStatement("SELECT id FROM prestamos WHERE idCuenta = ? AND fecha = ? AND monto = ?");
            psSelectRepetidos = conn.prepareStatement("SELECT c.id_participante, COUNT(c.id_participante) FROM FONDOS.CARGA_INICIAL c, FONDOS.ARCHIVOAPORTACION a where c.id_archivo=a.idarchivo and a.idGrupo=? GROUP BY c.id_participante HAVING COUNT(c.id_participante) > 1");
            
            
            psCambiarEstatusArchivoCargaInicial = conn.prepareStatement("UPDATE FONDOS.ARCHIVOAPORTACION SET ESTATUS=? WHERE IDGRUPO=? AND IDARCHIVO =?");
          
            psCambiarEstatusCargaInicial = conn.prepareStatement("UPDATE FONDOS.CARGA_INICIAL SET ESTATUS=? WHERE ID_ARCHIVO=?");
            
            ps.setInt(1, idGrupo);
            ps.setString(3, plan);
            psInsertarParticipanteCargaInicial.setInt(1, idGrupo);
            psObtenerParticipantes.setInt(1, idGrupo);
            psInsertarCuenta.setInt(3, 1);
            psInsertarCuenta.setString(4, plan);
            psObtenerCuentas.setString(2, plan);
         
            if (plan.equals("1") || plan.equals("3") || plan.equals("4")) {
               
                 for (int i = 0; i< arrElementoCargaInicial.size(); i++) {
                     
                      ObjElementoCargaInicial objElementoCargaInicial = (ObjElementoCargaInicial) arrElementoCargaInicial.get(i);
//                    String consulta = "";
                    try {
                       
              //                        int salarioBruto = 0;
//                        int salarioNeto = 0;
//                        String spei = "0";
//                                String clabe = "0";
                        int idParticipante = -1;
                        int idCuenta = -1;
//                        consulta = "INSERT INTO participantes (idGrupo,claveParticipante,nombreParticipante,rfc,loginParticipante,passwordParticipante,fechaDeIngreso,idstatus,salarioBruto,salarioNeto,estadoDeRegistro,passwordOriginal,clabe,spei) "
//                                + "VALUES(" + idGrupo + ",'" + objElementoCargaInicial.getIdParticipante() + "','" + objElementoCargaInicial.getNombreParticipante() + "','" + objElementoCargaInicial.getIdParticipante();

                        psInsertarParticipanteCargaInicial.setString(2, objElementoCargaInicial.getIdParticipante());
                        
                        psInsertarParticipanteCargaInicial.setString(3, objElementoCargaInicial.getNombreParticipante());
                        
                        psInsertarParticipanteCargaInicial.setString(4, objElementoCargaInicial.getIdParticipante());//Revisar de dónde se obtendrá, porque el RFC no viene en la tabla
                        
                        String nuevoPassword = NegPassword.generaPasswordParticipante();

                        if (((String) parametros.get("212")).equals("Si")) {
                            psInsertarParticipanteCargaInicial.setString(5, objElementoCargaInicial.getIdParticipante());//Revisar de dónde se obtendrá, porque el RFC no viene en la tabla
//                            consulta += "','" + objElementoCargaInicial.getIdParticipante() + "',";
                        } else {
                            psInsertarParticipanteCargaInicial.setString(5, NegLogin.generaLoginParticipante("" + ran.nextInt(10000), objElementoCargaInicial.getNombreParticipante(), idGrupo));

                        }
                       
//                            consulta += "','" + objElementoCargaInicial.getIdParticipante() + "',";
                        psInsertarParticipanteCargaInicial.setString(6, nuevoPassword);
//                            consulta += "'" + nuevoPassword + "'" + " ,";
                        psInsertarParticipanteCargaInicial.setLong(7, fecha.getTime());
//                        psInsertarParticipanteCargaInicial.setDouble(8, 0); //El layout no incluye el sueldo
//                        psInsertarParticipanteCargaInicial.setDouble(9, 0); //El layout no incluye el sueldo

//                        consulta += fecha.getTime() + "," + 1 + "," + 0 + "," + 0 + "," + 1;

                        /*Aqui se guardara la Clasificacion*/
                        if (((String) parametros.get("185")).equals("Si")) {
                            psInsertarParticipanteCargaInicial.setString(8, objElementoCargaInicial.getCompania() + "." + objElementoCargaInicial.getServidor() + "." + objElementoCargaInicial.getTipoNomina() + "." + 0 + "." + 0 + "." + 0 + ".");
//                            consulta += ",'" + objElementoCargaInicial.getCompania() + "." + objElementoCargaInicial.getServidor() + "." + objElementoCargaInicial.getTipoNomina() + "." + 0 + "." + 0 + "." + 0 + ".'";
                        } else {
                            psInsertarParticipanteCargaInicial.setString(8, nuevoPassword);
//                            consulta += ",'" + nuevoPassword + "'";
                        }

                        psInsertarParticipanteCargaInicial.setString(9, "0");//El layout no incluye el numero de cuenta
                        
                        psInsertarParticipanteCargaInicial.setString(10, "0");//El layout no incluye clave SPEI
//                        consulta += ",'0','0')";
                        psInsertarParticipanteCargaInicial.executeUpdate();

                        psObtenerParticipantes.setString(2, objElementoCargaInicial.getIdParticipante());
                        rst = psObtenerParticipantes.executeQuery();
                        if (rst.next()) {
                            idParticipante = rst.getInt(1);
                        }
                        rst.close();

                        insertaClasificacionCargaInicial(ps2Clasif, idParticipante, idGrupo, objElementoCargaInicial);

                        psInsertarCuenta.setInt(1, idParticipante);
                        psInsertarCuenta.setLong(2, fecha.getTime());
                        psInsertarCuenta.executeUpdate();

                        psObtenerCuentas.setInt(1, idParticipante);

                        rst = psObtenerCuentas.executeQuery();
                        if (rst.next()) {
                            idCuenta = rst.getInt(1);
                        }
                        rst.close();

                        //Se genera el digito verificador
//                        if ((plan.equals("3") & ((String) parametros.get("59")).equals("3")) | plan.equals("4")) {
//                            DigitoVerificador digitoverificador = new DigitoVerificador();
//                            psInsertarDigitosVerificadores.setInt(1, idCuenta);
//                            psInsertarDigitosVerificadores.setInt(2, idParticipante);
//                            String generador = "";
//                            if (((String) parametros.get("75")).equals("idParticipante")) {
//                                generador = String.valueOf(idParticipante);
//                            }
//                            if (((String) parametros.get("75")).equals("claveParticipante")) {
//                                generador = String.valueOf(objElementoCargaInicial.getIdParticipante());
//                            }
//                            String digito = digitoverificador.obtenReferenciaConDigito(generador);
//                            psInsertarDigitosVerificadores.setString(3, digito);
//                            psInsertarDigitosVerificadores.executeUpdate();
//                        }
//                        
                        // Insertar el movimiento relacionado con AHORRO_MINIMO (Aportacion Empleado)
                          if (objElementoCargaInicial.getAhorroMinimo() != 0.0) {
                            
                            insertaMovimiento(psInsertarMovimientos, fecha.getTime(), idCuenta, 1002, objElementoCargaInicial.getAhorroMinimo(), 0);
                        }

                        // Insertar el movimiento relacionado con AHORRO_EXCEDENTE (Aportacion Extraordinaria)
                        if (objElementoCargaInicial.getAhorroExcedente() != 0.0) {
                             
                            insertaMovimiento(psInsertarMovimientos, fecha.getTime(), idCuenta, 1026, objElementoCargaInicial.getAhorroExcedente(), 0);
                        }

                        // Insertar el movimiento relacionado con INT_AHORRO_MINIMO (Interés Aportacion Empleado)
                        if (objElementoCargaInicial.getIntAhorroMinimo() != 0.0) {
                            
                            insertaMovimiento(psInsertarMovimientos, fecha.getTime(), idCuenta, 1005, objElementoCargaInicial.getIntAhorroMinimo(), 0);
                        }

                        // Insertar el movimiento relacionado con INT_AHORRO_EXEDENTE  (Aportacion extraordinaria)
                        if (objElementoCargaInicial.getIntAhorroExcedente() != 0.0) {
                             
                            insertaMovimiento(psInsertarMovimientos, fecha.getTime(), idCuenta, 1027, objElementoCargaInicial.getIntAhorroExcedente(), 0);
                        }

                        // Los movimientos relacionados con préstamos sólamente se insertarán en caso de que haya monto de préstamo
                        if (objElementoCargaInicial.getMontoPrestamo() != 0.0) {
                            
                            //Insertar el prestamo en la tabla de préstamos y obtener el id del prestamo para agregarlo como saldo en los siguientes movimientos
                            int idPrestamo = insertaPrestamo(psInsertarPrestamo, psSelectPrestamoInsertado, fecha.getTime(), idCuenta, 1007, objElementoCargaInicial, idGrupo);
                            
                            // Insertar el movimiento relacionado con MONTO_PRESTAMO
                            insertaMovimiento(psInsertarMovimientos, fecha.getTime(), idCuenta, 1007, objElementoCargaInicial.getMontoPrestamo(), idPrestamo);

                            // Insertar el movimiento relacionado con INTERES_DE_PRESTAMO
                            if (objElementoCargaInicial.getInteresDePrestamo() != 0.0) {
                                
                                insertaMovimiento(psInsertarMovimientos, fecha.getTime(), idCuenta, 1008, objElementoCargaInicial.getInteresDePrestamo(), idPrestamo);
                            }

                            // Insertar el movimiento relacionado con PAGO_CAPITAL
                            if (objElementoCargaInicial.getPagoCapital() != 0.0) {
                                 
                                insertaMovimiento(psInsertarMovimientos, fecha.getTime(), idCuenta, 1018, objElementoCargaInicial.getPagoCapital(), idPrestamo);
                            }

                            // Insertar el movimiento relacionado con PAGO_INTERES
                            if (objElementoCargaInicial.getPagoInteres() != 0.0) {
                           
                                insertaMovimiento(psInsertarMovimientos, fecha.getTime(), idCuenta, 1019, objElementoCargaInicial.getPagoInteres(), idPrestamo);
                            }

                            // TODO: Insertar el movimiento relacionado con NUM_PAGOS_FALTANTES
                            if (objElementoCargaInicial.getNumPagosFaltantes() != 0) {
                       
                               // insertaMovimiento(psInsertarMovimientos, fecha.getTime(), idCuenta, 1001, objElementoCargaInicial.getNumPagosFaltantes(), idPrestamo);
                            }
                        }
                        // Insertar el movimiento relacionado con INT_RECIBIDOS_PRESTAMOS 
                        // Pueden insertarse intereses recibidos por préstamo a pesar de que no haya préstamo, porque son los intereses recibidos de otros préstamos.
                        if (objElementoCargaInicial.getIntRecibidosPrestamos() != 0.0) {         
                            insertaMovimiento(psInsertarMovimientos, fecha.getTime(), idCuenta, 1022, objElementoCargaInicial.getIntRecibidosPrestamos(), 0);
                        }

                    } catch (SQLException e) {
                       
                        e.printStackTrace();
                        throw e;
                    }
                }// Fin del ciclo de inserción de nuevos elementos.
            
                  psCambiarEstatusCargaInicial.setInt(1, NegConstantes.SolicitudAportacion.ELEMENTO_APORTADO);
                        psCambiarEstatusCargaInicial.setInt(2, idArchivo);
                        psCambiarEstatusCargaInicial.executeUpdate();
                   
                        psCambiarEstatusArchivoCargaInicial.setInt(1, NegConstantes.SolicitudAportacion.ARCHIVO_APORTADO);
                        psCambiarEstatusArchivoCargaInicial.setInt(2, idGrupo);
                        psCambiarEstatusArchivoCargaInicial.setInt(3, idArchivo);
                        psCambiarEstatusArchivoCargaInicial.executeUpdate();
                
                //Cambiando el estatus a todos los elementos pendientes de aportar
                psCambiarEstatusCargaInicial.executeBatch();

            }
        } catch (SQLException e) {         
              e.printStackTrace();
            
        } finally {
          returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, psInsertarParticipanteCargaInicial, rst, stmt);
            returnConexion(conn, ps2Clasif, rst, stmt);
            returnConexion(conn, psObtenerParticipantes, rst, stmt);
            returnConexion(conn, psInsertarCuenta, rst, stmt);
            returnConexion(conn, psObtenerCuentas, rst, stmt);
            returnConexion(conn, psInsertarMovimientos, rst, stmt);
            returnConexion(conn, psInsertarDigitosVerificadores, rst, stmt);
            returnConexion(conn, psInsertarPrestamo, rst, stmt);
            returnConexion(conn, psSelectPrestamoInsertado, rst, stmt);
            returnConexion(conn, psSelectRepetidos, rst, stmt);
            returnConexion(conn, psCambiarEstatusCargaInicial, rst, stmt);
            returnConexion(conn, psCambiarEstatusArchivoCargaInicial, rst, stmt);
        }
    }
    
    public ObjArchivoAportacion sumaTotalArchivoAportacion(int idArchivo) throws SQLException, RemoteException, NamingException {
        ObjArchivoAportacion objArchivoAportacion = new ObjArchivoAportacion();
        objArchivoAportacion.setTipoArchivo(NegConstantes.SolicitudAportacion.TIPO_ARCHIVO_DESCONOCIDO);
        getConexion();
        stmt = conn.createStatement();

        try {
            boolean actualizar = false;
            //MODIFICACIONWL8 27/08/2018
            ps = conn.prepareStatement("SELECT TIPOARCHIVO,SALDOTOTAL FROM FONDOS.ARCHIVOAPORTACION WHERE IDARCHIVO = ?");
            ps.setInt(1, idArchivo);
            rst = ps.executeQuery();
            if (rst.next()) {
                objArchivoAportacion.setTipoArchivo(rst.getInt(1));
                objArchivoAportacion.setSumaTotal(rst.getDouble(2));
                if (objArchivoAportacion.getTipoArchivo() <= 0 && objArchivoAportacion.getSumaTotal() == 0) {
                    actualizar = true;
                }
            } else {
                actualizar = true;
            }

            if (objArchivoAportacion.getTipoArchivo() == NegConstantes.SolicitudAportacion.TIPO_ARCHIVO_DESCONOCIDO) {
                ps = conn.prepareStatement("SELECT count(*) FROM FONDOS.VERIFICACIONAPORTACION WHERE IDARCHIVO = ?");
                ps.setInt(1, idArchivo);

                rst = ps.executeQuery();
                if (rst.next()) {
                    int cuenta = rst.getInt(1);
                    if (cuenta > 0) {
                        objArchivoAportacion.setTipoArchivo(NegConstantes.SolicitudAportacion.TIPO_ARCHIVO_SOLICITUD_APORTACION);
                    }
                }
            }

            if (objArchivoAportacion.getTipoArchivo() == NegConstantes.SolicitudAportacion.TIPO_ARCHIVO_DESCONOCIDO) {
                ps = conn.prepareStatement("SELECT count(*) FROM FONDOS.CARGA_INICIAL WHERE ID_ARCHIVO = ?");
                ps.setInt(1, idArchivo);

                rst = ps.executeQuery();
                if (rst.next()) {
                    int cuenta = rst.getInt(1);
                    if (cuenta > 0) {
                        objArchivoAportacion.setTipoArchivo(NegConstantes.SolicitudAportacion.TIPO_ARCHIVO_CARGA_INICIAL);
                    }
                }
            }

            if (objArchivoAportacion.getTipoArchivo() == NegConstantes.SolicitudAportacion.TIPO_ARCHIVO_DESCONOCIDO) {
                ps = conn.prepareStatement("SELECT count(*) FROM FONDOS.VERIFICACION_PAGOS WHERE ID_ARCHIVO = ?"); //MONEXCAMBIOS8 IDARCHIVO ES CORRECTO, ESTABA CON ID_RCHIVO
                ps.setInt(1, idArchivo);

                rst = ps.executeQuery();
                if (rst.next()) {
                    int cuenta = rst.getInt(1);
                    if (cuenta > 0) {
                        objArchivoAportacion.setTipoArchivo(NegConstantes.SolicitudAportacion.TIPO_ARCHIVO_PAGOS);
                    }
                }
            }

            //MODIFICACIONWL8 27/08/2018
            // Si ya tiene suma no es necesario que vuelva a calcularla
            if (objArchivoAportacion.getSumaTotal() == 0) {
                if (objArchivoAportacion.getTipoArchivo() == NegConstantes.SolicitudAportacion.TIPO_ARCHIVO_SOLICITUD_APORTACION) {
                    ps = conn.prepareStatement("SELECT SUM(APORTACIONPATRIMONIAL+APORTACIONORDINARIA+APORTACIONUNIVERSITARIA+APORTACIONEXTRAORDINARIA) FROM FONDOS.VERIFICACIONAPORTACION WHERE IDARCHIVO = ?");
                    ps.setInt(1, idArchivo);

                    rst = ps.executeQuery();
                    if (rst.next()) {
                        objArchivoAportacion.setSumaTotal(rst.getDouble(1));
                    }
                } else if (objArchivoAportacion.getTipoArchivo() == NegConstantes.SolicitudAportacion.TIPO_ARCHIVO_CARGA_INICIAL) {
                    ps = conn.prepareStatement("SELECT SUM(AHORRO_MINIMO+AHORRO_EXCEDENTE+INT_AHORRO_MINIMO+INT_AHORRO_EXCEDENTE+INT_RECIBIDOS_PRESTAMOS+MONTO_PRESTAMO+INTERES_DE_PRESTAMO+NUM_PAGOS_FALTANTES+PAGO_CAPITAL+PAGO_INTERES)  FROM FONDOS.CARGA_INICIAL WHERE ID_ARCHIVO = ?");
                    ps.setInt(1, idArchivo);

                    rst = ps.executeQuery();
                    if (rst.next()) {
                        objArchivoAportacion.setSumaTotal(rst.getDouble(1));
                    }
                } else if (objArchivoAportacion.getTipoArchivo() == NegConstantes.SolicitudAportacion.TIPO_ARCHIVO_PAGOS) {
                    ps = conn.prepareStatement("SELECT SUM(PAGO_CAPITAL+PAGO_INTERES) FROM FONDOS.VERIFICACION_PAGOS WHERE ID_ARCHIVO = ?");
                    ps.setInt(1, idArchivo);

                    rst = ps.executeQuery();
                    if (rst.next()) {
                        objArchivoAportacion.setSumaTotal(rst.getDouble(1));
                    }
                }
            }

            if (actualizar) {
                ps = conn.prepareStatement("UPDATE FONDOS.ARCHIVOAPORTACION SET TIPOARCHIVO=?,SALDOTOTAL=? WHERE IDARCHIVO=?");
                ps.setInt(1, objArchivoAportacion.getTipoArchivo());
                ps.setDouble(2, objArchivoAportacion.getSumaTotal());
            }

        } catch (SQLException sqle) {
            sqle.printStackTrace();
            throw sqle;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return objArchivoAportacion;

    }

   void insertaClasificacionCargaInicial(PreparedStatement ps2Clasif, int idParticipante, int idGrupo, ObjElementoCargaInicial objElementoCargaInicial) throws SQLException {
        //Esto es nuevo para meter los datos nuevos del layout de aportaciones

        ps2Clasif.setInt(1, idParticipante);
        ps2Clasif.setInt(2, idGrupo);
        ps2Clasif.setInt(3, 1);
        ps2Clasif.setInt(4, 0);
        ps2Clasif.setString(5, objElementoCargaInicial.getCompania());
        ps2Clasif.execute(); //Region

        ps2Clasif.setInt(1, idParticipante);
        ps2Clasif.setInt(2, idGrupo);
        ps2Clasif.setInt(3, 2);
        ps2Clasif.setInt(4, 0);
        ps2Clasif.setString(5, objElementoCargaInicial.getServidor());
        ps2Clasif.execute(); //Sucursal

        ps2Clasif.setInt(1, idParticipante);
        ps2Clasif.setInt(2, idGrupo);
        ps2Clasif.setInt(3, 3);
        ps2Clasif.setInt(4, Integer.parseInt(objElementoCargaInicial.getTipoNomina()));
        ps2Clasif.setString(5, objElementoCargaInicial.getTipoNomina());
        ps2Clasif.execute(); //nomina
    }
   
  private int insertaPrestamo(PreparedStatement psInsertarPrestamo, PreparedStatement psSelectPrestamoInsertado, long fechaPrestamo, int idCuenta, int i, ObjElementoCargaInicial objElementoCargaInicial, int idGrupo) throws SQLException {
        int idPrestamo = 0;

        psInsertarPrestamo.setInt(1, idCuenta);
        psInsertarPrestamo.setLong(2, fechaPrestamo);
        psInsertarPrestamo.setString(3, "");//Correo
        psInsertarPrestamo.setString(4, "");//Telefono
        psInsertarPrestamo.setDouble(5, objElementoCargaInicial.getMontoPrestamo());
        psInsertarPrestamo.setDouble(6, 2);//Tasa
        psInsertarPrestamo.setDouble(7, 0);//Comision
        psInsertarPrestamo.setInt(8, objElementoCargaInicial.getNumPagosFaltantes());//Numero de pagos restantes
        psInsertarPrestamo.setString(9, "CARGA INICIAL GRUPO " + idGrupo);
        psInsertarPrestamo.setInt(10, 2);//Estatus
        psInsertarPrestamo.setInt(11, 3);//Tipo
        psInsertarPrestamo.setInt(12, 1);//Estado de registro
        psInsertarPrestamo.setInt(13, 0);//No necesita folio puesto que no es una solicitud
        psInsertarPrestamo.setInt(14, -1);//Tipo de nomina
        psInsertarPrestamo.setLong(15, fechaPrestamo);//Fecha de aplicacion
        psInsertarPrestamo.setInt(16, 0);//id_descripcion
        psInsertarPrestamo.executeUpdate();

        psSelectPrestamoInsertado.setInt(1, idCuenta);
        psSelectPrestamoInsertado.setLong(2, fechaPrestamo);
        psSelectPrestamoInsertado.setDouble(3, objElementoCargaInicial.getMontoPrestamo());
        rst = psSelectPrestamoInsertado.executeQuery();
        if (rst.next()) {
            idPrestamo = rst.getInt(1);
        }
        return idPrestamo;
    }

     public ArrayList consultaRepetidosCargaInicial(int idArchivo, int idGrupo) throws SQLException, RemoteException, NamingException {
        
        ArrayList arrayRepetidos = new ArrayList();
      
        getConexion();
        try {
         
            stmt = conn.createStatement();
            ps = conn.prepareStatement("SELECT c.id_participante, COUNT(c.id_participante) FROM FONDOS.CARGA_INICIAL c, FONDOS.ARCHIVOAPORTACION a where c.id_archivo=a.idArchivo and c.id_archivo=? and a.idGrupo=? GROUP BY c.id_participante HAVING COUNT(c.id_participante) > 1");

            ps.setInt(1, idArchivo);
            ps.setInt(2, idGrupo);
          
            rst = ps.executeQuery();
            
            while(rst.next()){
               
//                 for (int i = 0; i< arrayRepetidos.size(); i++) {
                     ObjElementoCargaInicial objElementoCargaInicial = new ObjElementoCargaInicial();
//                 ObjElementoCargaInicial objElementoCargaInicial = (ObjElementoCargaInicial) arrayRepetidos.get(i);
                objElementoCargaInicial.setIdParticipante(rst.getString(1));
                arrayRepetidos.add(objElementoCargaInicial);
               
            }

//            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
           
        }

        return arrayRepetidos;
         

    }

    public ArrayList consultaRepetidosCargaInicialYParticipantes(int idGrupo, int idArchivo) throws SQLException, RemoteException, NamingException {
        
        
        ArrayList arrayRepetidos = new ArrayList();
      

        getConexion();
        try {
            stmt = conn.createStatement();
            ps = conn.prepareStatement("SELECT c.id_participante from FONDOS.CARGA_INICIAL c JOIN FONDOS.PARTICIPANTES p ON c.ID_PARTICIPANTE = p.CLAVEPARTICIPANTE AND p.IDGRUPO = ? and c.ID_ARCHIVO=?");

            ps.setInt(1, idGrupo);
            ps.setInt(2, idArchivo);

            rst = ps.executeQuery();
            while(rst.next()){
//                  for (int i = 0; i< arrayRepetidos.size(); i++) {
//                 ObjElementoCargaInicial objElementoCargaInicial = (ObjElementoCargaInicial) arrayRepetidos.get(i);
                  
             ObjElementoCargaInicial objElementoCargaInicial = new ObjElementoCargaInicial();
                objElementoCargaInicial.setIdParticipante(rst.getString(1));
                arrayRepetidos.add(objElementoCargaInicial);
            }

//            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }

        return arrayRepetidos;


    }
    
        public String cambiarObservacionesCargaInicial(String observaciones, int idArchivo) throws SQLException, RemoteException, NamingException {


        getConexion();
        try {
            stmt = conn.createStatement();
            ps = conn.prepareStatement("UPDATE FONDOS.CARGA_INICIAL SET OBSERVACIONES=? WHERE ID_ARCHIVO=?");

            ps.setString(1, observaciones);
            ps.setInt(2, idArchivo);

            ps.executeUpdate();


        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return observaciones;
    }
    
      public int cambiarEstatusYObservacionesCargaInicial(String observaciones, int estatus, int idArchivo, ArrayList elementos) throws SQLException, RemoteException, NamingException {
        int numElementosModificados = 0;
        getConexion();
        try {
            stmt = conn.createStatement();

            //Cambiando las observaciones para 
            ps = conn.prepareStatement("UPDATE FONDOS.CARGA_INICIAL SET ESTATUS=?, OBSERVACIONES=? WHERE ID_ARCHIVO=? AND ID_PARTICIPANTE=?");
            ps.setInt(1, estatus);
            ps.setString(2, observaciones);
            ps.setInt(3, idArchivo);
            for (int i = 0; i< elementos.size(); i++) {
                ObjElementoCargaInicial objElementoCargaInicial = (ObjElementoCargaInicial) elementos.get(i);
                ps.setString(4, objElementoCargaInicial.getIdParticipante());
                ps.addBatch();
            }
            numElementosModificados = ps.executeBatch().length;

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return numElementosModificados;
    }


 public int cambiarEstatusYObservacionesVerificacionAportacion(String observaciones, int estatus, int idArchivo, ArrayList elementos) throws SQLException, RemoteException, NamingException {
        int numElementosModificados = 0;
        getConexion();
        try {
            stmt = conn.createStatement();

            //Cambiando las observaciones para 
            ps = conn.prepareStatement("UPDATE FONDOS.VERIFICACIONAPORTACION SET ESTATUS=?, OBSERVACIONES=? WHERE IDARCHIVO=? AND IDPARTICIPANTE=?");
            ps.setInt(1, estatus);
            ps.setString(2, observaciones);
            ps.setInt(3, idArchivo);
           for (int i = 0; i< elementos.size(); i++) {
                ObjElementoArchivoAportacion objElementoArchivoAportacion = (ObjElementoArchivoAportacion) elementos.get(i);
                ps.setString(4, objElementoArchivoAportacion.getIdParticipante());
                ps.addBatch();
            }
            numElementosModificados = ps.executeBatch().length;

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return numElementosModificados;
    }

    public int[] contarElementosAportados(int idGrupo, int idArchivo) throws SQLException, RemoteException, NamingException {
        int[] elementosAportados = new int[4];

        getConexion();
        try {
            stmt = conn.createStatement();
            
            // Numero de participantes nuevos
            consultaSQL = "select count(v.idparticipante) from FONDOS.VERIFICACIONAPORTACION v, FONDOS.ARCHIVOAPORTACION a"
                    + " where  v.idArchivo=a.idArchivo and a.idArchivo=? and v.idparticipante not in ("
                    + " select claveParticipante from participantes where idGrupo=?)";
            ps = conn.prepareStatement(consultaSQL);

            ps.setInt(1, idArchivo);
            ps.setInt(2, idGrupo);

            rst = ps.executeQuery();
            if(rst.next()){
                elementosAportados[0] = rst.getInt(1);
            }
            
            
            // Numero de participantes que aportan normal
            consultaSQL = "select count(v.idparticipante) from FONDOS.VERIFICACIONAPORTACION v, FONDOS.ARCHIVOAPORTACION a " +
                        "where  v.idArchivo=a.idArchivo and a.idArchivo=? and v.idparticipante in ( " +
                        "select claveParticipante from participantes where idGrupo=?)";
            ps = conn.prepareStatement(consultaSQL);

            ps.setInt(1, idArchivo);
            ps.setInt(2, idGrupo);

            rst = ps.executeQuery();
            if(rst.next()){
                elementosAportados[1] = rst.getInt(1);
            }
            
            // Numero de participantes con reingreso
            consultaSQL = "select count(v.idparticipante) from FONDOS.VERIFICACIONAPORTACION v, FONDOS.ARCHIVOAPORTACION a " +
                "where  v.idArchivo=a.idArchivo and a.idArchivo=? and v.idparticipante in ( " +
                "select p.claveParticipante from participantes p, cuentas c where p.idParticipante=c.idParticipante and c.estatus=3 and p.idGrupo=?)";
            ps = conn.prepareStatement(consultaSQL);

            ps.setInt(1, idArchivo);
            ps.setInt(2, idGrupo);

            rst = ps.executeQuery();
            if(rst.next()){
                elementosAportados[2] = rst.getInt(1);
            }
            
            // Numero de participantes que no aportan
            consultaSQL = "select count(idparticipante) from participantes "+
                "where idGrupo=? and claveParticipante not in ( "+
                "select v.idparticipante from FONDOS.VERIFICACIONAPORTACION v, FONDOS.ARCHIVOAPORTACION a "+
                "where  v.idArchivo=a.idArchivo and a.idArchivo=? )";
            ps = conn.prepareStatement(consultaSQL);

            ps.setInt(1, idGrupo);
            ps.setInt(2, idArchivo);

            rst = ps.executeQuery();
            if(rst.next()){
                elementosAportados[3] = rst.getInt(1);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }

        return elementosAportados;

    }

    public int[] contarElementosAportadosAntesDeFecha(int idGrupo, int idArchivo) throws SQLException, RemoteException, NamingException {
        int[] elementosAportados = new int[4];

        getConexion();
        try {
            stmt = conn.createStatement();
            
            long fechaAportacionArchivo = 0;
            // Obteniendo la fecha de aportacion del archivo
            consultaSQL = "select fechaaplicacion from FONDOS.ARCHIVOAPORTACION a"
                    + " where a.idArchivo=?";
            ps = conn.prepareStatement(consultaSQL);

            ps.setInt(1, idArchivo);

            rst = ps.executeQuery();
            if(rst.next()){
                fechaAportacionArchivo = rst.getTimestamp(1).getTime();
            }
            
            // Numero de participantes nuevos
            consultaSQL = "select count(v.idparticipante) from FONDOS.VERIFICACIONAPORTACION v, FONDOS.ARCHIVOAPORTACION a"
                    + " where  v.idArchivo=a.idArchivo and a.idArchivo=? and v.idparticipante not in ("
                    + " select claveParticipante from participantes where idGrupo=? and fechadeingreso<?)";
            ps = conn.prepareStatement(consultaSQL);

            ps.setInt(1, idArchivo);
            ps.setInt(2, idGrupo);
            ps.setLong(3, fechaAportacionArchivo);

            rst = ps.executeQuery();
            if(rst.next()){
                elementosAportados[0] = rst.getInt(1);
            }
            
            
            // Numero de participantes que aportan normal
            consultaSQL = "select count(v.idparticipante) from FONDOS.VERIFICACIONAPORTACION v, FONDOS.ARCHIVOAPORTACION a " +
                        "where  v.idArchivo=a.idArchivo and a.idArchivo=? and v.idparticipante in ( " +
                        "select claveParticipante from participantes where idGrupo=? and fechadeingreso<?)";
            ps = conn.prepareStatement(consultaSQL);

            ps.setInt(1, idArchivo);
            ps.setInt(2, idGrupo);
            ps.setLong(3, fechaAportacionArchivo);

            rst = ps.executeQuery();
            if(rst.next()){
                elementosAportados[1] = rst.getInt(1);
            }
            
            // Numero de participantes con reingreso
            consultaSQL = "select count(v.idparticipante) from FONDOS.VERIFICACIONAPORTACION v, FONDOS.ARCHIVOAPORTACION a " +
                "where  v.idArchivo=a.idArchivo and a.idArchivo=? and v.idparticipante in ( " +
                "select p.claveParticipante from participantes p, cuentas c where p.idParticipante=c.idParticipante and c.estatus=3 and p.idGrupo=? and p.fechadeingreso<?)";
            ps = conn.prepareStatement(consultaSQL);

            ps.setInt(1, idArchivo);
            ps.setInt(2, idGrupo);
            ps.setLong(3, fechaAportacionArchivo);

            rst = ps.executeQuery();
            if(rst.next()){
                elementosAportados[2] = rst.getInt(1);
            }
            
            // Numero de participantes que no aportan
            consultaSQL = "select count(idparticipante) from participantes "+
               "where idGrupo=? and fechadeingreso<? and claveParticipante not in ( "+
               "select idparticipante from FONDOS.VERIFICACIONAPORTACION "+
               "where idArchivo=? )";
            ps = conn.prepareStatement(consultaSQL);

            ps.setInt(1, idGrupo);
            ps.setLong(2, fechaAportacionArchivo);
            ps.setInt(3, idArchivo);

            rst = ps.executeQuery();
            if(rst.next()){
                elementosAportados[3] = rst.getInt(1);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }

        return elementosAportados;

    }

    //NUEVO MÉTODO CARGA INICIAL
    public HashMap traerSolicitudAportacionPorStatusPago(int idGrupo, int idArchivo) throws SQLException, RemoteException, NamingException {
        HashMap mapaEstatus = new HashMap();
        getConexion();
        try {
            stmt = conn.createStatement();
            ps = conn.prepareStatement("SELECT COUNT(estatus),estatus from FONDOS.VERIFICACION_PAGOS "
                    + "where id_archivo=? group by estatus");

            ps.setInt(1, idArchivo);
            rst = ps.executeQuery();
            while (rst.next()) {
                ObjElementoPago objElementoPago = new ObjElementoPago();
                objElementoPago.setNumRegistros(rst.getInt(1));
                objElementoPago.setEstatus(rst.getInt(2));

                mapaEstatus.put(""+objElementoPago.getEstatus(), objElementoPago);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return mapaEstatus;
    }
    
    public void insertaVerificacionAportacionPorBatch(Vector elementosAportacion, String nombreArchivo, int idGrupo) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();
        int idArchivo = 0;
        rst = stmt.executeQuery("SELECT MAX(idArchivo) FROM ARCHIVOAPORTACION");
        if (rst.next()) {
            idArchivo = rst.getInt(1)+1;
        }

        try {
            ps = conn.prepareStatement("INSERT INTO ARCHIVOAPORTACION (IDARCHIVO, NOMBREARCHIVO, NUMREGISTROS, IDGRUPO, ESTATUS, FECHAAPLICACION) VALUES (?,?,?,?,?,?)");
            ps.setInt(1, idArchivo);
            ps.setString(2, nombreArchivo);
            ps.setInt(3, elementosAportacion.size());
            ps.setInt(4, idGrupo);
            ps.setInt(5, NegConstantes.SolicitudAportacion.ARCHIVO_PENDIENTE);
            ps.setTimestamp(6, new Timestamp(System.currentTimeMillis()));
            ps.executeUpdate();
            
            ps.clearParameters();

            ps = conn.prepareStatement("INSERT INTO VERIFICACIONAPORTACION (IDPARTICIPANTE, NOMBREPARTICIPANTE, RFC, REGION, SUCURSAL, TIPONOMINA, SUELDO, "
                    + "FECHAINGRESO, SPEI, APORTACIONPATRIMONIAL, APORTACIONORDINARIA, APORTACIONUNIVERSITARIA , APORTACIONEXTRAORDINARIA, IDARCHIVO, "
                    + "ESTATUS, ESTADODEREGISTRO, TIPO_APORTACION, NOMBRE_BANCO, OBSERVACIONES, ID_BANCO) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,1,?,?,?,?)");

            for (int i = 0; i < elementosAportacion.size(); i++) {
                DatAportacionFABatch datAportacionFABatch = (DatAportacionFABatch) elementosAportacion.elementAt(i);
                ps.setString(1, datAportacionFABatch.getClave());
                ps.setString(2, datAportacionFABatch.getNombre());
                ps.setString(3, datAportacionFABatch.getRfc());
                ps.setString(4, datAportacionFABatch.getRegion());
                ps.setString(5, datAportacionFABatch.getSucursal());
                ps.setInt(6, datAportacionFABatch.getTipoNomina());
                ps.setDouble(7, datAportacionFABatch.getSueldo());
                ps.setTimestamp(8, new Timestamp(HerramientasFecha.convierteCadenaCortaALong(datAportacionFABatch.getFechaAlta())));
                ps.setString(9, datAportacionFABatch.getClaveSpei());
                ps.setDouble(10, datAportacionFABatch.getAportacionPatrimonial());
                ps.setDouble(11, datAportacionFABatch.getAportacionMinima());
                ps.setDouble(12, datAportacionFABatch.getAportacionUniversitaria());
                ps.setDouble(13, datAportacionFABatch.getAportacionExtraordinaria());
                ps.setInt(14, idArchivo);
                ps.setInt(15, NegConstantes.SolicitudAportacion.ELEMENTO_PENDIENTE);
                ps.setInt(16, NegConstantes.SolicitudAportacion.TIPO_ARCHIVO_SOLICITUD_APORTACION);
                ps.setString(17, datAportacionFABatch.getBanco());
                ps.setString(18, "Revisión Batch");
                ps.setInt(19, Integer.parseInt(datAportacionFABatch.getIdBanco()));
                ps.executeUpdate();
            }
            ps.clearParameters();
        } catch (SQLException e) {
            e.printStackTrace();
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }
    
    public void insertaVerificacionCargaInicialPorBatch(Vector elementosAportacion, String nombreArchivo, int idGrupo) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();
        int idArchivo = 0;
        rst = stmt.executeQuery("SELECT MAX(idArchivo) FROM ARCHIVOAPORTACION");
        if (rst.next()) {
            idArchivo = rst.getInt(1)+1;
        }

        try {
            ps = conn.prepareStatement("INSERT INTO ARCHIVOAPORTACION (IDARCHIVO, NOMBREARCHIVO, NUMREGISTROS, IDGRUPO, ESTATUS, FECHAAPLICACION) VALUES (?,?,?,?,?,?)");
            ps.setInt(1, idArchivo);
            ps.setString(2, nombreArchivo);
            ps.setInt(3, elementosAportacion.size());
            ps.setInt(4, idGrupo);
            ps.setInt(5, NegConstantes.SolicitudAportacion.ARCHIVO_PENDIENTE);
            ps.setTimestamp(6, new Timestamp(System.currentTimeMillis()));
            ps.executeUpdate();
            
            ps.clearParameters();

            ps = conn.prepareStatement("INSERT INTO VERIFICACIONAPORTACION (IDPARTICIPANTE, NOMBREPARTICIPANTE, RFC, REGION, SUCURSAL, TIPONOMINA, SUELDO, "
                    + "FECHAINGRESO, SPEI, APORTACIONPATRIMONIAL, APORTACIONORDINARIA, APORTACIONUNIVERSITARIA , APORTACIONEXTRAORDINARIA, IDARCHIVO, "
                    + "ESTATUS, ESTADODEREGISTRO, TIPO_APORTACION, NOMBRE_BANCO, OBSERVACIONES, ID_BANCO) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,1,?,?,?,?)");

            for (int i = 0; i < elementosAportacion.size(); i++) {
                DatAportacionFABatch datAportacionFABatch = (DatAportacionFABatch) elementosAportacion.elementAt(i);
                ps.setString(1, datAportacionFABatch.getClave());
                ps.setString(2, datAportacionFABatch.getNombre());
                ps.setString(3, datAportacionFABatch.getRfc());
                ps.setString(4, datAportacionFABatch.getRegion());
                ps.setString(5, datAportacionFABatch.getSucursal());
                ps.setInt(6, datAportacionFABatch.getTipoNomina());
                ps.setTimestamp(7, Timestamp.valueOf(datAportacionFABatch.getFechaAlta()));
                ps.setInt(8, Integer.parseInt(datAportacionFABatch.getClaveSpei()));
                ps.setDouble(9, datAportacionFABatch.getAportacionPatrimonial());
                ps.setDouble(10, datAportacionFABatch.getAportacionMinima());
                ps.setDouble(11, datAportacionFABatch.getAportacionUniversitaria());
                ps.setDouble(12, datAportacionFABatch.getAportacionExtraordinaria());
                ps.setInt(13, idArchivo);
                ps.setInt(14, NegConstantes.SolicitudAportacion.ELEMENTO_PENDIENTE);
                ps.setInt(15, NegConstantes.SolicitudAportacion.TIPO_ARCHIVO_SOLICITUD_APORTACION);
                ps.setString(16, datAportacionFABatch.getBanco());
                ps.setString(17, "Revisión Batch");
                ps.setInt(18, Integer.parseInt(datAportacionFABatch.getIdBanco()));
                ps.executeUpdate();
            }
            ps.clearParameters();
        } catch (SQLException e) {
            e.printStackTrace();
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }
    
    public void insertaVerificacionPagosPorBatch(Vector elementosAportacion, String nombreArchivo, int idGrupo) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();
        int idArchivo = 0;
        rst = stmt.executeQuery("SELECT MAX(idArchivo) FROM ARCHIVOAPORTACION");
        if (rst.next()) {
            idArchivo = rst.getInt(1)+1;
        }

        try {
            ps = conn.prepareStatement("INSERT INTO ARCHIVOAPORTACION (IDARCHIVO, NOMBREARCHIVO, NUMREGISTROS, IDGRUPO, ESTATUS, FECHAAPLICACION) VALUES (?,?,?,?,?,?)");
            ps.setInt(1, idArchivo);
            ps.setString(2, nombreArchivo);
            ps.setInt(3, elementosAportacion.size());
            ps.setInt(4, idGrupo);
            ps.setInt(5, NegConstantes.SolicitudAportacion.ARCHIVO_PENDIENTE);
            ps.setTimestamp(6, new Timestamp(System.currentTimeMillis()));
            ps.executeUpdate();
            
            ps.clearParameters();

            ps = conn.prepareStatement("INSERT INTO VERIFICACIONAPORTACION (IDPARTICIPANTE, NOMBREPARTICIPANTE, RFC, REGION, SUCURSAL, TIPONOMINA, SUELDO, "
                    + "FECHAINGRESO, SPEI, APORTACIONPATRIMONIAL, APORTACIONORDINARIA, APORTACIONUNIVERSITARIA , APORTACIONEXTRAORDINARIA, IDARCHIVO, "
                    + "ESTATUS, ESTADODEREGISTRO, TIPO_APORTACION, NOMBRE_BANCO, OBSERVACIONES, ID_BANCO) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,1,?,?,?,?)");

            for (int i = 0; i < elementosAportacion.size(); i++) {
                DatAportacionFABatch datAportacionFABatch = (DatAportacionFABatch) elementosAportacion.elementAt(i);
                ps.setString(1, datAportacionFABatch.getClave());
                ps.setString(2, datAportacionFABatch.getNombre());
                ps.setString(3, datAportacionFABatch.getRfc());
                ps.setString(4, datAportacionFABatch.getRegion());
                ps.setString(5, datAportacionFABatch.getSucursal());
                ps.setInt(6, datAportacionFABatch.getTipoNomina());
                ps.setTimestamp(7, Timestamp.valueOf(datAportacionFABatch.getFechaAlta()));
                ps.setInt(8, Integer.parseInt(datAportacionFABatch.getClaveSpei()));
                ps.setDouble(9, datAportacionFABatch.getAportacionPatrimonial());
                ps.setDouble(10, datAportacionFABatch.getAportacionMinima());
                ps.setDouble(11, datAportacionFABatch.getAportacionUniversitaria());
                ps.setDouble(12, datAportacionFABatch.getAportacionExtraordinaria());
                ps.setInt(13, idArchivo);
                ps.setInt(14, NegConstantes.SolicitudAportacion.ELEMENTO_PENDIENTE);
                ps.setInt(15, NegConstantes.SolicitudAportacion.TIPO_ARCHIVO_SOLICITUD_APORTACION);
                ps.setString(16, datAportacionFABatch.getBanco());
                ps.setString(17, "Revisión Batch");
                ps.setInt(18, Integer.parseInt(datAportacionFABatch.getIdBanco()));
                ps.executeUpdate();
            }
            ps.clearParameters();
        } catch (SQLException e) {
            e.printStackTrace();
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

}




