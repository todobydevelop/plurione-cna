package sis.mbd;

import java.sql.*;
import java.util.*;
import sis.obj.*;
import sis.neg.*;
import sis.dat.*;
import java.rmi.RemoteException;
import javax.naming.NamingException;
import org.apache.log4j.Logger;
import sis.ejb.EjbMovimientosRemote;

public class MbdPrepagos extends Mbd {

	private final  String QUERY_INSERTA_MOVIMIENTO="INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES(?,?,?,?,?,?,?) ";
	private final  String QUERY_GET_ID_CUENTA="SELECT cuentas.idCuenta \nFROM participantes,cuentas WHERE claveParticipante =? "+
											 "AND participantes.idGrupo =? AND participantes.estadoDeRegistro = 1 "+
											 "AND cuentas.idParticipante = participantes.idParticipante AND cuentas.plan =? "+
											 "AND cuentas.estatus = 1 order by cuentas.idCuenta desc";
   private final  String QUERY_GET_ID_CUENTA2="SELECT cuentas.idCuenta \nFROM participantes,cuentas WHERE participantes.idParticipante =? "+
											 "AND participantes.idGrupo =? AND participantes.estadoDeRegistro = 1 "+
											 "AND cuentas.idParticipante = participantes.idParticipante AND cuentas.plan =? order by cuentas.idCuenta desc";

	private final String QUERY_SUMA_TOTAL_MOVIMIENTOS_TRES_TIPOS="SELECT sum(monto) \nFROM movimientos WHERE idCuenta = ? AND (tipo = ? OR tipo = ? OR tipo =?) AND estadoDeRegistro = 1";
	private final String QUERY_SUMA_TOTAL_MOVIMIENTOS_DOS_TIPOS="SELECT sum(monto) \nFROM movimientos WHERE idCuenta = ? AND (tipo = ? OR tipo =?) AND estadoDeRegistro = 1";
	private final String QUERY_SUMA_TOTAL_MOVIMIENTOS_TRES_TIPOS_REF="SELECT sum(monto) \nFROM movimientos WHERE idCuenta = ? AND (tipo = ? OR tipo = ? OR tipo =?) AND estadoDeRegistro = 1 AND movimientos.saldo = ?";
	private final String QUERY_SUMA_TOTAL_MOVIMIENTOS_DOS_TIPOS_REF="SELECT sum(monto) \nFROM movimientos WHERE idCuenta = ? AND (tipo = ? OR tipo =?) AND estadoDeRegistro = 1 AND movimientos.saldo = ?";
        
        private final String QUERY_PARTICIPANTE_POR_CUENTA="SELECT participantes.idParticipante, participantes.nombreParticipante, participantes.fechaDeIngreso" +
										" \nFROM participantes,cuentas WHERE" +
										" participantes.estadoDeRegistro = 1 " +
										" AND cuentas.idCuenta = ? " +
										" AND participantes.idParticipante = cuentas.idParticipante" +
										" AND cuentas.estadoDeRegistro = 1" +
										" AND cuentas.estatus = 1 ";

        private final int MOV_PRESTAMO=1007;
	private final int MOV_PREPAGO_CAPITAL=1018;
	private final int MOV_PREPAGO_INTERESES=1019;
	private final int MOV_INT_PRESTAMO=1008;
	private final int MOV_INT_COMISION=1009;
	private final int MOV_PAGO_EXCEDIDO=1020;
	private final int MOV_APO_EMPLEADO=1002;
	private final int MOV_APO_VOLUNTARIA=1003;

	public MbdPrepagos() {
		super();
	}

