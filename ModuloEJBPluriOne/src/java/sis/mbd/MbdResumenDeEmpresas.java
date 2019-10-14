package sis.mbd;

import sis.obj.ObjResumenDeGrupos;
import sis.obj.ObjGrupo;
import java.io.*;
import java.rmi.RemoteException;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.*;
import java.text.*;
import javax.naming.NamingException;
import sis.neg.HerramientasFecha;

public class MbdResumenDeEmpresas extends Mbd {
	public MbdResumenDeEmpresas() {
	}

    public Vector obtieneInformacionGruposPP(int plan) throws SQLException, NamingException, SQLException {
        getConexion();

	stmt = conn.createStatement();

	Vector resultados = new Vector();

        try{

            sis.ejb.EjbCuentasRemote rcr = new sis.ejb.AccesoEJB().inicializaEjbCuentas();
            sis.ejb.EjbMovimientosRemote emr = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
            sis.ejb.EjbParametrosRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParametros();

            Hashtable hashNumParticipantes      = new Hashtable();
            Hashtable hashFechaActualizacion    = new Hashtable();
            Hashtable hashFechaAportacion       = new Hashtable();            
            
            rst = stmt.executeQuery("SELECT count(participantes.idParticipante),idGrupo FROM participantes,cuentas"+
                                    " WHERE participantes.estadoDeRegistro = 1" +
                                    " AND participantes.idParticipante = cuentas.idParticipante" +
                                    " AND cuentas.estadoDeRegistro = 1" +
                                    " AND cuentas.estatus = 1 " +
                                    " AND cuentas.plan = " + plan +
                                    " AND participantes.idGrupo IN(SELECT DISTINCT(grupos.idGrupo) FROM grupos,permisosGrupos,usuarios WHERE " +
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
                                        "                        AND usuarios.estadoderegistro = 1) GROUP BY idGrupo");
            while(rst.next()){
                hashNumParticipantes.put(""+rst.getInt(2),""+rst.getInt(1));
            }            
            
            rst = stmt.executeQuery("SELECT max(fecha),participantes.idGrupo FROM movimientos,cuentas,participantes" +
					" WHERE cuentas.idCuenta = movimientos.idCuenta" +
					" AND movimientos.estadoDeRegistro = 1" +
					" AND participantes.idGrupo IN(SELECT DISTINCT(grupos.idGrupo) FROM grupos,permisosGrupos,usuarios WHERE " +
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
                                        "                        AND usuarios.estadoderegistro = 1)" +
					" AND participantes.estadoDeRegistro = 1" +
					" AND cuentas.idParticipante = participantes.idParticipante" +
					" AND cuentas.estadoDeRegistro = 1" +
					" AND cuentas.plan= " + plan + " GROUP BY idGrupo");

            while(rst.next()){
                hashFechaActualizacion.put(""+rst.getInt(2),""+rst.getString(1));
            }            
            
                rst = stmt.executeQuery("SELECT max(fecha),idGrupo FROM movimientos,cuentas,participantes" +
					" WHERE cuentas.idCuenta = movimientos.idCuenta" +
					" AND movimientos.estadoDeRegistro = 1" +
                                        " AND movimientos.tipo IN(1,2,3,4,5) " +
					" AND participantes.idGrupo IN (SELECT DISTINCT(grupos.idGrupo) FROM grupos,permisosGrupos,usuarios WHERE " +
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
                                        "                        AND usuarios.estadoderegistro = 1)" + 
					" AND participantes.estadoDeRegistro = 1" +
					" AND cuentas.idParticipante = participantes.idParticipante" +
					" AND cuentas.estadoDeRegistro = 1" +
					" AND cuentas.plan= " + plan + " GROUP BY idGrupo");            

            while(rst.next()){
                hashFechaAportacion.put(""+rst.getInt(2),""+rst.getString(1));
            }
            
            Hashtable parametrosGrupo_005       = epr.obtenParametroComercialGrupos(5,plan);
            Hashtable parametrosGrupo_010       = epr.obtenParametroComercialGrupos(10,plan);
            Hashtable parametrosGrupo_014       = epr.obtenParametroComercialGrupos(14,plan);
            Hashtable parametrosGrupo_202       = epr.obtenParametroComercialGrupos(202,plan);
            Hashtable parametrosGrupo_203       = epr.obtenParametroComercialGrupos(203,plan);
            Hashtable hashFechaInicioFondo      = epr.obtenParametroComercialGrupos(3,plan);
            Hashtable hashBanco                 = epr.obtenParametroComercialGrupos(6,plan);
            Hashtable hashContrato              = epr.obtenParametroComercialGrupos(7,plan);
            Hashtable hashObservacionesInd      = epr.obtenParametroComercialGrupos(174,plan);
            Hashtable hashOperacion             = epr.obtenParametroComercialGrupos(166,plan);
            Hashtable hashClavesDePromotores    = epr.obtenParametroComercialGrupos(167,plan);
            Hashtable hashCorreoPromotor        = epr.obtenParametroComercialGrupos(168,plan);
            Hashtable hashNombreContactos       = epr.obtenParametroComercialGrupos(170,plan);
            Hashtable hashTelefonos             = epr.obtenParametroComercialGrupos(171,plan);
            Hashtable hashCorreoContacto        = epr.obtenParametroComercialGrupos(172,plan);
            Hashtable hashAportacionesMensuales = epr.obtenParametroComercialGrupos(175,plan);
            Hashtable hashSucursal              = epr.obtenParametroComercialGrupos(13,plan);
            Hashtable hashPromotor              = epr.obtenParametroComercialGrupos(12,plan);         
            
            Hashtable hashCuentaVirtual                 = rcr.obtenerSaldosCuentasEmpresaPlan(1,plan);
            
            rst = stmt.executeQuery("SELECT count(distinct(grupos.idGrupo)) FROM grupos,permisosGrupos,usuarios WHERE " +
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
            
            if(rst.next()){
                System.out.println("Empresas: " + rst.getInt(1));
            }
                
            
            
            rst = stmt.executeQuery("SELECT distinct(grupos.idGrupo),usuarios.nombre, grupos.nombre AS nombreEmpresa, grupos.estatus FROM grupos,permisosGrupos,usuarios WHERE " +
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
                                    "                        AND usuarios.estadoderegistro = 1 ORDER BY usuarios.nombre,nombreEmpresa");            
            
            int num = 1;
            while(rst.next()){
                
                ObjGrupo objGrupo = new ObjGrupo();
		objGrupo.setIdGrupo(rst.getInt(1));
                objGrupo.setAnalista(rst.getString(2));
		objGrupo.setNombre(rst.getString(3));
		objGrupo.setEstatus(rst.getInt(4));
                
                System.out.println("Es: " + num);
                System.out.println("Grupo: " + objGrupo.getIdGrupo());

                ObjResumenDeGrupos objResumenDeGrupos = new ObjResumenDeGrupos();
		objResumenDeGrupos.setIdGrupo(objGrupo.getIdGrupo());
		objResumenDeGrupos.setNombreGrupo(objGrupo.getNombre());
                
                if(null != hashNumParticipantes.get(""+objGrupo.getIdGrupo())){
                    objResumenDeGrupos.setNumeroDeParticipantes(Integer.parseInt((String)hashNumParticipantes.get(""+objGrupo.getIdGrupo())));
                }else{
                    objResumenDeGrupos.setNumeroDeParticipantes(0);
                }
		
                objResumenDeGrupos.setEjecutivoDeCuenta(objGrupo.getAnalista());
		objResumenDeGrupos.setPeriodicidad((String)parametrosGrupo_005.get(""+objGrupo.getIdGrupo()));
		objResumenDeGrupos.setFechaInicioFondo(Long.parseLong((String)hashFechaInicioFondo.get(""+objGrupo.getIdGrupo())));
		objResumenDeGrupos.setFechaFinFondo(0);
                objResumenDeGrupos.setContrato((String)hashContrato.get(""+objGrupo.getIdGrupo()));
                objResumenDeGrupos.setSucursal((String)hashSucursal.get(""+objGrupo.getIdGrupo()));
                objResumenDeGrupos.setPromotor((String)hashPromotor.get(""+objGrupo.getIdGrupo()));
                objResumenDeGrupos.setFechaUltimaAportacion(sis.neg.HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String)hashFechaAportacion.get(""+objGrupo.getIdGrupo()))));

                double cuentaVirtual                        = 0;
                
                if(null!=hashCuentaVirtual.get(""+objGrupo.getIdGrupo())){
                    cuentaVirtual = Double.parseDouble((String)hashCuentaVirtual.get(""+objGrupo.getIdGrupo()));
                }
                
                objResumenDeGrupos.setCuentaVirtual(cuentaVirtual);
                
                objResumenDeGrupos.setPromotorOperativo((String)parametrosGrupo_202.get(""+objGrupo.getIdGrupo()));
                objResumenDeGrupos.setEmpleadoReferenciador((String)parametrosGrupo_203.get(""+objGrupo.getIdGrupo()));
                
		resultados.addElement(objResumenDeGrupos);
                num++;
            }
        }catch(SQLException e){
            System.err.println("Error en sql: 0");
            e.printStackTrace();
            throw e;
        }catch(Exception e2){
            e2.printStackTrace();
        }

	finally{
            returnConexion(conn,ps,rst,stmt);
        }
    return resultados;
    }

    public void obtieneInformacionGruposFA(int plan) throws SQLException, NamingException, SQLException {
        getConexion();

	stmt = conn.createStatement();
        ResultSet rst2 =  null;
        PreparedStatement ps2 =  null;
        
        ps = conn.prepareStatement("SELECT max(movimientos.fecha) FROM movimientos WHERE " +
                                   " idCuenta IN(SELECT DISTINCT(idCuenta) FROM participantes,cuentas WHERE " +
                                   " participantes.estadoderegistro = 1 AND " +
                                   " participantes.idgrupo = ? AND " +
                                   " participantes.idparticipante = cuentas.idparticipante AND " +
                                   " cuentas.plan = ? AND " +
                                   " cuentas.estadoderegistro = 1 AND " +
                                   " cuentas.estatus = 1) AND " +
                                   " movimientos.estadoderegistro = 1");    
        
        ps2 = conn.prepareStatement("SELECT max(movimientos.fecha) FROM movimientos WHERE " +
                                   " idCuenta IN(SELECT DISTINCT(idCuenta) FROM participantes,cuentas WHERE " +
                                   " participantes.estadoderegistro = 1 AND " +
                                   " participantes.idgrupo = ? AND " +
                                   " participantes.idparticipante = cuentas.idparticipante AND " +
                                   " cuentas.plan = ? AND " +
                                   " cuentas.estadoderegistro = 1 AND " +
                                   " cuentas.estatus = 1) AND " +
                                   " movimientos.estadoderegistro = 1 AND " +
                                   " movimientos.tipo IN(1001,1002)");    
        

	Vector resultados = new Vector();
        
        sis.ejb.EjbCuentasRemote rcr = new sis.ejb.AccesoEJB().inicializaEjbCuentas();
        sis.ejb.EjbMovimientosRemote emr = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        sis.ejb.EjbParametrosRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParametros();

        String [] mecanicaIntereses = sis.neg.NegConstantes.mecanicaIntereses;

        try{
            
            Hashtable hashNumParticipantes      = new Hashtable();
                    
            rst = stmt.executeQuery("SELECT count(participantes.idParticipante),idGrupo FROM participantes,cuentas"+
                                    " WHERE participantes.estadoDeRegistro = 1" +
                                    " AND participantes.idParticipante = cuentas.idParticipante" +
                                    " AND cuentas.estadoDeRegistro = 1" +
                                    " AND cuentas.estatus = 1 " +
                                    " AND cuentas.plan = " + plan +
                                    " AND participantes.idGrupo IN(SELECT DISTINCT(grupos.idGrupo) FROM grupos,permisosGrupos,usuarios WHERE " +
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
                                        "                        AND usuarios.estadoderegistro = 1) GROUP BY idGrupo");
            while(rst.next()){
                hashNumParticipantes.put(""+rst.getInt(2),""+rst.getInt(1));
            }
            
            //Hashtable parametrosGrupo_010       = epr.obtenParametroComercialGrupos(10,plan); //Admite prestamos
            //Hashtable parametrosGrupo_008       = epr.obtenParametroComercialGrupos(8,plan); //Tasa aplicable
            //Hashtable parametrosGrupo_034       = epr.obtenParametroComercialGrupos(34,plan); //Mecanica cobro
            //Hashtable parametrosGrupo_069       = epr.obtenParametroComercialGrupos(69,plan); //Periodicidad prestamos
            //Hashtable hashBanco                 = epr.obtenParametroComercialGrupos(6,plan);
            //Hashtable hashObservacionesInd      = epr.obtenParametroComercialGrupos(174,plan);
            //Hashtable hashOperacion             = epr.obtenParametroComercialGrupos(166,plan);
            //Hashtable hashClavesDePromotores    = epr.obtenParametroComercialGrupos(167,plan);
            //Hashtable hashCorreoPromotor        = epr.obtenParametroComercialGrupos(168,plan);
            //Hashtable hashNombreContactos       = epr.obtenParametroComercialGrupos(170,plan);
            //Hashtable hashTelefonos             = epr.obtenParametroComercialGrupos(171,plan);
            //Hashtable hashCorreoContacto        = epr.obtenParametroComercialGrupos(172,plan);
            //Hashtable hashAportacionesMensuales = epr.obtenParametroComercialGrupos(175,plan);
            //Hashtable parametrosGrupo_014       = epr.obtenParametroComercialGrupos(14,plan);


            
            Hashtable parametrosGrupo_005       = epr.obtenParametroComercialGrupos(5,plan);
            Hashtable parametrosGrupo_202       = epr.obtenParametroComercialGrupos(202,plan);
            Hashtable parametrosGrupo_203       = epr.obtenParametroComercialGrupos(203,plan);
            Hashtable hashFechaInicioFondo      = epr.obtenParametroComercialGrupos(3,plan);
            Hashtable hashFechaFinFondo         = epr.obtenParametroComercialGrupos(2,plan);
            Hashtable hashContrato              = epr.obtenParametroComercialGrupos(7,plan);
            Hashtable hashSucursal              = epr.obtenParametroComercialGrupos(13,plan);
            Hashtable hashPromotor              = epr.obtenParametroComercialGrupos(12,plan);
            
            Hashtable hashCuentaVirtual = rcr.obtenerSaldosCuentasEmpresaPlan(1,plan);
            Hashtable hashInteresesPorRepartirAlFinalDeFondo = rcr.obtenerSaldosCuentasEmpresaPlan(2,plan);
            Hashtable hashPremioAlAhorro = rcr.obtenerSaldosCuentasEmpresaPlan(5,plan);
            Hashtable hashTotalesGrupoFA = emr.obtenTotalesGrupoFA(plan);
            
            //Debug saber numero de Empresas
            /*
            rst = stmt.executeQuery("SELECT count(distinct(grupos.idGrupo)) FROM grupos,permisosGrupos,usuarios WHERE " +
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
            
            if(rst.next()){
                System.out.println("Empresas: " + rst.getInt(1));
            }
            */
                    
            rst = stmt.executeQuery("SELECT distinct(grupos.idGrupo),usuarios.nombre, grupos.nombre AS nombreEmpresa, grupos.estatus FROM grupos,permisosGrupos,usuarios WHERE " +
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
                                    "                        AND usuarios.estadoderegistro = 1 ORDER BY usuarios.nombre,nombreEmpresa");
            
            while(rst.next()){
                
                ObjGrupo objGrupo = new ObjGrupo();
		objGrupo.setIdGrupo(rst.getInt(1));
                objGrupo.setAnalista(rst.getString(2));
		objGrupo.setNombre(rst.getString(3));
		objGrupo.setEstatus(rst.getInt(4));
                
                ObjResumenDeGrupos objResumenDeGrupos = new ObjResumenDeGrupos();
		objResumenDeGrupos.setIdGrupo(objGrupo.getIdGrupo());
		objResumenDeGrupos.setNombreGrupo(objGrupo.getNombre());

                if(null != hashNumParticipantes.get(""+objGrupo.getIdGrupo())){
                    objResumenDeGrupos.setNumeroDeParticipantes(Integer.parseInt((String)hashNumParticipantes.get(""+objGrupo.getIdGrupo())));
                }else{
                    objResumenDeGrupos.setNumeroDeParticipantes(0);
                }
                
                objResumenDeGrupos.setEjecutivoDeCuenta(objGrupo.getAnalista());
		objResumenDeGrupos.setPeriodicidad((String)parametrosGrupo_005.get(""+objGrupo.getIdGrupo()));
		objResumenDeGrupos.setFechaInicioFondo(Long.parseLong((String)hashFechaInicioFondo.get(""+objGrupo.getIdGrupo())));
		objResumenDeGrupos.setFechaFinFondo(Long.parseLong((String)hashFechaFinFondo.get(""+objGrupo.getIdGrupo())));
                objResumenDeGrupos.setContrato((String)hashContrato.get(""+objGrupo.getIdGrupo()));
                objResumenDeGrupos.setSucursal((String)hashSucursal.get(""+objGrupo.getIdGrupo()));
                objResumenDeGrupos.setPromotor((String)hashPromotor.get(""+objGrupo.getIdGrupo()));
                
                ps2.setInt(1, objGrupo.getIdGrupo());
                ps2.setInt(2, plan);
                
                long fechaAportacion = 0;
                rst2 = ps2.executeQuery();
                if(rst2.next()){
                    fechaAportacion = rst2.getLong(1);
                }
                objResumenDeGrupos.setFechaUltimaAportacion(sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaAportacion));
                
                //objResumenDeGrupos.setRealizaPrestamos((String)parametrosGrupo_010.get(""+objGrupo.getIdGrupo()));
                //objResumenDeGrupos.setPeriodicidadPrestamos((String)parametrosGrupo_069.get(""+objGrupo.getIdGrupo()));
                /*
                if(objResumenDeGrupos.getRealizaPrestamos().equals("No")){
                    objResumenDeGrupos.setTasaAplicable("0");
                    objResumenDeGrupos.setMecanicaCobro(" - ");
                }else{
                    objResumenDeGrupos.setTasaAplicable((String)parametrosGrupo_008.get(""+objGrupo.getIdGrupo()));
                    
                    if(null != parametrosGrupo_034.get(""+objGrupo.getIdGrupo())){
                        objResumenDeGrupos.setMecanicaCobro(mecanicaIntereses[Integer.parseInt((String)parametrosGrupo_034.get(""+objGrupo.getIdGrupo()))]);
                    }else{
                        objResumenDeGrupos.setMecanicaCobro(" - ");
                    }
                }
                */
                
                double cuentaVirtual = 0;
                if(null!=hashCuentaVirtual.get(""+objGrupo.getIdGrupo())){
                    cuentaVirtual = Double.parseDouble((String)hashCuentaVirtual.get(""+objGrupo.getIdGrupo()));
                }
                objResumenDeGrupos.setCuentaVirtual(cuentaVirtual);
                
                double interesesPorRepartirAlFinalDeFondo = 0;
                if(null!=hashInteresesPorRepartirAlFinalDeFondo.get(""+objGrupo.getIdGrupo())){
                    interesesPorRepartirAlFinalDeFondo = Double.parseDouble((String)hashInteresesPorRepartirAlFinalDeFondo.get(""+objGrupo.getIdGrupo()));
                }
                objResumenDeGrupos.setInteresesPorRepartirAlFinalDeFondo(interesesPorRepartirAlFinalDeFondo);
                
                double premioAlAhorro = 0;
                if(null!=hashPremioAlAhorro.get(""+objGrupo.getIdGrupo())){
                    premioAlAhorro = Double.parseDouble((String)hashPremioAlAhorro.get(""+objGrupo.getIdGrupo()));
                }
                objResumenDeGrupos.setPremioAlAhorro(premioAlAhorro);
                
                double totalesGrupo = 0;
                if(null!=hashTotalesGrupoFA.get(""+objGrupo.getIdGrupo())){
                    totalesGrupo = Double.parseDouble((String)hashTotalesGrupoFA.get(""+objGrupo.getIdGrupo()));
                }
                objResumenDeGrupos.setTotalGrupo(totalesGrupo);
                
                objResumenDeGrupos.setPromotorOperativo((String)parametrosGrupo_202.get(""+objGrupo.getIdGrupo()));
                objResumenDeGrupos.setEmpleadoReferenciador((String)parametrosGrupo_203.get(""+objGrupo.getIdGrupo()));
                

                resultados.addElement(objResumenDeGrupos);
            }
            
            guardaReporte(resultados,plan);
            
        }catch(SQLException e){
            System.err.println("Error en sql:" );
            e.printStackTrace();
            throw e;
        }catch(Exception e2){
            e2.printStackTrace();
        }

	finally{
            returnConexion(conn,ps,rst,stmt);
        }
    }
    
    public void guardaReporte(Vector informacionGrupos, int plan) throws RemoteException, NamingException{

        String estatus = "";
        int numeroEmpleados = 0;
        double saldoCuentaVirtual = 0;
        double saldoTotal = 0;
        //        , saldoInteresesFinDeFondo = 0, saldoPremioAlAhorro = 0, saldoFondoContingencia = 0, saldoInteresesFondoContingencia = 0, interesescuentaVirtual = 0;

        NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
        DecimalFormat df = (DecimalFormat) nf;
        df.applyPattern("$###,###,###,##0.00");
        
        String[] encabezadoFA = {"#", "ANALISTA", "SUCURSAL", "CONTRATO", "CLIENTE/RAZON SOCIAL","ESTATUS","PROMOTOR TITULAR", "PROMOTOR OPERATIVO", "EMPLEADO REFERENCIADOR", "FECHA ULTIMO DEPOSITO",
        "NUMERO DE EMPLEADOS ACTIVOS", "PERIODICIDAD",
        "FECHA DE INICIO OPERACIONES  ESTATUTOS", "FECHA FINAL OPERACIONES ESTATUTOS","Cuenta Virtual","Saldo Total"};

        StringBuffer sourceReporte = new StringBuffer();
        sourceReporte.append("<html>");
        sourceReporte.append("<head>");
        sourceReporte.append("<title>Estado Actual Empresas Monex</title>");
        sourceReporte.append("</head>");
        sourceReporte.append("<body>");

        sourceReporte.append("<table border=\"1\" width=\"100%\" cellspacing=\"2\" cellpadding=\"1\">");
        
        sourceReporte.append("<thead>");
        sourceReporte.append("<tr>");
        for(int i = 0; i<encabezadoFA.length; i++){
            sourceReporte.append("<th bgcolor=\"#1369A2\"><font color=\"#FFFFFF\">");
            sourceReporte.append(encabezadoFA[i]);
            sourceReporte.append("</font></th>");
        }
        sourceReporte.append("</tr>");
        sourceReporte.append("</thead>");

        for(int i=0; i<informacionGrupos.size(); i++){

            ObjResumenDeGrupos objResumenDeGrupos = (ObjResumenDeGrupos) informacionGrupos.elementAt(i);

            numeroEmpleados += objResumenDeGrupos.getNumeroDeParticipantes();
            saldoCuentaVirtual += objResumenDeGrupos.getCuentaVirtual();
            saldoTotal += objResumenDeGrupos.getSaldoTotal();

            String color = "";
            int diferenciaDias = sis.neg.HerramientasFecha.calculaDiferenciaDeFechas(sis.neg.HerramientasFecha.convierteCadenaADate(objResumenDeGrupos.getFechaUltimaAportacion()),new java.util.Date());

            if(diferenciaDias <= 15){
                color = "#029D74";  //Verde, va actualizándose de forma correcta
                estatus = "En Tiempo y Forma";
            }else if(diferenciaDias > 15 & diferenciaDias <=30){
                color = "#EEDD82"; //Amarillo, está en un periodo razonable.
                estatus = "Retraso de actualización de 15 a 30 días";
            }else{
                color = "#CD3333"; //Rojo, no se ha actualizado.
                estatus = "Retraso de actualización de más de 30 días";
            }

            sourceReporte.append("<tr><td>");
            sourceReporte.append(i + 1);
            sourceReporte.append("</td>");
            
            sourceReporte.append("<td>");
            sourceReporte.append(objResumenDeGrupos.getEjecutivoDeCuenta());
            sourceReporte.append("</td>");
            
            sourceReporte.append("<td>");
            sourceReporte.append(objResumenDeGrupos.getSucursal());
            sourceReporte.append("</td>");
            
            sourceReporte.append("<td align=\"right\">");
            sourceReporte.append(objResumenDeGrupos.getContrato());
            sourceReporte.append("</td>");
            
            sourceReporte.append("<td align=\"left\">");
            sourceReporte.append(objResumenDeGrupos.getNombreGrupo());
            sourceReporte.append("</td>");
            
            sourceReporte.append("<td bgcolor=\"");
            sourceReporte.append(color);
            sourceReporte.append("\" align=\"left\" ><font color=\"#FFFFFF\">");
            sourceReporte.append(estatus);
            sourceReporte.append("</font></td>");

            sourceReporte.append("<td align=\"left\">");
            sourceReporte.append(objResumenDeGrupos.getPromotor());
            sourceReporte.append("</td>");
            
            sourceReporte.append("<td align=\"left\">");
            sourceReporte.append(objResumenDeGrupos.getPromotorOperativo());
            sourceReporte.append("</td>");
            
            sourceReporte.append("<td align=\"left\">");
            sourceReporte.append(objResumenDeGrupos.getEmpleadoReferenciador());
            sourceReporte.append("</td>");
            
            if(objResumenDeGrupos.getFechaUltimaAportacion().equals("31/12/1969")){
                sourceReporte.append("<td> - </td>");        
            }else{
                sourceReporte.append("<td>");  
                sourceReporte.append(objResumenDeGrupos.getFechaUltimaAportacion());  
                sourceReporte.append("</td>");
            }
                
            sourceReporte.append("<td align=\"right\">");
            sourceReporte.append(objResumenDeGrupos.getNumeroDeParticipantes());
            sourceReporte.append("</td>");
            
            sourceReporte.append("<td>");
            sourceReporte.append(objResumenDeGrupos.getPeriodicidad());
            sourceReporte.append("</td>");
                        
            if(objResumenDeGrupos.getFechaInicioFondo() == 0) {
                sourceReporte.append("<td align=\"right\"> - </td>");
            }else{
                sourceReporte.append("<td align=\"right\">");
                sourceReporte.append(HerramientasFecha.convierteLongACadenaCorta(objResumenDeGrupos.getFechaInicioFondo()));
                sourceReporte.append("</td>");
            }
                        
            if(objResumenDeGrupos.getFechaFinFondo() == 0){
                sourceReporte.append("<td align=\"right\"> - </td>");
            }else{
                sourceReporte.append("<td align=\"right\">");
                sourceReporte.append(HerramientasFecha.convierteLongACadenaCorta(objResumenDeGrupos.getFechaFinFondo()));
                sourceReporte.append("</td>");
            }
                        
            sourceReporte.append("<td align=\"right\">");
            sourceReporte.append(df.format(objResumenDeGrupos.getCuentaVirtual()));
            sourceReporte.append("</td>");
                        
            sourceReporte.append("<td align=\"right\">");
            sourceReporte.append(df.format(objResumenDeGrupos.getSaldoTotal()));
            sourceReporte.append("</td>");
            
            sourceReporte.append("</tr>");

            }
            sourceReporte.append("<tfoot>");

            sourceReporte.append("<tr>");
            
                sourceReporte.append("<td align=\"right\" bgcolor=\"#1369A2\">&nbsp;</td>");
                sourceReporte.append("<td align=\"right\" bgcolor=\"#1369A2\">&nbsp;</td>");
                sourceReporte.append("<td align=\"right\" bgcolor=\"#1369A2\">&nbsp;</td>");
                sourceReporte.append("<td align=\"right\" bgcolor=\"#1369A2\">&nbsp;</td>");
                sourceReporte.append("<td align=\"right\" bgcolor=\"#1369A2\">&nbsp;</td>");
                sourceReporte.append("<td align=\"right\" bgcolor=\"#1369A2\">&nbsp;</td>");
                sourceReporte.append("<td align=\"right\" bgcolor=\"#1369A2\">&nbsp;</td>");
                sourceReporte.append("<td align=\"right\" bgcolor=\"#1369A2\">&nbsp;</td>");
                sourceReporte.append("<td align=\"right\" bgcolor=\"#1369A2\">&nbsp;</td>");
                sourceReporte.append("<td align=\"right\" bgcolor=\"#1369A2\"><font color=\"#FFFFFF\">Totales:</td>");
                
                sourceReporte.append("<td align=\"right\" bgcolor=\"#1369A2\"><font color=\"#FFFFFF\">");
                sourceReporte.append(numeroEmpleados);    
                sourceReporte.append("</font></td>");                        
                
                sourceReporte.append("<td align=\"right\" bgcolor=\"#1369A2\">&nbsp;</td>");
                sourceReporte.append("<td align=\"right\" bgcolor=\"#1369A2\">&nbsp;</td>");
                sourceReporte.append("<td align=\"right\" bgcolor=\"#1369A2\">&nbsp;</td>");
                
                /*
                sourceReporte.append("<td align=\"right\" bgcolor=\"#1369A2\">&nbsp;</td>");
                sourceReporte.append("<td align=\"right\" bgcolor=\"#1369A2\">&nbsp;</td>");
                sourceReporte.append("<td align=\"right\" bgcolor=\"#1369A2\">&nbsp;</td>");
                sourceReporte.append("<td align=\"right\" bgcolor=\"#1369A2\">&nbsp;</td>");
                */
                
                sourceReporte.append("<td align=\"right\" bgcolor=\"#1369A2\"><font color=\"#FFFFFF\">");
                sourceReporte.append(df.format(saldoCuentaVirtual));
                sourceReporte.append("</font></td>");
                
                sourceReporte.append("<td align=\"right\" bgcolor=\"#1369A2\"><font color=\"#FFFFFF\">");
                sourceReporte.append(df.format(saldoTotal));
                sourceReporte.append("</font></td>");
                
            sourceReporte.append("</tr>");
            sourceReporte.append("</tfoot>");
            sourceReporte.append("</table>");
            
            sourceReporte.append("<br>");
            sourceReporte.append("</body>");
            sourceReporte.append("</html>");
            
            /*
            ResourceBundle texto = ResourceBundle.getBundle("sis.pro.rutas");
            String rutaArchivo = texto.getString("rutaArchivosAportaciones");
            String nombreCompleto = "";
            
            if(plan == 1){
                nombreCompleto = rutaArchivo + "reporteSemaforoFondos.xls";
            }else if(plan == 3){
                nombreCompleto = rutaArchivo + "reporteSemaforoCajas.xls";
            }
            
            sis.neg.HerramientasArchivo.guardarArchivo(nombreCompleto, sourceReporte.toString(), true);
            */
            if(plan == 1){
                sis.neg.NegBitacora.insertaBitacora(1, 103, 1,1,new java.util.Date().getTime(),0,"Reporte Fondos de Ahorro_"+new java.util.Date(),new java.util.Date().getTime(),new java.util.Date().getTime(), "reporteSemaforoFondos.xls", sourceReporte.toString().getBytes(),""+ plan);
            }else if(plan == 3){
                sis.neg.NegBitacora.insertaBitacora(1, 104, 1,1,new java.util.Date().getTime(),0,"Reporte Cajas de Ahorro_"+new java.util.Date(),new java.util.Date().getTime(),new java.util.Date().getTime(), "reporteSemaforoCajas.xls", sourceReporte.toString().getBytes(),""+ plan);
            }    
            }
    }

    
