/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package plurione.test.ejemplo;

import java.rmi.RemoteException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Date;
import java.util.Hashtable;
import java.util.Vector;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.naming.NamingException;
import sis.obj.ObjParametro;
import sis.obj.ObjParticipante;
import sis.obj.ObjSaldosMovimientosFA;
import sis.obj.ObjUsuario;

/**
 *
 * @author asandoval
 */
public class Utilidades {

    public static void main(String[] arg) {
        try {
            //Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(301);

            //obtenerCombinacionesDeParametros();
            //param184_:No param86_:No param152_:0 param72_:Si param172_:3 param124_:No param71_:No param76_:No
            //No,Si,5,No,0,Si,Si,Si,3
             String[] param ={"No","Si","5","No","0","Si","Si","Si","3",};
            Vector paramOriginal = Utilidades.construirVectorObjParametros(517, param);
            new sis.ejb.AccesoEJB().inicializaEjbParametros().actualizarParametros(paramOriginal);
            //ss();
            //cambiarParametrosEmpresa(parametros, 301, 1);
//            for (int i = 0; i < cambiarParametrosEmpresa(parametros, 301, i); i++) {
//                //System.out.println("ok");
//            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }

    }

    public static ObjUsuario inicializaObjUsuarioExp() {
        ObjUsuario objUsuario = new ObjUsuario();
        //502	cesarorg	prueba	César Octavio Rodríguez	cesarorg@hotmail.com	55579438	1	1	cesarorg	""
        objUsuario.setIdUsuario(502);
        objUsuario.setLogin("cesarorg");
        objUsuario.setPassword("prueba");
        objUsuario.setNombre("César Octavio Rodríguez");
        objUsuario.setDireccionCorreo("cesarorg@hotmail.com");
        objUsuario.setTelefono("55579438");
        objUsuario.setTipo(1);
        objUsuario.setPasswordEliminarEmpresa("cesarorg");
        objUsuario.setNivel_autorizacion(0);
        return objUsuario;
    }

    public static ArrayList objParticiapantesExp() {
        ArrayList participantes = new ArrayList();
        //participantes.add(incializaObjPaticipante())

        return participantes;
    }

    public static ObjParticipante incializaObjPaticipante(int idgrupo, int idParticipante,
            String clave, String nombre, String rfc, String login, String password,
            long fechaIngreso, int idStatus, double salarioBruto, double salarioNeto, int idCuenta) {

        ObjParticipante objParticipante = new ObjParticipante();
        objParticipante.setIdGrupo(idgrupo);
        objParticipante.setIdParticipante(idParticipante);
        objParticipante.setClave(clave);
        objParticipante.setNombre(nombre);
        objParticipante.setRfc(rfc);
        objParticipante.setLogin(login);
        objParticipante.setPassword(password);
        objParticipante.setFechaIngreso(fechaIngreso);
        objParticipante.setIdStatus(idStatus);
        objParticipante.setSalarioBruto(salarioBruto);
        objParticipante.setSalarioNeto(salarioNeto);
        objParticipante.setIdCuenta(idCuenta);
        return objParticipante;
    }

    public static boolean sonIgualesObjSaldosMovimientosFA(ObjSaldosMovimientosFA obj1, ObjSaldosMovimientosFA obj2) {
        if (obj1 instanceof ObjSaldosMovimientosFA && obj2 instanceof ObjSaldosMovimientosFA) {
            if (obj1.apoEmpresa == obj2.apoEmpresa
                    && obj1.apoEmpleado == obj2.apoEmpleado
                    && obj1.apoVoluntaria == obj2.apoVoluntaria
                    && obj1.intApoEmpresa == obj2.intApoEmpresa
                    && obj1.intApoEmpleado == obj2.intApoEmpleado
                    && obj1.intApoVoluntaria == obj2.intApoVoluntaria
                    && obj1.prestamo == obj2.prestamo
                    && obj1.intPrestamo == obj2.intPrestamo
                    && obj1.comision == obj2.comision
                    && obj1.movTransito == obj2.movTransito
                    && obj1.intMovTransito == obj2.intMovTransito
                    && obj1.retiroEmpresa == obj2.retiroEmpresa
                    && obj1.retiroParticipante == obj2.retiroParticipante
                    && obj1.retiroParticipanteVol == obj2.retiroParticipanteVol
                    && obj1.retiroExtraordinarias == obj2.retiroExtraordinarias
                    && obj1.prepagoCapital == obj2.prepagoCapital
                    && obj1.prepagoIntereses == obj2.prepagoIntereses
                    && obj1.pagoExcedido == obj2.pagoExcedido
                    && obj1.intPagoExcedido == obj2.intPagoExcedido
                    && obj1.intRecibidosPorPrestamo == obj2.intRecibidosPorPrestamo
                    && obj1.retiroPagoExcedido == obj2.retiroPagoExcedido
                    && obj1.aportacionExtraordinaria == obj2.aportacionExtraordinaria
                    && obj1.intAportacionExtraordinaria == obj2.intAportacionExtraordinaria
                    && obj1.intRecPorDifLiquidacion == obj2.intRecPorDifLiquidacion
                    && obj1.comisionDepositosExtr == obj2.comisionDepositosExtr
                    && obj1.comisionSeguro == obj2.comisionSeguro
                    && obj1.comisionAdministracion == obj2.comisionAdministracion
                    && obj1.comision2 == obj2.comision2
                    && obj1.comision3 == obj2.comision3
                    && obj1.comision4 == obj2.comision4
                    && obj1.comision5 == obj2.comision5
                    && obj1.comisionRetiro == obj2.comisionRetiro
                    && obj1.premioAlAhorro == obj2.premioAlAhorro
                    && obj1.retiroIntEmpresa == obj2.retiroIntEmpresa
                    && obj1.retiroIntEmpleado == obj2.retiroIntEmpleado
                    && obj1.retiroIntEmpleadoVol == obj2.retiroIntEmpleadoVol
                    && obj1.retiroIntPagoExcedido == obj2.retiroIntPagoExcedido
                    && obj1.retiroIntRecXPres == obj2.retiroIntRecXPres
                    && obj1.retiroIntRecXLiq == obj2.retiroIntRecXLiq
                    && obj1.retiroPremioAlAhorro == obj2.retiroPremioAlAhorro
                    && obj1.retiroIntExtraordinaria == obj2.retiroIntExtraordinaria
                    && obj1.movTransito == obj2.movTransito
                    && obj1.intMovTransito == obj2.intMovTransito) {
                return true;
            }
        }
        return false;
    }

    public static String concatenaAtributos(ObjSaldosMovimientosFA obj1) {
        return "apoEmpresa:" + obj1.apoEmpresa + " apoEmpleado:" + obj1.apoEmpleado + " apoVoluntaria:" + obj1.apoVoluntaria + " intApoEmpresa:" + obj1.intApoEmpresa + " intApoEmpleado:" + obj1.intApoEmpleado + " intApoVoluntaria:" + obj1.intApoVoluntaria + " prestamo:" + obj1.prestamo + " intPrestamo:" + obj1.intPrestamo + " comision:" + obj1.comision + " movTransito:" + obj1.movTransito + " intMovTransito:" + obj1.intMovTransito + " retiroEmpresa:" + obj1.retiroEmpresa + " retiroParticipante:" + obj1.retiroParticipante + " retiroParticipanteVol:" + obj1.retiroParticipanteVol + " retiroExtraordinarias:" + obj1.retiroExtraordinarias + " prepagoCapital:" + obj1.prepagoCapital + " prepagoIntereses:" + obj1.prepagoIntereses + " pagoExcedido:" + obj1.pagoExcedido + " intPagoExcedido:" + obj1.intPagoExcedido + " intRecibidosPorPrestamo:" + obj1.intRecibidosPorPrestamo + " retiroPagoExcedido:" + obj1.retiroPagoExcedido + " aportacionExtraordinaria:" + obj1.aportacionExtraordinaria + " intAportacionExtraordinaria:" + obj1.intAportacionExtraordinaria + " intRecPorDifLiquidacion:" + obj1.intRecPorDifLiquidacion + " comisionDepositosExtr:" + obj1.comisionDepositosExtr + " comisionSeguro:" + obj1.comisionSeguro + " comisionAdministracion:" + obj1.comisionAdministracion + " comision2:" + obj1.comision2 + " comision3:" + obj1.comision3 + " comision4:" + obj1.comision4 + " comision5:" + obj1.comision5 + " comisionRetiro:" + obj1.comisionRetiro + " premioAlAhorro:" + obj1.premioAlAhorro + " retiroIntEmpresa:" + obj1.retiroIntEmpresa + " retiroIntEmpleado:" + obj1.retiroIntEmpleado + " retiroIntEmpleadoVol:" + obj1.retiroIntEmpleadoVol + " retiroIntPagoExcedido:" + obj1.retiroIntPagoExcedido + " retiroIntRecXPres:" + obj1.retiroIntRecXPres + " retiroIntRecXLiq:" + obj1.retiroIntRecXLiq + " retiroPremioAlAhorro:" + obj1.retiroPremioAlAhorro + " retiroIntExtraordinaria:" + obj1.retiroIntExtraordinaria + " movTransito:" + obj1.movTransito + " intMovTransito:" + obj1.intMovTransito;
    }

    public static Hashtable obtenerCombinacionesDeParametros() {
        Hashtable combinaciones = new Hashtable();
        String param184_ = "Si";
        String param86_ = "Si";//Reglas de los Prestamos->Repartir Intereses por Anticipado:

        String param152_ = "50";
        String param72_ = "No";

        String param172_ = "0";
        String param59_ = "3";
        String param124_ = "Si";

        String param71_ = "Si";
        String param76_ = "Si";

        int contador = 0;
        boolean brek = false;
        //System.out.println(" param184_:" + param184_ + " param86_:" + param86_+ " param152_:" + param152_ + " param72_:" + param72_+ " param172_:" + param172_ + " param124_:" + param124_+ " param71_:" + param71_ + " param76_:" + param76_ + "   " + contador);
        for (int a = 0; a < 2; a++) {//param184_
            for (int c = 0; c < 2; c++) {//param152_
                for (int e = 0; e < 4; e++) {//param172_
                    param172_ = "" + e;
                    for (int f = 0; f < 2; f++) {//param124_
                        for (int g = 0; g < 2; g++) {//param71_
                            for (int h = 0; h < 2; h++) {//param76_
                                String parametrosTemp[] = {param184_, param86_, param152_, param72_, param172_, param124_, param71_, param76_, param59_};
                                combinaciones.put(contador, parametrosTemp);
                                contador++;
                                param76_ = cambiaSiNo(param76_);
                            }//param76_
                            param71_ = cambiaSiNo(param71_);
                        }//param71_
                        param124_ = cambiaSiNo(param124_);
                    }//param124_
                }//param172_
                if (Double.parseDouble(param152_) > 0) {
                    param152_ = "0";
                } else {
                    param152_ = "50";
                }
            }//param152_
            param184_ = cambiaSiNo(param184_);
        }//param184_
        param72_ = "Si";
        for (int g = 0; g < 2; g++) {//param184_
            for (int h = 0; h < 2; h++) {//param152_
                String parametrosTemp[] = {param184_, param86_, param152_, param72_, param172_, param124_, param71_, param76_, param59_};
                combinaciones.put(contador, parametrosTemp);
                contador++;
                if (Double.parseDouble(param152_) > 0) {
                    param152_ = "0";
                } else {
                    param152_ = "50";
                }
            }//param152_
            param184_ = cambiaSiNo(param184_);
        }//param184_
        param86_ = "No";
        param152_ = "0";
        for (int h = 0; h < 2; h++) {//param184_
            String parametrosTemp[] = {param184_, param86_, param152_, param72_, param172_, param124_, param71_, param76_, param59_};
            combinaciones.put(contador, parametrosTemp);
            contador++;
            param184_ = cambiaSiNo(param184_);
        }//param76_
        return combinaciones;
    }

    public static ObjParametro construirObjParametro(int idGrupo, int tipo, String valor) {
        ObjParametro objParametro = new ObjParametro();
        objParametro.setIdGrupo(idGrupo);
        objParametro.setTipo(tipo);
        objParametro.setValor(valor);
        return objParametro;
    }

    public static String cambiaSiNo(String valor) {
        if (valor.equals("Si")) {
            valor = "No";
        } else {
            valor = "Si";
        }
        return valor;
    }

    public static Vector construirVectorObjParametros(int idGrupo, String[] parametros) {
        //{param184_, param86_, param152_, param72_, param172_, param124_, param71_, param76_};
        Vector parametrosV = new Vector();
        parametrosV.add(construirObjParametro(idGrupo, 184, parametros[0]));
        parametrosV.add(construirObjParametro(idGrupo, 86, parametros[1]));
        parametrosV.add(construirObjParametro(idGrupo, 152, parametros[2]));
        parametrosV.add(construirObjParametro(idGrupo, 72, parametros[3]));
        parametrosV.add(construirObjParametro(idGrupo, 172, parametros[4]));
        parametrosV.add(construirObjParametro(idGrupo, 124, parametros[5]));
        parametrosV.add(construirObjParametro(idGrupo, 71, parametros[6]));
        parametrosV.add(construirObjParametro(idGrupo, 76, parametros[7]));
        parametrosV.add(construirObjParametro(idGrupo, 59, parametros[8]));
        return parametrosV;
    }

    public static void muestraMontosParaProcIntereses() {
        try {
            //Hashtable saldosParticipantes  = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneSaldosCuentasFA(fecha, idGrupo, plan,"");
            long fecha = new Date().getTime();
            int idGrupo = 301;
            String plan = "3";
            
            Hashtable parametrosOriginal = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
        String cadenaParamOriginal = (String) parametrosOriginal.get("184") + "," + (String) parametrosOriginal.get("86") + ","+ (String) parametrosOriginal.get("152") + "," + (String) parametrosOriginal.get("72") + ","+ (String) parametrosOriginal.get("172") + "," + (String) parametrosOriginal.get("124")+ "," + (String) parametrosOriginal.get("71")+ "," + (String) parametrosOriginal.get("76")+ "," + (String) parametrosOriginal.get("59");
        System.out.println(cadenaParamOriginal);
            //Hashtable saldosParticipantes = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneSaldosCuentasFA_2(fecha, idGrupo, plan, null);
            Hashtable saldosParticipantes = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneSaldosCuentasFA(fecha, idGrupo, plan,"");
            Vector cuentasPositivas = (Vector) saldosParticipantes.get("cuentasPositivas");
            double saldoTotalCuentasPositivas = ((Double) saldosParticipantes.get("saldoTotalCuentasPositivas")).doubleValue();
            double saldoAcumuladoSoloAportaciones = ((Double) saldosParticipantes.get("saldoAcumuladoSoloAportaciones")).doubleValue();
            for (int j = 0; j < cuentasPositivas.size(); j++) {
                //String idCuentaP = (String)cuentasPositivas.elementAt(j);
                ObjSaldosMovimientosFA saldosParticipante = (ObjSaldosMovimientosFA) cuentasPositivas.elementAt(j);
                //ObjSaldosMovimientosFA saldosParticipante = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenTotalesParticipanteConFecha(osmfa.identificador,0,fecha);
                System.out.println(saldosParticipante.identificador + "\t" + cuentasPositivas.size()
                        + "\t" + saldosParticipante.getSaldoAportaciones()
                        + "\t" + saldosParticipante.getSaldoRetiro()
                        + "\t" + saldoAcumuladoSoloAportaciones
                        + "\t" + ((saldosParticipante.getSaldoAportaciones() - saldosParticipante.getSaldoRetiro())) / saldoAcumuladoSoloAportaciones
                        + "\t" + saldoTotalCuentasPositivas
                        + "\t" + saldosParticipante.getSaldoConLiquidacion()
                        + "\t" + (saldosParticipante.getSaldoConLiquidacion()) / saldoTotalCuentasPositivas);
//                double valorInteresPrestamo = cuentasPositivas.size();
//                System.out.println("\t"+valorInteresPrestamo);
//                valorInteresPrestamo = ((saldosParticipante.getSaldoAportaciones() - saldosParticipante.getSaldoRetiro())) / saldoAcumuladoSoloAportaciones;
//                System.out.println("\t"+valorInteresPrestamo);
//                valorInteresPrestamo = (saldosParticipante.getSaldoConLiquidacion()) / saldoTotalCuentasPositivas;
//                System.out.println("\t"+valorInteresPrestamo);
//                valorInteresPrestamo = (totalInteresesPrestamo) / cuentasPositivas.size();
//                valorInteresPrestamo = (totalInteresesPrestamo * (saldosParticipante.getSaldoAportaciones() - saldosParticipante.getSaldoRetiro())) / saldoAcumuladoSoloAportaciones;
//                valorInteresPrestamo = (totalInteresesPrestamo * saldosParticipante.getSaldoConLiquidacion()) / saldoTotalCuentasPositivas;

            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

}