	public double verificaPrestamosParticipante(String claveParticipante, int idGrupo, String plan, Hashtable parametros, int idReferencia, int validarReferencia) throws SQLException, NamingException {
		getConexion();
		double sumaMonto = 0.0;
		int idMovPrestamo = 0, idMovPrepagoCapital = 0, idMovPrepagoIntereses = 0, idMovIntPrestamo = 0, idMovComision = 0;
		int idCuenta = 0;
	//Se obtiene primero la cuenta, su adeudo de prestamos y despues, se le resta lo que ha pagado de ellos.
	if(plan.equals("1")||plan.equals("3")||plan.equals("4")){
		idMovPrestamo = MOV_PRESTAMO;
		idMovPrepagoCapital = MOV_PREPAGO_CAPITAL;
		idMovPrepagoIntereses = MOV_PREPAGO_INTERESES;
		idMovIntPrestamo = MOV_INT_PRESTAMO;
		idMovComision = MOV_INT_COMISION;
	}

		try {

			if(((String)parametros.get("82")).equals("claveParticipante")){
				ps = conn.prepareStatement(QUERY_GET_ID_CUENTA);
			}else{
				ps = conn.prepareStatement(QUERY_GET_ID_CUENTA2);
			}
			ps.setString(1, claveParticipante);
			ps.setInt(2, idGrupo);
			ps.setInt(3, Integer.parseInt(plan));

			rst = ps.executeQuery();
			if (rst.next()) {
                            idCuenta = rst.getInt(1);
			}


                        if(validarReferencia == 0){

                        ps=conn.prepareStatement(QUERY_SUMA_TOTAL_MOVIMIENTOS_DOS_TIPOS);
						ps.setInt(1,idCuenta);
						ps.setInt(2,idMovPrestamo);
						ps.setInt(3,idMovIntPrestamo);
						rst=ps.executeQuery();
						if (rst.next()) {
							sumaMonto = rst.getDouble(1);
						}
			ps=conn.prepareStatement(QUERY_SUMA_TOTAL_MOVIMIENTOS_DOS_TIPOS);
						ps.setInt(1,idCuenta);
						ps.setInt(2,idMovPrepagoCapital);
						ps.setInt(3,idMovPrepagoIntereses);
						rst=ps.executeQuery();
						if (rst.next()) {
							sumaMonto -= rst.getDouble(1);
						}

                        }else{

			ps=conn.prepareStatement(QUERY_SUMA_TOTAL_MOVIMIENTOS_DOS_TIPOS_REF);
						ps.setInt(1,idCuenta);
						ps.setInt(2,idMovPrestamo);
						ps.setInt(3,idMovIntPrestamo);
                                                ps.setInt(4,idReferencia);
						rst=ps.executeQuery();
						if (rst.next()) {
							sumaMonto = rst.getDouble(1);
						}
			ps=conn.prepareStatement(QUERY_SUMA_TOTAL_MOVIMIENTOS_DOS_TIPOS_REF);
						ps.setInt(1,idCuenta);
						ps.setInt(2,idMovPrepagoCapital);
						ps.setInt(3,idMovPrepagoIntereses);
                                                ps.setInt(4,idReferencia);
						rst=ps.executeQuery();
						if (rst.next()) {
							sumaMonto -= rst.getDouble(1);
						}
                      }

		} catch (SQLException e) {
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return sumaMonto;
	}

	public double verificaPrestamosParticipanteLista(String claveParticipante, int idGrupo, String plan, int idReferencia, int validarReferencia) throws SQLException, NamingException {
		getConexion();

		double sumaMonto = 0.0;
		int idMovPrestamo = 0, idMovPrepagoCapital = 0, idMovPrepagoIntereses = 0, idMovIntPrestamo = 0, idMovComision = 0;
		int idCuenta = 0;
	//Se obtiene primero la cuenta, su adeudo de prestamos y despues, se le resta lo que ha pagado de ellos.
	if(plan.equals("1")||plan.equals("3")||plan.equals("4")){
		idMovPrestamo = MOV_PRESTAMO;
		idMovPrepagoCapital = MOV_PREPAGO_CAPITAL;
		idMovPrepagoIntereses = MOV_PREPAGO_INTERESES;
		idMovIntPrestamo = MOV_INT_PRESTAMO;
		idMovComision = MOV_INT_COMISION;
	}

		try {

			ps = conn.prepareStatement(QUERY_GET_ID_CUENTA);

			ps.setString(1, claveParticipante);
			ps.setInt(2, idGrupo);
			ps.setInt(3, Integer.parseInt(plan));

			rst = ps.executeQuery();
			while (rst.next()) {
					idCuenta = rst.getInt(1);
			}

                        if(validarReferencia == 0){

                            			ps=conn.prepareStatement(QUERY_SUMA_TOTAL_MOVIMIENTOS_TRES_TIPOS);
						ps.setInt(1,idCuenta);
						ps.setInt(2,idMovPrestamo);
						ps.setInt(3,idMovIntPrestamo);
						ps.setInt(4,idMovComision);
						rst=ps.executeQuery();
						if (rst.next()) {
							sumaMonto = rst.getDouble(1);
						}
			ps=conn.prepareStatement(QUERY_SUMA_TOTAL_MOVIMIENTOS_DOS_TIPOS);
						ps.setInt(1,idCuenta);
						ps.setInt(2,idMovPrepagoCapital);
						ps.setInt(3,idMovPrepagoIntereses);
						rst=ps.executeQuery();
						if (rst.next()) {
							sumaMonto -= rst.getDouble(1);
						}

                        }else{
                            			ps=conn.prepareStatement(QUERY_SUMA_TOTAL_MOVIMIENTOS_TRES_TIPOS_REF);
						ps.setInt(1,idCuenta);
						ps.setInt(2,idMovPrestamo);
						ps.setInt(3,idMovIntPrestamo);
						ps.setInt(4,idMovComision);
                                                ps.setInt(5,idReferencia);
						rst=ps.executeQuery();
						if (rst.next()) {
							sumaMonto = rst.getDouble(1);
						}
			ps=conn.prepareStatement(QUERY_SUMA_TOTAL_MOVIMIENTOS_DOS_TIPOS_REF);
						ps.setInt(1,idCuenta);
						ps.setInt(2,idMovPrepagoCapital);
						ps.setInt(3,idMovPrepagoIntereses);
                                                ps.setInt(4,idReferencia);
						rst=ps.executeQuery();
						if (rst.next()) {
							sumaMonto -= rst.getDouble(1);
						}
                        }


		} catch (SQLException e) {
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return sumaMonto;
	}

	public void insertarPrepagosEnMovimientosSinPrestamo(Vector prepagos, int idGrupo, String plan) throws SQLException, RemoteException,
		NamingException {
		int tipo = 0, tipoInt = 0;
                int tipoPrepagoCapital = 0, tipoPrepagoIntereses = 0;
		Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
                
                EjbMovimientosRemote movs = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
                int tipoPrestamo = MOV_PRESTAMO;
                int tipoIntPrestamo = MOV_INT_PRESTAMO;
                
		if(plan.equals("1")||plan.equals("3")||plan.equals("4")){
			if(parametros.get("46").equals("0")){
				tipo = MOV_PAGO_EXCEDIDO;
                                tipoInt = 1021;
			}else if(parametros.get("46").equals("1")){
				tipo = MOV_APO_EMPLEADO;
                                tipoInt = 1005;
			}else if(parametros.get("46").equals("2")){
				tipo =this.MOV_APO_VOLUNTARIA;
                                tipoInt = 1006;
			}
			tipoPrepagoCapital = MOV_PREPAGO_CAPITAL;
			tipoPrepagoIntereses = MOV_PREPAGO_INTERESES;
		}

		try {
			for (int i = 0; i < prepagos.size(); i++) {
				int idCuenta = 0;
				ObjPrepago objPrepago = (ObjPrepago) prepagos.elementAt(i);
				idCuenta = objPrepago.getIdCuenta();

                                        insertaMovimiento(objPrepago.getFecha()+i+1, idCuenta, MOV_PAGO_EXCEDIDO, objPrepago.getMontoCapital()+objPrepago.getMontoIntereses() , objPrepago.getIdReferencia() );
                                /*
                                //PREPAGO INT. PRÉSTAMO CAPITAL
				if((objPrepago.getMontoIntereses()+prepagadoInt)>prestamoInt){
                                    if((prestamoInt-prepagadoInt) != 0){ //Para evitar movimientos con monto=0
                                        
                                        if(prestamoInt > prepagadoInt){//Si no se ha pagado más de lo que se debe
                                            insertaMovimiento(objPrepago.getFecha()+i, idCuenta, tipoPrepagoIntereses, prestamoInt-prepagadoInt, objPrepago.getIdReferencia() );
                                        }
                                        
                                        if(((String)parametros.get("184")).equals("Si")){
                                            insertaMovimientoH(objPrepago.getFecha()+i+1, idCuenta, tipoPrepagoIntereses, prestamoInt-prepagadoInt, objPrepago.getIdReferencia() );
                                        }
                                    }
                                
                                    if(prepagadoInt > prestamoInt){
                                        insertaMovimiento(objPrepago.getFecha()+i+2, idCuenta, tipo, objPrepago.getMontoIntereses(), objPrepago.getIdReferencia() );
                                    }else{
                                        insertaMovimiento(objPrepago.getFecha()+i+2, idCuenta, tipo, objPrepago.getMontoIntereses()-(prestamoInt-prepagadoInt), objPrepago.getIdReferencia() );
                                    }
                                    
                                } else {
                                    insertaMovimiento(objPrepago.getFecha()+i, idCuenta, tipoPrepagoIntereses, objPrepago.getMontoIntereses(), objPrepago.getIdReferencia() );
                                    if(((String)parametros.get("184")).equals("Si")){
                                        insertaMovimientoH(objPrepago.getFecha()+i+1, idCuenta, tipoPrepagoIntereses, objPrepago.getMontoIntereses(), objPrepago.getIdReferencia() );
                                    }
                                }
                                */
			}
		} catch (SQLException e) {
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

	public void insertarPrepagosEnMovimientosSinPrestamoArrayList(ArrayList prepagos, int idGrupo, String plan) throws SQLException, RemoteException,
		NamingException {
		int tipo = 0, tipoInt = 0;
                int tipoPrepagoCapital = 0, tipoPrepagoIntereses = 0;
		Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
                
                EjbMovimientosRemote movs = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
                int tipoPrestamo = MOV_PRESTAMO;
                int tipoIntPrestamo = MOV_INT_PRESTAMO;
                
		if(plan.equals("1")||plan.equals("3")||plan.equals("4")){
			if(parametros.get("46").equals("0")){
				tipo = MOV_PAGO_EXCEDIDO;
                                tipoInt = 1021;
			}else if(parametros.get("46").equals("1")){
				tipo = MOV_APO_EMPLEADO;
                                tipoInt = 1005;
			}else if(parametros.get("46").equals("2")){
				tipo =this.MOV_APO_VOLUNTARIA;
                                tipoInt = 1006;
			}
			tipoPrepagoCapital = MOV_PREPAGO_CAPITAL;
			tipoPrepagoIntereses = MOV_PREPAGO_INTERESES;
		}

		try {
			for (int i = 0; i < prepagos.size(); i++) {
				int idCuenta = 0;
				ObjPrepago objPrepago = (ObjPrepago) prepagos.get(i);
				idCuenta = objPrepago.getIdCuenta();

                                        insertaMovimiento(objPrepago.getFecha()+i+1, idCuenta, MOV_PAGO_EXCEDIDO, objPrepago.getMontoCapital()+objPrepago.getMontoIntereses() , objPrepago.getIdReferencia() );
                                
			}
		} catch (SQLException e) {
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

    public void insertarPrepagosEnMovimientosNormales(Vector prepagos,int idGrupo, String plan) throws SQLException, NamingException, RemoteException {

        int tipo = 0, tipoInt = 0;
        int tipoPrepagoCapital = 0, tipoPrepagoIntereses = 0;
        
        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

        EjbMovimientosRemote movs = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        int tipoPrestamo = MOV_PRESTAMO;
        int tipoIntPrestamo = MOV_INT_PRESTAMO;
                
        tipoPrepagoCapital = MOV_PREPAGO_CAPITAL;
        tipoPrepagoIntereses = MOV_PREPAGO_INTERESES;
        
        try{
            for(int i = 0; i < prepagos.size(); i++){
                int idCuenta = 0;
                ObjPrepago objPrepago = (ObjPrepago) prepagos.elementAt(i);
                idCuenta = objPrepago.getIdCuenta();

                double prestamo = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoPrestamo);
                double prestamoInt = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoIntPrestamo);
                double prepagado = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoPrepagoCapital);
                double prepagadoInt = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoPrepagoIntereses);
                                
                //PREPAGO PRÉSTAMO CAPITAL
                if((objPrepago.getMontoCapital()+prepagado)>prestamo){
                    if((prestamo-prepagado) != 0){ //Para evitar movimientos con monto=0
                                        
                        if(prestamo > prepagado){//Si no se ha pagado más de lo que se debe
                            insertaMovimiento(objPrepago.getFecha()+i, idCuenta, tipoPrepagoCapital, prestamo-prepagado, objPrepago.getIdReferencia() );
                        }
                        //<editor-fold defaultstate="collapsed" desc="Movimientos Historicos - Se podran quitar proximamente">
                        if(((String)parametros.get("184")).equals("Si")){
                            insertaMovimientoH(objPrepago.getFecha()+i+1, idCuenta, tipoPrepagoCapital, prestamo-prepagado, objPrepago.getIdReferencia() );
                        }
                        //</editor-fold>
                    }
                     
                    if(prepagado > prestamo){
                        insertaMovimiento(objPrepago.getFecha()+i+1, idCuenta, tipo, objPrepago.getMontoCapital(), objPrepago.getIdReferencia() );

                        
                    }else{
                        insertaMovimiento(objPrepago.getFecha()+i+1, idCuenta, tipo, objPrepago.getMontoCapital()-(prestamo-prepagado), objPrepago.getIdReferencia() );
                    }
                    
                }else{
                    insertaMovimiento(objPrepago.getFecha()+i, idCuenta, tipoPrepagoCapital, objPrepago.getMontoCapital(), objPrepago.getIdReferencia() );
                    //<editor-fold defaultstate="collapsed" desc="Movimientos Historicos - Se podran quitar proximamente">
                    if(((String)parametros.get("184")).equals("Si")){
                        insertaMovimientoH(objPrepago.getFecha()+i+1, idCuenta, tipoPrepagoCapital, objPrepago.getMontoCapital(), objPrepago.getIdReferencia() );
                    }
                    //</editor-fold>
                }
                                
                //PREPAGO INT. PRÉSTAMO CAPITAL
                if((objPrepago.getMontoIntereses()+prepagadoInt)>prestamoInt){
                    if((prestamoInt-prepagadoInt) != 0){ //Para evitar movimientos con monto=0
                                        
                        if(prestamoInt > prepagadoInt){//Si no se ha pagado más de lo que se debe
                            insertaMovimiento(objPrepago.getFecha()+i, idCuenta, tipoPrepagoIntereses, prestamoInt-prepagadoInt, objPrepago.getIdReferencia() );
                        }
                        //<editor-fold defaultstate="collapsed" desc="Movimientos Historicos - Se podran quitar proximamente">
                        if(((String)parametros.get("184")).equals("Si")){
                            insertaMovimientoH(objPrepago.getFecha()+i+1, idCuenta, tipoPrepagoIntereses, prestamoInt-prepagadoInt, objPrepago.getIdReferencia() );
                        }
                        //</editor-fold>
                    }
                    
                    if(prepagadoInt > prestamoInt){
                        insertaMovimiento(objPrepago.getFecha()+i+2, idCuenta, tipo, objPrepago.getMontoIntereses(), objPrepago.getIdReferencia() );
                    }else{
                        insertaMovimiento(objPrepago.getFecha()+i+2, idCuenta, tipo, objPrepago.getMontoIntereses()-(prestamoInt-prepagadoInt), objPrepago.getIdReferencia() );
                    }
                                    
                    
                }else{
                    insertaMovimiento(objPrepago.getFecha()+i, idCuenta, tipoPrepagoIntereses, objPrepago.getMontoIntereses(), objPrepago.getIdReferencia() );
                    //<editor-fold defaultstate="collapsed" desc="Movimientos Historicos - Se podran quitar proximamente">
                    if(((String)parametros.get("184")).equals("Si")){
                        insertaMovimientoH(objPrepago.getFecha()+i+1, idCuenta, tipoPrepagoIntereses, objPrepago.getMontoIntereses(), objPrepago.getIdReferencia() );
                    }
                    //</editor-fold>
                }
            }
        }catch (SQLException e){
            throw e;
        }finally{
            returnConexion(conn,ps,rst,stmt);
        }
    }

	public void insertarPrepagosEnMovimientosNormalesDefiniendoId(Vector prepagos,int idGrupo, String plan) throws SQLException, NamingException, RemoteException {
		int idCuenta = 0;
		double monto = 0.0;
		int tipoPrepagoCapital = 0, tipoPrepagoIntereses = 0;

                Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

		if(plan.equals("1")||plan.equals("3")||plan.equals("4")){
			tipoPrepagoCapital = MOV_PREPAGO_CAPITAL;
			tipoPrepagoIntereses =MOV_PREPAGO_INTERESES;
		}


		try {

                    getConexion();
                    //Obtener la máxima fecha de liquidación de un participante

                    int numeroDeReingresos = 0;
                    int idCuentaTemp = 0;
                    int ultimoIdPrestamo = 0;
                    int h=0;

                    sis.ejb.EjbPrestamosRemote ejbPr = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();

			for (int i = 0; i < prepagos.size(); i++) {
                                numeroDeReingresos = 0;
				monto = 0.0;
				ObjPrepago objPrepago = (ObjPrepago) prepagos.elementAt(i);
				idCuenta = objPrepago.getIdCuenta();
				monto=objPrepago.getMontoCapital();
                                //Verificar si el prepago es para un participante liquidado para no
                                //asignarlo de forma erronea

                                //Aqui se sabe que el pago si será para un participante Activo
                               if(objPrepago.getFecha() > objPrepago.getFechaIngresoAlPlan() ){
				if(monto!=0.0){

                                    //Se obtiene el saldo actual de capital de cada uno de sus préstamos
                                    Vector prestamos = ejbPr.obtenerInfGralPrestamos(idGrupo,2,objPrepago.getIdParticipante(),plan,"prestamos.id ASC","2");

                                    for(int j=0; j<prestamos.size(); j++){
                                        ObjInfoGralPrestamo oip = (ObjInfoGralPrestamo)prestamos.elementAt(j);


                                        if( (oip.getMonto() - oip.getMontoPagoCapital()) < 0){ //Si el prestamo aun no se ha terminado de pagar
                                               //100 -1000
                                                 //-900 >0 NO

                                            //El monto NO sobrepasa lo que se debe?
                                            if( monto < (oip.getMonto()-oip.getMontoPagoCapital())){
                                                insertaMovimiento(objPrepago.getFecha()+j, idCuenta, tipoPrepagoCapital, monto, oip.getIdPrestamo() );
                                                if(((String)parametros.get("184")).equals("Si")){
                                                    insertaMovimientoH(objPrepago.getFecha()+j+1, idCuenta, tipoPrepagoCapital, monto, oip.getIdPrestamo() );
                                                }
                                                monto -= monto;
                                            }else{
                                                insertaMovimiento(objPrepago.getFecha()+j, idCuenta, tipoPrepagoCapital, (oip.getMonto()-oip.getMontoPagoCapital()), oip.getIdPrestamo() );
                                                if(((String)parametros.get("184")).equals("Si")){
                                                    insertaMovimientoH(objPrepago.getFecha()+j+1, idCuenta, tipoPrepagoCapital, (oip.getMonto()-oip.getMontoPagoCapital()), oip.getIdPrestamo() );
                                                }
                                                monto -= (oip.getMonto()-oip.getMontoPagoCapital());
                                            }

                                            //Si aun sobro dinero para ese prestamo, se paga su interes de Préstamo
                                            if(monto>0){
                                            if(oip.getSaldoIntPrestamo() > monto){
                                                insertaMovimiento(objPrepago.getFecha()+j, idCuenta, tipoPrepagoIntereses, monto, oip.getIdPrestamo() );
                                                if(((String)parametros.get("184")).equals("Si")){
                                                    insertaMovimientoH(objPrepago.getFecha()+j+1, idCuenta, tipoPrepagoIntereses, monto, oip.getIdPrestamo() );
                                                }
                                                monto -= monto;
                                            }else{
                                                insertaMovimiento(objPrepago.getFecha()+j, idCuenta, tipoPrepagoIntereses, oip.getSaldoIntPrestamo(), oip.getIdPrestamo() );
                                                if(((String)parametros.get("184")).equals("Si")){
                                                    insertaMovimiento(objPrepago.getFecha()+j+1, idCuenta, tipoPrepagoIntereses, oip.getSaldoIntPrestamo(), oip.getIdPrestamo() );
                                                }
                                                monto -= oip.getSaldoIntPrestamo();
                                            }
                                            }

                                        }
                                        ultimoIdPrestamo = oip.getIdPrestamo();
                                        h=j;
                                        if(monto == 0)break;

                                    }
                                    h++;
                                    if(monto>0){
                                        insertaMovimiento(objPrepago.getFecha()+h, idCuenta, 1020, monto, ultimoIdPrestamo );
                                        if(((String)parametros.get("184")).equals("Si")){
                                            insertaMovimiento(objPrepago.getFecha()+h+1, idCuenta, 1020, monto, ultimoIdPrestamo );
                                        }
                                    }

                                    
                                        

                                }

                                monto = objPrepago.getMontoIntereses();
                                if(monto!=0.0){

                                    //Se obtiene el saldo actual de capital de cada uno de sus préstamos
                                    Vector prestamos = ejbPr.obtenerInfGralPrestamos(idGrupo,2,objPrepago.getIdParticipante(),plan,"prestamos.id ASC","2");

                                    for(int j=0; j<prestamos.size(); j++){
                                        ObjInfoGralPrestamo oip = (ObjInfoGralPrestamo)prestamos.elementAt(j);
                                        if((monto - oip.getSaldoIntPrestamo()) < 0){ //Si el prestamo aun no se ha terminado de pagar

                                            //El monto NO sobrepasa lo que se debe?
                                            if( monto > (oip.getSaldoIntPrestamo() - oip.getMontoPagoInteres())){
                                                insertaMovimiento(objPrepago.getFecha()+j, idCuenta, tipoPrepagoIntereses, (oip.getSaldoIntPrestamo() - oip.getMontoPagoInteres()) , oip.getIdPrestamo() );
                                                if(((String)parametros.get("184")).equals("Si")){
                                                    insertaMovimiento(objPrepago.getFecha()+j+1, idCuenta, tipoPrepagoIntereses, (oip.getSaldoIntPrestamo() - oip.getMontoPagoInteres()) , oip.getIdPrestamo() );
                                                }
                                                monto -= (oip.getSaldoIntPrestamo() - oip.getMontoPagoInteres());
                                            }else{
                                                insertaMovimiento(objPrepago.getFecha()+j, idCuenta, tipoPrepagoIntereses, monto, oip.getIdPrestamo() );
                                                if(((String)parametros.get("184")).equals("Si")){
                                                    insertaMovimiento(objPrepago.getFecha()+j+1, idCuenta, tipoPrepagoIntereses, monto, oip.getIdPrestamo() );
                                                }
                                                monto -= monto;
                                            }


                                        }
                                        ultimoIdPrestamo = oip.getIdPrestamo();
                                         h=j;
                                        if(monto == 0)break;
                                    }
                                    h++;
                                    if(monto>0){
                                        insertaMovimiento(objPrepago.getFecha()+i, idCuenta, 1021, monto, ultimoIdPrestamo );
                                        if(((String)parametros.get("184")).equals("Si")){
                                            insertaMovimiento(objPrepago.getFecha()+i+1, idCuenta, 1021, monto, ultimoIdPrestamo );
                                        }
                                    }




                                }

                                }else{
                               

                                }
			}
		} catch (SQLException e) {
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

	public void ajustarPagosDeInteresesDePrestamo(int idGrupo, String plan) throws SQLException, NamingException, RemoteException {
		int idCuenta = 0;
		double monto = 0.0;
		int tipoPrepagoCapital = 0, tipoPrepagoIntereses = 0;


		if(plan.equals("1")||plan.equals("3")||plan.equals("4")){
			tipoPrepagoCapital = MOV_PREPAGO_CAPITAL;
			tipoPrepagoIntereses =MOV_PREPAGO_INTERESES;
		}


		try {

                    getConexion();
                    //Obtener la máxima fecha de liquidación de un participante

                    int numeroDeReingresos = 0;
                    int idCuentaTemp = 0;
                    int ultimoIdPrestamo = 0;
                    int h=0;

                    sis.ejb.EjbPrestamosRemote ejbPr = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();

                    Vector prestamos = ejbPr.obtenerIdsParticipantesConPrestamo(idGrupo,plan);

                    for(int i=0; i<prestamos.size(); i++){
                        int idParticipante = Integer.parseInt((String)prestamos.get(i));
                        Vector prestamosParticipante = ejbPr.obtenerInfGralPrestamos(idGrupo,2,idParticipante,plan,"prestamos.id DESC","2");

                    }

		} catch (SQLException e) {
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}


    public void insertarPrepagosEnMovimientosExcedido(Vector prepagos, int idGrupo, String plan) throws SQLException, RemoteException, NamingException{

        int idCuenta = 0;
	double  saldoRestante = 0.0, deuda = 0.0,restante = 0.0;
        
	int tipoPrepagoCapital = 0, tipoPrepagoIntereses = 0;
	int tipo = 0;
        
        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

        EjbMovimientosRemote movs = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        int tipoPrestamo = MOV_PRESTAMO;
        int tipoIntPrestamo = MOV_INT_PRESTAMO;
        tipo = MOV_PAGO_EXCEDIDO;
        tipoPrepagoCapital = MOV_PREPAGO_CAPITAL;
        tipoPrepagoIntereses = MOV_PREPAGO_INTERESES;        
        
        try{
            for(int i = 0; i < prepagos.size(); i++){
                idCuenta = 0;
                ObjPrepago objPrepago = (ObjPrepago) prepagos.elementAt(i);
                idCuenta = objPrepago.getIdCuenta();
                
                restante = 0;
                saldoRestante = 0;
                deuda = 0;
                double prestamo = 0;
                double prestamoInt = 0;
                double prepagado = 0;
                double prepagadoInt = 0;

                if(((String)(parametros.get("168"))).equals("Si")){
                    prestamo = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoPrestamo,objPrepago.getIdReferencia());
                    prestamoInt = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoIntPrestamo,objPrepago.getIdReferencia());
                    prepagado = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoPrepagoCapital,objPrepago.getIdReferencia());
                    prepagadoInt = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoPrepagoIntereses,objPrepago.getIdReferencia());
                }else{
                    prestamo = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoPrestamo);
                    prestamoInt = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoIntPrestamo);
                    prepagado = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoPrepagoCapital);
                    prepagadoInt = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoPrepagoIntereses);
                }
                                
