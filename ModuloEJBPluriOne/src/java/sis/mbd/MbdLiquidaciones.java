package sis.mbd;

import sis.obj.ObjSaldosMovimientosFA;
import java.sql.*;
import java.sql.Date.*;
import java.util.*;
import javax.naming.*;
import sis.dat.DatInformacionParticipante;
import sis.obj.ObjListaParticipantes;
import sis.obj.ObjParticipante;
import sis.obj.ObjResultadoLiquidacion;
import sis.obj.ObjSaldosMovimientosPP;

public class MbdLiquidaciones extends Mbd {

    public MbdLiquidaciones() throws NamingException {
        super();
    }

    public ObjResultadoLiquidacion liquidarParticipante(int idCuenta, java.util.Date fecha, int idPlan, double monto, double comision, boolean conIntereses, int tipoLiquidacion, int idGrupo, Hashtable parametros) throws SQLException, NamingException {
        ObjResultadoLiquidacion objResultadoLiquidacion = new ObjResultadoLiquidacion();
        objResultadoLiquidacion.resultado = false;

        int idMovTransito = 0, idMovLiquidacion = 0;
        double montoFinal = monto - comision;
        ObjSaldosMovimientosFA ofa = null;

        if (idPlan == 1 | idPlan == 3 | idPlan == 4) {
            idMovTransito = 1011;
            idMovLiquidacion = 1014;

            ofa = new MbdMovimientos().obtenTotalesParticipante(idCuenta);
            if (conIntereses) {
                if (montoFinal != ofa.getSaldo()) {
                    objResultadoLiquidacion.residuo = ofa.getSaldo() - montoFinal;
                }
            } else {
                if (montoFinal != ofa.getSaldoSinIntereses()) {
                    objResultadoLiquidacion.residuo = ofa.getSaldoSinIntereses() - montoFinal;
                }
            }
        } else if (idPlan == 2) {
            idMovTransito = 17;
            idMovLiquidacion = 19;
        }
        getConexion();
        stmt = conn.createStatement();

        try {
            ps = conn.prepareStatement("UPDATE cuentas SET estatus = ? WHERE idCuenta = ?");
            ps.setString(1, "" + tipoLiquidacion);
            ps.setInt(2, idCuenta);
            ps.executeUpdate();

            //Se elimino, porque esto no va con seguro de vida - No hay regla que lo especifique -
            //if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
            //	boolean inserta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().insertarMovimientoCuentaEmpresa(idGrupo,3,comision, "Seguro de vida",fecha.getTime());
            //}

            if (!conIntereses) {
                if (ofa.intApoEmpresa != 0.0) {
                    insertaMovimiento(stmt, fecha.getTime(), idCuenta, 1004, -ofa.intApoEmpresa, "" + 0.0);
                }
                if (ofa.intApoEmpleado != 0.0) {
                    insertaMovimiento(stmt, fecha.getTime(), idCuenta, 1005, -ofa.intApoEmpleado, "" + 0.0);
                }
                if (ofa.intApoVoluntaria != 0.0) {
                    insertaMovimiento(stmt, fecha.getTime(), idCuenta, 1006, -ofa.intApoVoluntaria, "" + 0.0);
                }
                if (ofa.intAportacionExtraordinaria != 0.0) {
                    insertaMovimiento(stmt, fecha.getTime(), idCuenta, 1027, -ofa.intAportacionExtraordinaria, "" + 0.0);
                }
                if (ofa.intRecibidosPorPrestamo != 0.0) {
                    insertaMovimiento(stmt, fecha.getTime(), idCuenta, 1022, -ofa.intRecibidosPorPrestamo, "" + 0.0);
                }
                if (ofa.intRecPorDifLiquidacion != 0.0) {
                    insertaMovimiento(stmt, fecha.getTime(), idCuenta, 1028, -ofa.intRecPorDifLiquidacion, "" + 0.0);
                }
            }

            insertaMovimiento(stmt, fecha.getTime(), idCuenta, idMovTransito, monto - comision, "" + comision); // Pone el monto en la cuenta de transito
            if (comision > 0) {
                insertaMovimiento(stmt, fecha.getTime(), idCuenta, 1033, comision, "" + comision);
            }
            insertaMovimiento(stmt, fecha.getTime(), idCuenta, idMovLiquidacion, monto - comision, "" + comision); // Pone cero en el interes de la cuenta de transito
            objResultadoLiquidacion.resultado = true;
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("Error Consulta : " + consultaSQL);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return objResultadoLiquidacion;
    }

    public ObjResultadoLiquidacion liquidarParticipantePensiones(int idCuenta,
            java.util.Date fecha,
            double liquidacionAEB,
            double liquidacionAEAL,
            double liquidacionIAEBL,
            double liquidacionIAEAL,
            double aportacionesEmpleado,
            double interesesEmpleado,
            double comision, double comisionAdministracion,
            boolean conIntereses,
            int tipoLiquidacion,
            int idGrupo,
            Hashtable parametros)
            throws SQLException, NamingException {

        double comisionEmpl = 0, comisionEmpr = 0;
        double comisionEmpl2 = 0, comisionEmpr2 = 0;

        ObjResultadoLiquidacion objResultadoLiquidacion = new ObjResultadoLiquidacion();
        objResultadoLiquidacion.resultado = false;
        double montoFinal = aportacionesEmpleado + liquidacionAEB + liquidacionAEAL + liquidacionIAEBL + liquidacionIAEAL + interesesEmpleado - comision - comisionAdministracion;
        ObjSaldosMovimientosPP ofa = null;

        ofa = new MbdMovimientos().obtenTotalesParticipantePP(idCuenta);
        if (liquidacionAEB != ofa.apoEmprBas) {
            objResultadoLiquidacion.residuo += ofa.apoEmprBas - liquidacionAEB;
        }
        if (liquidacionAEAL != ofa.apoEmprAdi) {
            objResultadoLiquidacion.residuo += ofa.apoEmprAdi - liquidacionAEAL;
        }
        if (liquidacionIAEBL != ofa.intApoEmprBas) {
            objResultadoLiquidacion.residuo += ofa.intApoEmprBas - liquidacionIAEBL;
        }
        if (liquidacionIAEAL != ofa.intApoEmprAdi) {
            objResultadoLiquidacion.residuo += ofa.intApoEmprAdi - liquidacionIAEAL;
        }
        if (aportacionesEmpleado != ofa.getAportacionesEmpleado()) {
            objResultadoLiquidacion.residuo += ofa.getAportacionesEmpleado() - aportacionesEmpleado;
        }
        if (interesesEmpleado != ofa.getInteresesEmpleado()) {
            objResultadoLiquidacion.residuo += ofa.getInteresesEmpleado() - interesesEmpleado;
        }

        getConexion();
        stmt = conn.createStatement();

        try {
            ps = conn.prepareStatement("UPDATE cuentas SET estatus = ? WHERE idCuenta = ?");
            ps.setString(1, "" + tipoLiquidacion);
            ps.setInt(2, idCuenta);
            ps.executeUpdate();
            //	if(comision>0.0){
            //		insertaMovimiento(stmt, fecha.getTime(), idCuenta,idMovTransito, monto, monto); // Pone el monto en la cuenta de transito
            //	}
		/*if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
            boolean inserta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().insertarMovimientoCuentaEmpresa(idGrupo,3,comision, "Seguro de vida",fecha.getTime());
            }*/

//		if(!conIntereses){
//			if(ofa.intApoEmpresa != 0.0)insertaMovimiento(stmt,fecha.getTime(), idCuenta, 1004,-ofa.intApoEmpresa,""+0.0);
//			if(ofa.intApoEmpleado != 0.0)insertaMovimiento(stmt,fecha.getTime(), idCuenta, 1005,-ofa.intApoEmpleado,""+0.0);
//			if(ofa.intApoVoluntaria != 0.0)insertaMovimiento(stmt,fecha.getTime(), idCuenta, 1006,-ofa.intApoVoluntaria,""+0.0);
//			if(ofa.intAportacionExtraordinaria != 0.0)insertaMovimiento(stmt,fecha.getTime(), idCuenta, 1027,-ofa.intAportacionExtraordinaria,""+0.0);
//			if(ofa.intRecibidosPorPrestamo != 0.0)insertaMovimiento(stmt,fecha.getTime(), idCuenta, 1022,-ofa.intRecibidosPorPrestamo,""+0.0);
//			if(ofa.intRecPorDifLiquidacion != 0.0)insertaMovimiento(stmt,fecha.getTime(), idCuenta, 1028,-ofa.intRecPorDifLiquidacion,""+0.0);
//		}

            insertaMovimiento(stmt, fecha.getTime(), idCuenta, 17, montoFinal, "0"); // Pone el monto en la cuenta de transito

            if (comision > 0) {
                insertaMovimiento(stmt, fecha.getTime(), idCuenta, 24, comision, "0");//Comisión por Liquidación
                if (comision <= aportacionesEmpleado + interesesEmpleado) {
                    comisionEmpl = comision;
                } else {
                    comisionEmpr = comision;
                }
            }
            if (comisionAdministracion > 0) {
                if (comisionAdministracion <= aportacionesEmpleado + interesesEmpleado) {
                    comisionEmpl2 = comisionAdministracion;
                } else {
                    comisionEmpr2 = comisionAdministracion;
                }
            }

            insertaMovimiento(stmt, fecha.getTime(), idCuenta, 19, aportacionesEmpleado + interesesEmpleado - comisionEmpl - comisionEmpl2, "0"); // Pone el monto en la cuenta de transito Liquidación Empleado
            insertaMovimiento(stmt, fecha.getTime(), idCuenta, 20, liquidacionAEB - comisionEmpr - comisionEmpr2, "0"); // Pone el monto en la cuenta de transito Liquidación Empresa Básica
            insertaMovimiento(stmt, fecha.getTime(), idCuenta, 21, liquidacionAEAL, "0"); // Pone el monto en la cuenta de transito Liquidación Empresa Adicional
            insertaMovimiento(stmt, fecha.getTime(), idCuenta, 22, liquidacionIAEBL, "0"); // Pone el monto en la cuenta de transito Intereses Empresa Básica
            insertaMovimiento(stmt, fecha.getTime(), idCuenta, 23, liquidacionIAEAL, "0"); // Pone el monto en la cuenta de transito Liquidación Intereses Empresa Adicional
            objResultadoLiquidacion.resultado = true;
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("Error Consulta : " + consultaSQL);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return objResultadoLiquidacion;
    }

    public long obtenFechaLiquidacion(int idCuenta) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();
        try {
            ps = conn.prepareStatement("SELECT fecha from movimientos where idCuenta=? and tipo='1014'"
                    + " AND estadoDeRegistro = 1");
            ps.setInt(1, idCuenta);
            rst = ps.executeQuery();
            if (rst.next()) {
                return rst.getLong(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("Error Consulta : " + consultaSQL);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return 0;
    }

    public double verSaldoTransito(int idEmpresa, int idPlan) throws SQLException, NamingException {
        getConexion();

        stmt = conn.createStatement();

        int idMovTransito = 0, intMovTransito = 0;

        if (idPlan == 1 | idPlan == 3 | idPlan == 4) {
            idMovTransito = 1011;
            intMovTransito = 1012;
        } else if (idPlan == 2) {
            idMovTransito = 17;
        }

        try {
            ps = conn.prepareStatement("SELECT SUM(movimientos.monto) from participantes,cuentas,movimientos WHERE"
                    + " participantes.idGrupo = ? AND participantes.estadoDeRegistro = 1"
                    + " AND participantes.idParticipante = cuentas.idParticipante"
                    + " AND cuentas.estadoDeRegistro = 1"
                    + " AND (movimientos.tipo = ? OR movimientos.tipo = ?)"
                    + " AND movimientos.estadoDeRegistro = 1"
                    + " AND movimientos.idCuenta = cuentas.idCuenta");
            ps.setInt(1, idEmpresa);
            ps.setInt(2, idMovTransito);
            ps.setInt(3, intMovTransito);
            rst = ps.executeQuery();
            if (rst.next()) {
                return rst.getDouble(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("Error Consulta : " + consultaSQL);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return 0;
    }

    public Vector obtenerParticipantesTransito(int idEmpresa, int idPlan) throws SQLException, NamingException {
        getConexion();

        stmt = conn.createStatement();

        int idMovTransito = 0, intMovTransito = 0;

        if (idPlan == 1 | idPlan == 3 | idPlan == 4) {
            idMovTransito = 1011;
            intMovTransito = 1012;
        } else if (idPlan == 2) {
            idMovTransito = 17;
        }
        Vector vec = new Vector();
        String[] valores;

        try {

            ps = conn.prepareStatement("SELECT participantes.claveParticipante, participantes.nombreParticipante, movimientos.fecha, movimientos.monto, cuentas.idCuenta "
                    + "FROM participantes,cuentas,movimientos WHERE"
                    + " participantes.idGrupo = ? AND participantes.estadoDeRegistro = 1"
                    + " AND participantes.idParticipante = cuentas.idParticipante"
                    + " AND movimientos.tipo = ?"
                    + " AND movimientos.monto<>0"
                    + " AND movimientos.estadoDeRegistro = 1"
                    + " AND cuentas.idCuenta = movimientos.idCuenta"
                    + " AND cuentas.estadoDeRegistro = 1"
                    + " ORDER BY movimientos.fecha DESC");
            ps.setInt(1, idEmpresa);
            ps.setInt(2, idMovTransito);
            rst = ps.executeQuery();

            while (rst.next()) {
                valores = new String[5];
                valores[0] = rst.getString(1);
                valores[1] = rst.getString(2);
                valores[2] = rst.getString(3);
                valores[3] = rst.getString(4);
                valores[4] = rst.getString(5);
                vec.addElement(valores);
            }

        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("Error Consulta : " + consultaSQL);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return vec;
    }

    public boolean retiraTransitoParticipantes(int cuenta, int idPlan) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();

        int idMovTransito = 0, intMovTransito = 0;
        if (idPlan == 1 | idPlan == 3 | idPlan == 4) {
            idMovTransito = 1011;
            intMovTransito = 1012;
        } else if (idPlan == 2) {
            idMovTransito = 17;
        }

        try {
            ps = conn.prepareStatement("UPDATE movimientos SET monto = 0, saldo = 0 WHERE (tipo = ? OR tipo = ?) AND idCuenta = ?");
            ps.setInt(1, idMovTransito);
            ps.setInt(2, intMovTransito);
            ps.setInt(3, cuenta);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("Error Consulta : " + consultaSQL);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return true;
    }

    private void insertaMovimiento(Statement stmt, long fecha, int idCuenta, int idTipoMovimiento, double monto, String saldo) throws SQLException {
        ps = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo,estadoDeRegistro,fechaAplicacion)"
                + " VALUES ( ?,?,?,?,'0',1,?)");
        ps.setLong(1, fecha);
        ps.setInt(2, idCuenta);
        ps.setInt(3, idTipoMovimiento);
        ps.setDouble(4, monto);
        ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
        ps.executeUpdate();
    }

    public void insertaMovimientoLquidacionInteres(long fecha, int idCuenta, int idTipoMovimiento, String monto, String saldo) throws SQLException {
        try {
            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement(
                    "INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion)"
                    + " VALUES ( ?,?,?,?,'0',1,?)");
            ps.setLong(1, fecha);
            ps.setInt(2, idCuenta);
            ps.setInt(3, idTipoMovimiento);
            ps.setString(4, monto);
            ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);

        }
    }
    //tipo=1 préstamos, tipo=0 liquidaciones

    public Hashtable aplicarDispersiones2(String lista[], String monto[], String conComision, int idGrupo, int idUsuario, String tipoLiq, String tipo) throws Exception {
        long t0 = System.currentTimeMillis();
        Hashtable resultados = new Hashtable();
        long hoy = new java.util.Date().getTime();
        String error = "";

        try {
            error = "Obteniendo los saldos";
            Vector participantesParaSaldo = new Vector();
            //Llenando la lista de participantes para obtener sus saldos
            for (int i = 1; i < lista.length; i++) {
                ObjListaParticipantes olp = new ObjListaParticipantes();
                olp.setIdParticipante(Integer.parseInt((String) lista[i]));
                participantesParaSaldo.add(olp);
            }
            //Obteniendo los saldos de los participantes para no consultarlos uno por uno (Se hace fuera de la conexión
            Hashtable saldosDeParticipantes = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantesFA(participantesParaSaldo, idGrupo);
    long t1 = System.currentTimeMillis();
    System.out.println("MbdLiquidaciones.java . Tiempo Obteniendo los saldos: "+(t1-t0)+"ms");
    
            error = "Llenando la informacion de los participantes con dispersion";
            sis.ejb.EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
            Hashtable infoParticipantes = new Hashtable();
            //Llenando la información de los participantes
            for (int i = 0; i < participantesParaSaldo.size(); i++) {
                ObjListaParticipantes olp = (ObjListaParticipantes) participantesParaSaldo.get(i);
                ObjParticipante objParticipante = epr.buscaParticipante(olp.getIdParticipante());
                sis.dat.DatInformacionParticipante dip = epr.traeInformacionParticipante(olp.getIdParticipante());
                dip.setNombre(objParticipante.getNombre());
                dip.setClabe(objParticipante.getClabe());
                infoParticipantes.put("" + olp.getIdParticipante(), dip);
            }
    long t2 = System.currentTimeMillis();
    System.out.println("MbdLiquidaciones.java . Tiempo Llenando la informacion de los participantes con dispersion: "+(t2-t1)+"ms");

            getConexion();

            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            String numContrato = (String) parametros.get("7");
            double comsion = 0;
            double acumulado = 0;
            int folio = 1;

            //si es con comision
            if (conComision != null) {
                if (conComision.equals("si")) {
                    comsion = (Double.parseDouble((String) parametros.get("147")));
                }
            }

            error = "Insertando el folio";
            //Se obtiene el Folio para la dispersión actual
            //- rst = ps.executeQuery(); ps.prepareStatement("SELECT MAX(ID_FOLIO) FROM FAHO_DISP_FOLIO WHERE estado_De_Registro = 1");
            
            //Regresando la forma anterior de obtener el Folio:
            ps = conn.prepareStatement("SELECT MAX(ID_FOLIO) FROM FAHO_DISP_FOLIO WHERE estado_De_Registro = 1");
            rst=ps.executeQuery();
            if(rst.next()){
                folio = rst.getInt(1) + 1 ;
                
            }
            
    long t3 = System.currentTimeMillis();
    System.out.println("MbdLiquidaciones.java . Tiempo Insertando el folio: "+(t3-t2)+"ms");
            if (folio > 1) {
                resultados.put("folio", String.valueOf(folio));

                ps = conn.prepareStatement("INSERT INTO FAHO_DISP_FOLIO VALUES(?,1)");
                ps.setInt(1, folio);
                ps.executeUpdate();

                String contrasenia = sis.neg.NegPassword.getPassword(16);
                resultados.put("password", contrasenia);

                if (lista != null) {

                    int limite = lista.length - 1;
                    int id = 0;

                    error = "Insertando movimientos en movimientosDispersion";
                    double montoMovimiento = 0.0; //Servirá para registrar los movimientos correspondientes (liquidación o préstamo) en la tabla movimientos

                    //El siguiente if es para realizar el movimiento correspondiente a cada participante que se le realiza la dispersión
                    if (tipo.equals("0")) { // Si es liquidación
                        ps = conn.prepareStatement("INSERT INTO movimientosDispersion VALUES(?,(SELECT c.idcuenta FROM cuentas c, participantes p "
                                + "WHERE c.idparticipante=p.idparticipante "
                                + "AND p.idparticipante=?),1014,?,10,1)"); //1014 es el tipo Liquidación Fondo de Ahorro. El 10 se almacenará en la columna 'saldo' para representar que este movimiento fue agregado por medio de la dispersión
                    } else if (tipo.equals("1")) { // Si es préstamo
                        ps = conn.prepareStatement("INSERT INTO movimientosDispersion VALUES(?,(SELECT c.idcuenta FROM cuentas c, participantes p "
                                + "WHERE c.idparticipante=p.idparticipante "
                                + "AND p.idparticipante=?),1007,?,11,1)"); //1007 es el tipo Préstamo. El 11 se almacenará en la columna 'saldo' para representar que este movimiento fue agregado por medio de la dispersión
                    }
                    for (int i = 0; i < limite; i++) {
                        id++;
                        error = "No se pudo obtener el saldo del participante " + ((String) lista[id] + " en movimientosDispersion");
                        ObjSaldosMovimientosFA objSaldosMovimientosFA = (ObjSaldosMovimientosFA) saldosDeParticipantes.get((String) lista[id]);
                        if (null != monto) {
                            if (((String) parametros.get("160")).equals("Si")) {
                                acumulado += Double.parseDouble(monto[i]) - comsion;
                                montoMovimiento = Double.parseDouble(monto[i]) - comsion;
                            } else {
                                acumulado += Double.parseDouble(monto[i]);
                                montoMovimiento = Double.parseDouble(monto[i]);
                            }
                        } else {
                            if (tipoLiq.equals("Si")) {
                                acumulado += ((double) objSaldosMovimientosFA.getSaldo() - comsion - objSaldosMovimientosFA.aportacionExtraordinaria - objSaldosMovimientosFA.intAportacionExtraordinaria + objSaldosMovimientosFA.retiroExtraordinarias);
                                montoMovimiento = ((double) objSaldosMovimientosFA.getSaldo() - comsion - objSaldosMovimientosFA.aportacionExtraordinaria - objSaldosMovimientosFA.intAportacionExtraordinaria + objSaldosMovimientosFA.retiroExtraordinarias);
                            } else {
                                acumulado += ((double) objSaldosMovimientosFA.getSaldoSinIntereses() - comsion - objSaldosMovimientosFA.aportacionExtraordinaria - objSaldosMovimientosFA.intAportacionExtraordinaria + objSaldosMovimientosFA.retiroExtraordinarias);
                                montoMovimiento = ((double) objSaldosMovimientosFA.getSaldoSinIntereses() - comsion - objSaldosMovimientosFA.aportacionExtraordinaria - objSaldosMovimientosFA.intAportacionExtraordinaria + objSaldosMovimientosFA.retiroExtraordinarias);
                            }
                        }

                        error = "Insertando movimientos en movimientosDispersion del participante " + ((String) lista[id]);
                        ps.setLong(1, hoy);
                        ps.setInt(2, Integer.parseInt((String) lista[id]));
                        ps.setDouble(3, montoMovimiento);
                        ps.addBatch();
                    }
                    ps.executeBatch();
                    ps.clearBatch();
                    id = 0;

                    if (tipo.equals("0") && parametros.get("146").equals("Si")) { //Se cobrará comisión
                        error = "Insertando comisiones en movimientosDispersion ";
                        ps = conn.prepareStatement("INSERT INTO movimientosDispersion VALUES(?,(SELECT c.idcuenta FROM cuentas c, participantes p "
                                + "WHERE c.idparticipante=p.idparticipante "
                                + "AND p.idparticipante=?),1033,?,10,1)"); //1033 es el tipo Comisión por Liquidación. El 10 se almacenará en la columna 'saldo' para representar que este movimiento fue agregado por medio de la dispersión. El parámetro 147 es el monto de la comisión por liquidación
                        for (int i = 0; i < limite; i++) {
                            id++;
                            ps.setLong(1, hoy);
                            ps.setInt(2, Integer.parseInt((String) lista[id]));
                            //ps.setString(3, (String)parametros.get("147"));
                            ps.setDouble(3, Double.parseDouble((String) parametros.get("147")));
                            ps.addBatch();
                        }

                        ps.executeBatch();
                        ps.clearBatch();
                        id = 0;
                    }
                    
    long t4 = System.currentTimeMillis();
    System.out.println("MbdLiquidaciones.java . Tiempo Insertando movimientos en movimientosDispersion: "+(t4-t3)+"ms");

                    error = "Insertando informacion de encabezado de dispersi&oacuten.";

                    ps = conn.prepareStatement("INSERT INTO FAHO_DISP_ENCABEZADO (FOLIO,F_OPERACION,REF_NUM_CONTRATO,CVE_USUARIO,IMP_TOTAL,NUM_REGISTROS,SIT_DISPERSION) VALUES(?,"
                            + "?,?,?,"
                            + "ENCRYPTION.encrypt(?,?),"
                            + "ENCRYPTION.encrypt(?,?),"
                            + "'PE')");
                    ps.setInt(1, folio);
                    ps.setDate(2, new java.sql.Date(System.currentTimeMillis()));
                    ps.setString(3, numContrato);
                    ps.setString(4, String.valueOf(idUsuario));
                    ps.setString(5, sis.neg.HerramientasStrings.ajustaANCaracteresTruncando(String.valueOf(acumulado), 32, ' ', false));
                    ps.setString(6, contrasenia);
                    ps.setString(7, sis.neg.HerramientasStrings.ajustaANCaracteresTruncando(String.valueOf(limite), 8, ' ', false));
                    ps.setString(8, contrasenia);
                    ps.executeUpdate();
                    
    long t5 = System.currentTimeMillis();
    System.out.println("MbdLiquidaciones.java . Tiempo Insertando informacion de encabezado de dispersi&oacuten: "+(t5-t4)+"ms");

                    error = "Insertando detalle de dispersi&oacuten.";

                    ps = conn.prepareStatement("INSERT INTO FAHO_DISP_DETALLE (FOLIO,REF_NUM_CONTRATO,NOM_BENEFICIARIO,IMP_DISPERSION,CLABE_CUENTA,ID_BANCO,SIT_DETALLE) VALUES( "
                            + " ?, "
                            + " ENCRYPTION.encrypt(?,?), "
                            + " ENCRYPTION.encrypt(?,?), "
                            + " ENCRYPTION.encrypt(?,?), "
                            + " ENCRYPTION.encrypt(?,?), "
                            + " ENCRYPTION.encrypt(?,?),?)");
                    for (int i = 0; i < limite; i++) {
                        id++;
                        ObjSaldosMovimientosFA objSaldosMovimientosFA = (ObjSaldosMovimientosFA) saldosDeParticipantes.get((String) lista[id]);
                        //ObjParticipante objParticipante = epr.buscaParticipante(Integer.parseInt((String) lista[id]));
                        //sis.dat.DatInformacionParticipante dip = epr.traeInformacionParticipante(objParticipante.getIdParticipante());
                        DatInformacionParticipante dip = (DatInformacionParticipante) infoParticipantes.get((String) lista[id]);

                        ps.setInt(1, folio);
                        ps.setString(2, sis.neg.HerramientasStrings.ajustaANCaracteresTruncando(numContrato, 16, ' ', false));
                        ps.setString(3, contrasenia);//NUM_CONTRATO

                        //ps.setString(4, sis.neg.HerramientasStrings.ajustaANCaracteresTruncando(objParticipante.getNombre(), 64, ' ', false));
                        ps.setString(4, sis.neg.HerramientasStrings.ajustaANCaracteresTruncando(dip.getNombre(), 64, ' ', false));
                        ps.setString(5, contrasenia);

                        if (null != monto) {
                            if (((String) parametros.get("160")).equals("Si")) {
                                ps.setString(6, sis.neg.HerramientasStrings.ajustaANCaracteresTruncando("" + (Double.parseDouble(monto[i]) - comsion), 32, ' ', false));
                            } else {
                                ps.setString(6, sis.neg.HerramientasStrings.ajustaANCaracteresTruncando("" + (Double.parseDouble(monto[i])), 32, ' ', false));
                            }
                        } else {
                            if (tipoLiq.equals("Si")) {
                                ps.setString(6, sis.neg.HerramientasStrings.ajustaANCaracteresTruncando(String.valueOf(objSaldosMovimientosFA.getSaldo() - comsion - objSaldosMovimientosFA.aportacionExtraordinaria - objSaldosMovimientosFA.intAportacionExtraordinaria + objSaldosMovimientosFA.retiroExtraordinarias), 32, ' ', false));
                            } else {
                                ps.setString(6, sis.neg.HerramientasStrings.ajustaANCaracteresTruncando(String.valueOf(objSaldosMovimientosFA.getSaldoSinIntereses() - comsion - objSaldosMovimientosFA.aportacionExtraordinaria - objSaldosMovimientosFA.intAportacionExtraordinaria + objSaldosMovimientosFA.retiroExtraordinarias), 32, ' ', false));
                            }
                        }
                        ps.setString(7, contrasenia);//MONTO

                        //ps.setString(8, sis.neg.HerramientasStrings.ajustaANCaracteresTruncando(objParticipante.getClabe(), 32, ' ', false));
                        ps.setString(8, sis.neg.HerramientasStrings.ajustaANCaracteresTruncando(dip.getClabe(), 32, ' ', false));
                        ps.setString(9, contrasenia);//CLABE/CUENTA

                        ps.setString(10, sis.neg.HerramientasStrings.ajustaANCaracteresTruncando(dip.getBanco(), 64, ' ', false));
                        ps.setString(11, contrasenia);//BANCO

                        ps.setString(12, "PE");
                        /*
                        System.out.println("MbdLiquidaciones consulta: INSERT INTO FAHO_DISP_DETALLE (FOLIO,REF_NUM_CONTRATO,NOM_BENEFICIARIO,IMP_DISPERSION,CLABE_CUENTA,ID_BANCO,SIT_DETALLE) VALUES( " +
                        " "+folio+", " +
                        " ENCRYPTION.encrypt("+sis.neg.HerramientasStrings.ajustaANCaracteresTruncando(numContrato,16,' ',false)+","+contrasenia+"), " +
                        " ENCRYPTION.encrypt("+sis.neg.HerramientasStrings.ajustaANCaracteresTruncando(objParticipante.getNombre(),64,' ',false)+","+contrasenia+"), " +
                        " ENCRYPTION.encrypt("+sis.neg.HerramientasStrings.ajustaANCaracteresTruncando(String.valueOf(objSaldosMovimientosFA.getSaldo() - comsion - objSaldosMovimientosFA.aportacionExtraordinaria-objSaldosMovimientosFA.intAportacionExtraordinaria+objSaldosMovimientosFA.retiroExtraordinarias),32,' ',false)+","+contrasenia+"), " +
                        " ENCRYPTION.encrypt("+sis.neg.HerramientasStrings.ajustaANCaracteresTruncando(objParticipante.getClabe(),32,' ',false)+","+contrasenia+"), " +
                        " ENCRYPTION.encrypt("+sis.neg.HerramientasStrings.ajustaANCaracteresTruncando(dip.getBanco(),64,' ',false)+","+contrasenia+"),'PE'))");
                         */

                        ps.addBatch();
                    }
                    
    long t6 = System.currentTimeMillis();
    System.out.println("MbdLiquidaciones.java . Tiempo Insertando detalle de dispersion.: "+(t6-t5)+"ms");

                    error = "Ejecutando el conjunto de dispersiones con detalle.";

                    ps.executeBatch();
                    
    long t7 = System.currentTimeMillis();
    System.out.println("MbdLiquidaciones.java . Tiempo Ejecutando el conjunto de dispersiones con detalle.: "+(t7-t6)+"ms");
    
                    error = "Limpiando par&aacute;metros del batch.";

                    ps.clearParameters();
                    
                    //En caso de que no haya habido ningún error se manda vacío
                    error = "";
                } else {//Fin de la validación de la lista va vacía
                    error = "La lista de participantes va vacía";
                }
                
                try{
                    //Incrementando la secuencia en el número que haga falta
                    int ultimoFolioSecuencia = 1;
                    ps = conn.prepareStatement("select FONDOS.SQ01_FAHO_DISP_FOLIO.CURRVAL FROM DUAL");
                        rst = ps.executeQuery();
                        if (rst.next()) {
                            ultimoFolioSecuencia = rst.getInt(1);
                        }
                    while(ultimoFolioSecuencia<folio){
                        ps = conn.prepareStatement("select FONDOS.SQ01_FAHO_DISP_FOLIO.NEXTVAL FROM DUAL");
                        rst = ps.executeQuery();
                        if (rst.next()) {
                            ultimoFolioSecuencia = rst.getInt(1);
                        }
                    }
                }catch(SQLException sqle){
                    sqle.printStackTrace();
                }
                
            } else {//Fin del if si tiene folio
                error = "No se generó el folio";
            }
//            resultados.put("folio", String.valueOf(folio));
//            resultados.put("password", contrasenia);
            resultados.put("error", error);
            resultados.put("monto", String.valueOf(acumulado));

    long t8 = System.currentTimeMillis();
    System.out.println("MbdLiquidaciones.java . Tiempo total aplicarDispersiones2: "+(t8-t0)+"ms");
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        resultados.put("error", error);
        return resultados;
    }

    public int testObteniendoFolio() throws Exception {
        int folio = 0;
        try {
            ps = conn.prepareStatement("select SQ01_FAHO_DISP_FOLIO.NEXTVAL FROM DUAL");
            rst = ps.executeQuery();
            if (rst.next()) {
                folio = rst.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return folio;
    }
}