                restante += objPrepago.getMontoCapital();
                
                //PREPAGO PRÉSTAMO CAPITAL
                if((objPrepago.getMontoCapital()+prepagado)>prestamo){
                    /*Si lo que se va a pagar más lo pagado sobrepasan al prestamo*/
                    
                    if((prestamo-prepagado) > 0){ //Para evitar movimientos con monto=0
                        
                        insertaMovimiento(objPrepago.getFecha()+i, idCuenta, tipoPrepagoCapital, prestamo-prepagado, objPrepago.getIdReferencia() );
                        
                        restante -= (prestamo-prepagado);
                        prepagado += prestamo-prepagado;
                        saldoRestante = objPrepago.getMontoCapital()-(prestamo-prepagado);
                    }
                    
                    //Se debe intereses de prestamo
                    deuda = prestamoInt-prepagadoInt;
                    
                    if(deuda > 0 & restante<deuda){
                        if(restante != 0){
                            insertaMovimiento(objPrepago.getFecha()+i+1, idCuenta, tipoPrepagoIntereses, restante, objPrepago.getIdReferencia() );
                            prepagadoInt += restante;
                            restante = 0;
                        }
                    }else {
                        if(deuda > 0){
                            insertaMovimiento(objPrepago.getFecha()+i+2, idCuenta, tipoPrepagoIntereses, deuda, objPrepago.getIdReferencia() );
                            prepagadoInt += deuda;
                            restante -= deuda;
                        }
                        if((saldoRestante-deuda) != 0){
                            insertaMovimiento(objPrepago.getFecha()+i+3, idCuenta, tipo, restante, objPrepago.getIdReferencia() );
                        }
                    }
                    
                }else{
                    if(objPrepago.getMontoCapital() != 0){
                        insertaMovimiento(objPrepago.getFecha()+i+4, idCuenta, tipoPrepagoCapital, objPrepago.getMontoCapital(), objPrepago.getIdReferencia() );
                        prepagado += objPrepago.getMontoCapital();
                    }
                    
                }
                
                saldoRestante = 0;
                deuda = 0;
                
                //PREPAGO INT. PRÉSTAMO CAPITAL
                if(objPrepago.getMontoIntereses() > 0){
                if((objPrepago.getMontoIntereses()+prepagadoInt)>prestamoInt){
                    /*Si lo que se va a pagar más lo pagado sobrepasan al interes de prestamo*/
                    
                    if(prestamoInt == 0){
                        saldoRestante = objPrepago.getMontoIntereses();
                    }else{
                        
                    if((prestamoInt-prepagadoInt) > 0){ //Para evitar movimientos con monto=0
                        insertaMovimiento(objPrepago.getFecha()+i+5, idCuenta, tipoPrepagoIntereses, prestamoInt-prepagadoInt, objPrepago.getIdReferencia() );
                        saldoRestante = objPrepago.getMontoIntereses()-(prestamoInt-prepagadoInt);
                    }else{
                        saldoRestante = objPrepago.getMontoIntereses();
                    }
                    }
                    
                    //Se debe capital
                    deuda = prestamo-prepagado;
                    
                    if(deuda > 0 & saldoRestante<deuda){
                        if(saldoRestante != 0){
                            insertaMovimiento(objPrepago.getFecha()+i+6, idCuenta, tipoPrepagoCapital, saldoRestante, objPrepago.getIdReferencia() );
                        }
                    }else{
                        if(deuda !=0){
                            insertaMovimiento(objPrepago.getFecha()+i+7, idCuenta, tipoPrepagoCapital, deuda, objPrepago.getIdReferencia() );
                        }
                        if((saldoRestante-deuda) != 0){
                            insertaMovimiento(objPrepago.getFecha()+i+8, idCuenta, tipo, saldoRestante-deuda, objPrepago.getIdReferencia() );
                        }
                    }
                    
                }else{
                    if(objPrepago.getMontoIntereses() != 0){
                        insertaMovimiento(objPrepago.getFecha()+i+9, idCuenta, tipoPrepagoIntereses, objPrepago.getMontoIntereses(), objPrepago.getIdReferencia() );
                    }
                }
                }  
            }
        }catch (SQLException e){
            throw e;
        }finally{
            returnConexion(conn,ps,rst,stmt);
        }
    }


    public void insertarPrepagosEnMovimientosExcedidoArrayList(ArrayList prepagos, int idGrupo, String plan) throws SQLException, RemoteException, NamingException{

        int idCuenta = 0;
	double  saldoRestante = 0.0, deuda = 0.0,restante = 0.0;
        
	int tipoPrepagoCapital = 0, tipoPrepagoIntereses = 0;
	int tipo = 0;
        
        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

        EjbMovimientosRemote movs = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        int tipoPrestamo = MOV_PRESTAMO;
        int tipoIntPrestamo = MOV_INT_PRESTAMO;
        tipo = MOV_PAGO_EXCEDIDO;
        tipoPrepagoCapital = MOV_PREPAGO_CAPITAL;
        tipoPrepagoIntereses = MOV_PREPAGO_INTERESES;        
        
        try{
            for(int i = 0; i < prepagos.size(); i++){
                idCuenta = 0;
                ObjPrepago objPrepago = (ObjPrepago) prepagos.get(i);
                idCuenta = objPrepago.getIdCuenta();
                
                restante = 0;
                saldoRestante = 0;
                deuda = 0;
                double prestamo = 0;
                double prestamoInt = 0;
                double prepagado = 0;
                double prepagadoInt = 0;

                if(((String)(parametros.get("168"))).equals("Si")){
                    prestamo = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoPrestamo,objPrepago.getIdReferencia());
                    prestamoInt = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoIntPrestamo,objPrepago.getIdReferencia());
                    prepagado = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoPrepagoCapital,objPrepago.getIdReferencia());
                    prepagadoInt = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoPrepagoIntereses,objPrepago.getIdReferencia());
                }else{
                    prestamo = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoPrestamo);
                    prestamoInt = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoIntPrestamo);
                    prepagado = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoPrepagoCapital);
                    prepagadoInt = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoPrepagoIntereses);
                }
                                
                restante += objPrepago.getMontoCapital();
                
                //PREPAGO PRÉSTAMO CAPITAL
                if((objPrepago.getMontoCapital()+prepagado)>prestamo){
                    /*Si lo que se va a pagar más lo pagado sobrepasan al prestamo*/
                    
                    if((prestamo-prepagado) > 0){ //Para evitar movimientos con monto=0
                        
                        insertaMovimiento(objPrepago.getFecha()+i, idCuenta, tipoPrepagoCapital, prestamo-prepagado, objPrepago.getIdReferencia() );
                        
                        restante -= (prestamo-prepagado);
                        prepagado += prestamo-prepagado;
                        saldoRestante = objPrepago.getMontoCapital()-(prestamo-prepagado);
                    }
                    
                    //Se debe intereses de prestamo
                    deuda = prestamoInt-prepagadoInt;
                    
                    if(deuda > 0 & restante<deuda){
                        if(restante != 0){
                            insertaMovimiento(objPrepago.getFecha()+i+1, idCuenta, tipoPrepagoIntereses, restante, objPrepago.getIdReferencia() );
                            prepagadoInt += restante;
                            restante = 0;
                        }
                    }else {
                        if(deuda > 0){
                            insertaMovimiento(objPrepago.getFecha()+i+2, idCuenta, tipoPrepagoIntereses, deuda, objPrepago.getIdReferencia() );
                            prepagadoInt += deuda;
                            restante -= deuda;
                        }
                        if((saldoRestante-deuda) != 0){
                            insertaMovimiento(objPrepago.getFecha()+i+3, idCuenta, tipo, restante, objPrepago.getIdReferencia() );
                        }
                    }
                    
                }else{
                    if(objPrepago.getMontoCapital() != 0){
                        insertaMovimiento(objPrepago.getFecha()+i+4, idCuenta, tipoPrepagoCapital, objPrepago.getMontoCapital(), objPrepago.getIdReferencia() );
                        prepagado += objPrepago.getMontoCapital();
                    }
                    
                }
                
                saldoRestante = 0;
                deuda = 0;
                
                //PREPAGO INT. PRÉSTAMO CAPITAL
                if(objPrepago.getMontoIntereses() > 0){
                if((objPrepago.getMontoIntereses()+prepagadoInt)>prestamoInt){
                    /*Si lo que se va a pagar más lo pagado sobrepasan al interes de prestamo*/
                    
                    if(prestamoInt == 0){
                        saldoRestante = objPrepago.getMontoIntereses();
                    }else{
                        
                    if((prestamoInt-prepagadoInt) > 0){ //Para evitar movimientos con monto=0
                        insertaMovimiento(objPrepago.getFecha()+i+5, idCuenta, tipoPrepagoIntereses, prestamoInt-prepagadoInt, objPrepago.getIdReferencia() );
                        saldoRestante = objPrepago.getMontoIntereses()-(prestamoInt-prepagadoInt);
                    }else{
                        saldoRestante = objPrepago.getMontoIntereses();
                    }
                    }
                    
                    //Se debe capital
                    deuda = prestamo-prepagado;
                    
                    if(deuda > 0 & saldoRestante<deuda){
                        if(saldoRestante != 0){
                            insertaMovimiento(objPrepago.getFecha()+i+6, idCuenta, tipoPrepagoCapital, saldoRestante, objPrepago.getIdReferencia() );
                        }
                    }else{
                        if(deuda !=0){
                            insertaMovimiento(objPrepago.getFecha()+i+7, idCuenta, tipoPrepagoCapital, deuda, objPrepago.getIdReferencia() );
                        }
                        if((saldoRestante-deuda) != 0){
                            insertaMovimiento(objPrepago.getFecha()+i+8, idCuenta, tipo, saldoRestante-deuda, objPrepago.getIdReferencia() );
                        }
                    }
                    
                }else{
                    if(objPrepago.getMontoIntereses() != 0){
                        insertaMovimiento(objPrepago.getFecha()+i+9, idCuenta, tipoPrepagoIntereses, objPrepago.getMontoIntereses(), objPrepago.getIdReferencia() );
                    }
                }
                }  
            }
        }catch (SQLException e){
            throw e;
        }finally{
            returnConexion(conn,ps,rst,stmt);
        }
    }

	private void insertaMovimiento(long fecha, int idCuenta, int idTipoMovimiento, double monto, double idReferencia) throws SQLException,NamingException {
		getConexion();
				try{
					ps = conn.prepareStatement(QUERY_INSERTA_MOVIMIENTO);
					ps.setLong(1, fecha);
					ps.setInt(2, idCuenta);
					ps.setInt(3, idTipoMovimiento);
					ps.setDouble(4, monto);
					ps.setDouble(5, idReferencia);
					ps.setInt(6, 1);
                                        ps.setLong(7, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
					ps.executeUpdate();
				} catch (SQLException e) {
					throw e;
				} finally {
					returnConexion(conn,ps,rst,stmt);
		}
	}

	private void insertaMovimientoH(long fecha, int idCuenta, int idTipoMovimiento, double monto, double idReferencia) throws SQLException,NamingException {
		getConexion();
				try{
					ps = conn.prepareStatement(QUERY_INSERTA_MOVIMIENTO);
					ps.setLong(1, fecha);
					ps.setInt(2, idCuenta);
					ps.setInt(3, idTipoMovimiento);
					ps.setDouble(4, monto);
					ps.setDouble(5, idReferencia);
					ps.setInt(6, 4);
                                        ps.setLong(7, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
					ps.executeUpdate();
				} catch (SQLException e) {
					throw e;
				} finally {
					returnConexion(conn,ps,rst,stmt);
		}
	}

    public Vector fechasDePrepagos(int idCuenta, int idReferencia,long fecha,long fechaInicio) throws SQLException,NamingException {
        Vector resultado = new Vector();
        getConexion();

        try{
            stmt = conn.createStatement();
            String query = "SELECT movimientos.fecha FROM movimientos " +
                            " WHERE movimientos.idcuenta = " + idCuenta + " AND " +
                            " movimientos.estadoderegistro = 1 AND " +
                            " movimientos.tipo IN(1018,1019) AND " +
                            " movimientos.saldo = " + idReferencia + " AND fecha >= " + sis.neg.HerramientasFecha.obtenInicioDia(fechaInicio) + " AND fecha <= " + sis.neg.HerramientasFecha.obtenFinDia(fecha);
            rst = stmt.executeQuery(query);

            while(rst.next()){
                resultado.add(""+rst.getLong("fecha"));
            }

	}catch(SQLException e){
            e.printStackTrace();
        }finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return resultado;
    }

	public void PagoExcedidoPorCSV(int idGrupo, Vector elementoPagoExc, long fecha, String plan) throws SQLException, NamingException, RemoteException {

		try{
			getConexion();
			stmt = conn.createStatement();
			/*Inicializacion de los EJB*/
			sis.ejb.EjbParametrosRemote ejbParametrosRemote = new sis.ejb.AccesoEJB().inicializaEjbParametros();
                       Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

			ps = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");
			int idCuenta = 0;
			String numeroEmpleado	= ejbParametrosRemote.obtenParametroComercial(idGrupo,82);

			for(int i=0;i<elementoPagoExc.size();i++){
				DatPagoExcedido datPagoExc = (DatPagoExcedido)elementoPagoExc.elementAt(i);

				if(numeroEmpleado.equals("idParticipante")){
					consultaSQL = "SELECT cuentas.idCuenta FROM participantes,cuentas" +
								  " WHERE participantes.estadoDeRegistro = 1" +
								  " AND participantes.idParticipante = '" + datPagoExc.getIdParticipante() + "'" +
								  " AND participantes.idGrupo = " + idGrupo +
								  " AND participantes.idParticipante = cuentas.idParticipante" +
								  " AND participantes.estadoDeRegistro = 1" +
								  " AND (cuentas.estatus = 1 OR cuentas.estatus = 2)" +
								  " AND cuentas.estadoDeRegistro = 1" +
								  " AND cuentas.plan = '" + plan + "'";
				}else{
					consultaSQL = "SELECT cuentas.idCuenta FROM participantes,cuentas" +
								  " WHERE participantes.estadoDeRegistro = 1" +
								  " AND participantes.claveParticipante = '" + datPagoExc.getIdParticipante() + "'" +
								  " AND participantes.idGrupo = " + idGrupo +
								  " AND participantes.idParticipante = cuentas.idParticipante" +
								  " AND participantes.estadoDeRegistro = 1" +
								  " AND (cuentas.estatus = 1 OR cuentas.estatus = 2)" +
								  " AND cuentas.estadoDeRegistro = 1" +
								  " AND cuentas.plan = '" + plan + "'";
				}

				rst = stmt.executeQuery(consultaSQL);

				if(rst.next()){ idCuenta = rst.getInt(1); }

				if(datPagoExc.getCapital() != 0.0){
					insertaMovimientoPE(ps,fecha,""+idCuenta,1020,datPagoExc.getCapital(),0);
				}
				if(datPagoExc.getInteres() != 0.0){
					insertaMovimientoPE(ps,fecha, ""+idCuenta,1021,datPagoExc.getInteres(), 0);
				}
                        }
		}catch(Exception e){
			e.printStackTrace();
		}finally{
			returnConexion(conn,ps,rst,stmt);
		}
	}

	public void insertaMovimientoPE(PreparedStatement ps, long fecha,String idCuenta,int idTipoMovimiento,double monto,double saldo) throws SQLException, NamingException, RemoteException{
		ps.setLong(1,fecha);
		ps.setString(2,idCuenta);
		ps.setInt(3,idTipoMovimiento);
		ps.setDouble(4,monto);
		ps.setDouble(5,0);
                ps.setLong(6, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
		ps.executeUpdate();
	}

    //NUEVO ELEMENTO PARA PAGOS POR ARCHIVO
    public ArrayList traerElementosDeSolicitudPago(int idArchivo, int idGrupo, int estatus) throws SQLException, RemoteException, NamingException {
        ArrayList listaArchivosSolicitud = new ArrayList();
        ArrayList listaArchivosSolicitudConPago = new ArrayList();
        getConexion();
        
        try {
            stmt = conn.createStatement();
            ps = conn.prepareStatement("SELECT ID_PARTICIPANTE,FECHA_APLICACION,PAGO_CAPITAL,PAGO_INTERES,ID_PRESTAMO FROM FONDOS.VERIFICACION_PAGOS WHERE ID_ARCHIVO=? AND ESTATUS=?");

            ps.setInt(1, idArchivo);
            ps.setInt(2, estatus);
            rst = ps.executeQuery();
            while (rst.next()) {
                ObjElementoPago objElementoPago = new ObjElementoPago();
                objElementoPago.setIdArchivo(idArchivo);
                objElementoPago.setClaveParticipante(rst.getString(1));
                objElementoPago.setFechaAplicacion(rst.getTimestamp(2).getTime());
                objElementoPago.setPagoCapital(rst.getDouble(3));
                objElementoPago.setPagoInteres(rst.getDouble(4));
                objElementoPago.setIdPrestamo(rst.getInt(5));

                listaArchivosSolicitud.add(objElementoPago);
              
            }

            //Se obtiene primero la cuenta, su adeudo de prestamos y despues, se le resta lo que ha pagado de ellos.
            int idMovPrestamo = MOV_PRESTAMO;
            int idMovPrepagoCapital = MOV_PREPAGO_CAPITAL;
            int idMovPrepagoIntereses = MOV_PREPAGO_INTERESES;
            int idMovIntPrestamo = MOV_INT_PRESTAMO;

            for (int i=0; i<listaArchivosSolicitud.size(); i++) {
                ObjElementoPago objElementoPago = (ObjElementoPago) listaArchivosSolicitud.get(i);
                double sumaMonto = 0.0;
                int idCuenta = 0;
                int idParticipante = 0;
                String nombreParticipante = "";
                long fechaIngreso = 0;
                
                ps = conn.prepareStatement(QUERY_GET_ID_CUENTA2);
                ps.setString(1, objElementoPago.getClaveParticipante());
                ps.setInt(2, idGrupo);
                ps.setInt(3, 3);//plan

                rst = ps.executeQuery();
                if (rst.next()) {
                    idCuenta = rst.getInt(1);
                }
                
                ps = conn.prepareStatement(QUERY_PARTICIPANTE_POR_CUENTA);
                ps.setInt(1, idCuenta);

                rst = ps.executeQuery();
                if (rst.next()) {
                    idParticipante = rst.getInt(1);
                    nombreParticipante = rst.getString(2);
                    fechaIngreso = rst.getLong(3);
                }

                ps = conn.prepareStatement(QUERY_SUMA_TOTAL_MOVIMIENTOS_DOS_TIPOS_REF);
                ps.setInt(1, idCuenta);
                ps.setInt(2, idMovPrestamo);
                ps.setInt(3, idMovIntPrestamo);
                ps.setInt(4, objElementoPago.getIdPrestamo());
                rst = ps.executeQuery();
                if (rst.next()) {
                    sumaMonto = rst.getDouble(1);
                }
                
                ps = conn.prepareStatement(QUERY_SUMA_TOTAL_MOVIMIENTOS_DOS_TIPOS_REF);
                ps.setInt(1, idCuenta);
                ps.setInt(2, idMovPrepagoCapital);
                ps.setInt(3, idMovPrepagoIntereses);
                ps.setInt(4, objElementoPago.getIdPrestamo());
                rst = ps.executeQuery();
                if (rst.next()) {
                    sumaMonto -= rst.getDouble(1);
                }
                
                objElementoPago.setIdCuenta(idCuenta);
                objElementoPago.setIdParticipante(idParticipante);
                objElementoPago.setNombreParticipante(nombreParticipante);
                objElementoPago.setFechaIngreso(fechaIngreso);
                listaArchivosSolicitudConPago.add(objElementoPago);
            }

        } catch (SQLException e) {
            Logger.getLogger(MbdPrepagos.class).error("Error Consulta traerElementosDeSolicitudPago : " + consultaSQL, e);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return listaArchivosSolicitudConPago;
    }

    public void insertarPrepagosEnMovimientosSinPrestamoBatch(ArrayList prepagos, int idGrupo, String plan,int idArchivo) throws SQLException, RemoteException,
            NamingException {
        int tipo = 0, tipoInt = 0;
        int tipoPrepagoCapital = 0, tipoPrepagoIntereses = 0;
        PreparedStatement psCambiarEstatusElementosPagos = null;
        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

        EjbMovimientosRemote movs = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        int tipoPrestamo = MOV_PRESTAMO;
        int tipoIntPrestamo = MOV_INT_PRESTAMO;

        if (plan.equals("1") || plan.equals("3") || plan.equals("4")) {
            if (parametros.get("46").equals("0")) {
                tipo = MOV_PAGO_EXCEDIDO;
                tipoInt = 1021;
            } else if (parametros.get("46").equals("1")) {
                tipo = MOV_APO_EMPLEADO;
                tipoInt = 1005;
            } else if (parametros.get("46").equals("2")) {
                tipo = this.MOV_APO_VOLUNTARIA;
                tipoInt = 1006;
            }
            tipoPrepagoCapital = MOV_PREPAGO_CAPITAL;
            tipoPrepagoIntereses = MOV_PREPAGO_INTERESES;
        }
getConexion();
        try {
            for (int i=0; i<prepagos.size(); i++) {
                ObjPrepago objPrepago = (ObjPrepago) prepagos.get(i);
                int idCuenta = 0;
                idCuenta = objPrepago.getIdCuenta();

                insertaMovimientoConFechaAplicacion(objPrepago.getFecha() + i + 1, idCuenta, MOV_PAGO_EXCEDIDO, objPrepago.getMontoCapital() + objPrepago.getMontoIntereses(), objPrepago.getIdReferencia());
                 psCambiarEstatusElementosPagos = conn.prepareStatement("UPDATE FONDOS.VERIFICACION_PAGOS SET ESTATUS=? WHERE ID_ARCHIVO=?");
            }
            psCambiarEstatusElementosPagos.setInt(1, NegConstantes.SolicitudAportacion.ELEMENTO_APORTADO);
                        psCambiarEstatusElementosPagos.setInt(2, idArchivo);
                        psCambiarEstatusElementosPagos.executeUpdate();
        } catch (SQLException e) {
            Logger.getLogger(MbdPrepagos.class).error("Error en metodo: insertarPrepagosEnMovimientosSinPrestamo( Vector prepagos," + idGrupo + "," + plan + ") cause:" + e.getMessage(), e);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
             returnConexion(conn, psCambiarEstatusElementosPagos, rst, stmt);
        }
    }
    
    public void insertarPrepagosEnMovimientosExcedidoBatch(ArrayList prepagos, int idGrupo, String plan,int idArchivo) throws SQLException, RemoteException, NamingException {

        String queVaHaciendo = "MbdPrepagos.insertarPrepagosEnMovimientosExcedidoBatch -> Grupo "+idGrupo+", archivo: "+idArchivo+"\n\n";
        int idCuenta = 0;
        double saldoRestante = 0.0, deuda = 0.0, restante = 0.0;

        int tipoPrepagoCapital = 0, tipoPrepagoIntereses = 0;
        int tipo = 0;
       PreparedStatement psCambiarEstatusElementosPagos = null;
        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

        EjbMovimientosRemote movs = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        int tipoPrestamo = MOV_PRESTAMO;
        int tipoIntPrestamo = MOV_INT_PRESTAMO;
        tipo = MOV_PAGO_EXCEDIDO;
        tipoPrepagoCapital = MOV_PREPAGO_CAPITAL;
        tipoPrepagoIntereses = MOV_PREPAGO_INTERESES;
getConexion();
        try {
            for (int i=0; i<prepagos.size(); i++) {
                ObjPrepago objPrepago = (ObjPrepago) prepagos.get(i);
                idCuenta = 0;
                idCuenta = objPrepago.getIdCuenta();

                restante = 0;
                saldoRestante = 0;
                deuda = 0;
                double prestamo = 0;
                double prestamoInt = 0;
                double prepagado = 0;
                double prepagadoInt = 0;

                if (((String) (parametros.get("168"))).equals("Si")) {
                    prestamo = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoPrestamo, objPrepago.getIdReferencia());
                    prestamoInt = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoIntPrestamo, objPrepago.getIdReferencia());
                    prepagado = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoPrepagoCapital, objPrepago.getIdReferencia());
                    prepagadoInt = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoPrepagoIntereses, objPrepago.getIdReferencia());
                } else {
                    prestamo = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoPrestamo);
                    prestamoInt = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoIntPrestamo);
                    prepagado = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoPrepagoCapital);
                    prepagadoInt = movs.obtenSaldoCuentaPorTipo(idCuenta, tipoPrepagoIntereses);
                }
                queVaHaciendo+=" -> Participante con cuenta: "+idCuenta+", prestamo="+prestamo+", prestamoInt="+prestamoInt+", prepagado="+prepagado+", prepagadoInt="+prepagadoInt;

                restante += objPrepago.getMontoCapital();
                 psCambiarEstatusElementosPagos = conn.prepareStatement("UPDATE FONDOS.VERIFICACION_PAGOS SET ESTATUS=? WHERE ID_ARCHIVO=?");
                //PREPAGO PRÉSTAMO CAPITAL
                if ((objPrepago.getMontoCapital() + prepagado) > prestamo) {
                    /*Si lo que se va a pagar más lo pagado sobrepasan al prestamo*/
                    queVaHaciendo+=", (objPrepago.getMontoCapital() + prepagado) > prestamo";
                    if ((prestamo - prepagado) > 0) { //Para evitar movimientos con monto=0
                        insertaMovimientoConFechaAplicacion(objPrepago.getFecha() + i, idCuenta, tipoPrepagoCapital, prestamo - prepagado, objPrepago.getIdReferencia());
                        queVaHaciendo+=", insertando movimiento prestamo - prepagado";
                        restante -= (prestamo - prepagado);
                        prepagado += prestamo - prepagado;
                        saldoRestante = objPrepago.getMontoCapital() - (prestamo - prepagado);
                    }

                    //Se debe intereses de prestamo
                    deuda = prestamoInt - prepagadoInt;

                    if (deuda > 0 & restante < deuda) {
                        if (restante != 0) {
                            insertaMovimientoConFechaAplicacion(objPrepago.getFecha() + i + 1, idCuenta, tipoPrepagoIntereses, restante, objPrepago.getIdReferencia());
                            queVaHaciendo+=", insertando movimiento restante";
                            prepagadoInt += restante;
                            restante = 0;
                        }
                    } else {
                        if (deuda > 0) {
                            insertaMovimientoConFechaAplicacion(objPrepago.getFecha() + i + 2, idCuenta, tipoPrepagoIntereses, deuda, objPrepago.getIdReferencia());
                            queVaHaciendo+=", insertando movimiento deuda";
                            prepagadoInt += deuda;
                            restante -= deuda;
                        }
                        if ((saldoRestante - deuda) != 0) {
                            insertaMovimientoConFechaAplicacion(objPrepago.getFecha() + i + 3, idCuenta, tipo, restante, objPrepago.getIdReferencia());
                            queVaHaciendo+=", insertando movimiento restante";
                        }
                    }

                } else {
                    queVaHaciendo+=", (objPrepago.getMontoCapital() + prepagado) <= prestamo";
                    if (objPrepago.getMontoCapital() != 0) {
                        insertaMovimientoConFechaAplicacion(objPrepago.getFecha() + i + 4, idCuenta, tipoPrepagoCapital, objPrepago.getMontoCapital(), objPrepago.getIdReferencia());
                        queVaHaciendo+=", insertando movimiento objPrepago.getMontoCapital()";
                        prepagado += objPrepago.getMontoCapital();
                    }

                }

                saldoRestante = 0;
                deuda = 0;

                //PREPAGO INT. PRÉSTAMO CAPITAL
                if (objPrepago.getMontoIntereses() > 0) {
                    queVaHaciendo+=", objPrepago.getMontoIntereses() > 0";
                    if ((objPrepago.getMontoIntereses() + prepagadoInt) > prestamoInt) {
                        /*Si lo que se va a pagar más lo pagado sobrepasan al interes de prestamo*/
                    queVaHaciendo+=", (objPrepago.getMontoIntereses() + prepagadoInt) > prestamoInt";

                        if (prestamoInt == 0) {
                            saldoRestante = objPrepago.getMontoIntereses();
                        } else {

                            if ((prestamoInt - prepagadoInt) > 0) { //Para evitar movimientos con monto=0
                                insertaMovimientoConFechaAplicacion(objPrepago.getFecha() + i + 5, idCuenta, tipoPrepagoIntereses, prestamoInt - prepagadoInt, objPrepago.getIdReferencia());
                                saldoRestante = objPrepago.getMontoIntereses() - (prestamoInt - prepagadoInt);
                            } else {
                                saldoRestante = objPrepago.getMontoIntereses();
                            }
                        }

                        //Se debe capital
                        deuda = prestamo - prepagado;

                        if (deuda > 0 & saldoRestante < deuda) {
                            if (saldoRestante != 0) {
                                insertaMovimientoConFechaAplicacion(objPrepago.getFecha() + i + 6, idCuenta, tipoPrepagoCapital, saldoRestante, objPrepago.getIdReferencia());
                            }
                        } else {
                            if (deuda != 0) {
                                insertaMovimientoConFechaAplicacion(objPrepago.getFecha() + i + 7, idCuenta, tipoPrepagoCapital, deuda, objPrepago.getIdReferencia());
                            }
                            if ((saldoRestante - deuda) != 0) {
                                insertaMovimientoConFechaAplicacion(objPrepago.getFecha() + i + 8, idCuenta, tipo, saldoRestante - deuda, objPrepago.getIdReferencia());
                            }
                        }

                    } else {
                        if (objPrepago.getMontoIntereses() != 0) {
                            insertaMovimientoConFechaAplicacion(objPrepago.getFecha() + i + 9, idCuenta, tipoPrepagoIntereses, objPrepago.getMontoIntereses(), objPrepago.getIdReferencia());
                        }
                    }
                }
                queVaHaciendo+="\n";
                i++;
            }
                sis.neg.NegBitacora.insertaBitacora(1, 106, 1, idGrupo, new java.util.Date().getTime(), -999, queVaHaciendo, new java.util.Date().getTime(), new java.util.Date().getTime(), plan);
            psCambiarEstatusElementosPagos.setInt(1, NegConstantes.SolicitudAportacion.ELEMENTO_APORTADO);
                        psCambiarEstatusElementosPagos.setInt(2, idArchivo);
                        psCambiarEstatusElementosPagos.executeUpdate();
        } catch (SQLException e) {
            Logger.getLogger(MbdPrepagos.class).error("Error en metodo:insertarPrepagosEnMovimientosExcedido( Vector prepagos, int idGrupo, String plan) cause:" + e.getMessage(), e);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
                        returnConexion(conn, psCambiarEstatusElementosPagos, rst, stmt);

        }
    }

	private void insertaMovimientoConFechaAplicacion(long fecha, int idCuenta, int idTipoMovimiento, double monto, double idReferencia) throws SQLException,NamingException {
		
                                    
					ps = conn.prepareStatement(QUERY_INSERTA_MOVIMIENTO);
					ps.setLong(1, System.currentTimeMillis());
					ps.setInt(2, idCuenta);
					ps.setInt(3, idTipoMovimiento);
					ps.setDouble(4, monto);
					ps.setDouble(5, idReferencia);
					ps.setInt(6, 1);
                                        ps.setLong(7, fecha);
					ps.executeUpdate();
				
	}
}
