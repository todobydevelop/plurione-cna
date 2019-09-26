/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.neg;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.rmi.RemoteException;
import java.sql.SQLException;
import java.util.*;
import javax.naming.NamingException;
import sis.ejb.EjbParticipantesRemote;
import sis.obj.*;

/**
 *
 * @author aramos
 */
public class NegReportes {

    Vector idParticipantes;
    Vector errroresDatos;
    Vector errroresColumnas;
    String mensaje = "";
    
    public NegReportes() {
            idParticipantes = new Vector();
            errroresDatos = new Vector();
            errroresColumnas = new Vector();
    }
    
    public String muestraErrores() {
            String cad = "";
            if (errroresColumnas.size() > 0 || errroresDatos.size() > 0) {
                    cad += "Errores en el Numero de Columnas: " + errroresColumnas.size() + "\n";
                    for (int i = 0; i < errroresColumnas.size(); i++) {
                            cad += (String) errroresColumnas.elementAt(i) + "\n";
                    }
                    cad += "\n";
                    cad += "Errores en Datos: " + errroresDatos.size() + "\n";
                    for (int j = 0; j < errroresDatos.size(); j++) {
                            cad += (String) errroresDatos.elementAt(j) + "\n";
                    }
            }
            return cad;
    }
    
    public String verificaCampos(String nombreArchivo,int idGrupo,String plan, String parametroNumEmpleado, String patronClasificacion) throws SQLException,
            NamingException {
            verificaDatos(nombreArchivo,idGrupo,plan, parametroNumEmpleado, patronClasificacion);
            mensaje = muestraErrores();
            return mensaje;
    }
    
    private void verificaDatos(String nombreArchivo,int idGrupo,String plan, String parametroNumEmpleado, String patronClasificacion) throws
		NamingException, SQLException {
		int i = 0;
		boolean flag = false;
		String s1 = "";
		try { // Verificando Datos en el Archivo
			FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
			BufferedReader bufferedreader = new BufferedReader(filereader);
			String s4;
			String numeroEmpleado = parametroNumEmpleado;//Selene22-05-07
			while ( (s4 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
				if(errroresDatos.size()>20){break;}
                                
                                if(numeroEmpleado.equals("idParticipante")) {
                                    if(!verificaIdParticipante(s4,idGrupo,plan,patronClasificacion)) {
                                        errroresDatos.addElement("> Error en el renglón: " + (i + 1) + " No existe o no es un participante Activo");
                                    }
                                }else {
                                    if(!verificaClaveParticipante(s4,idGrupo,plan,patronClasificacion)) {
                                        errroresDatos.addElement("> Error en el renglón: " + (i + 1) + " No existe o no es un participante Activo");
                                    }
                                }
                                i++;
			}
			bufferedreader.close();
			filereader.close();
		} catch (IOException ioexception) {
			ioexception.printStackTrace();
		}

		for (int l = 0; l < idParticipantes.size(); l++) {
			String s5 = (String) idParticipantes.elementAt(l);
			for (int j1 = 0; j1 < idParticipantes.size(); j1++) {
				if (l != j1) {
					String s7 = (String) idParticipantes.elementAt(j1);
					if (s5.equals(s7)) {
						errroresDatos.addElement("> Renglón: " + (l + 1) +
							"\tPARTICIPANTE REPETIDO repetido: '" + s5 + "'");
					}
				}
			}
		}
	}
    
        public boolean verificaIdParticipante(String s,int idGrupo, String plan, String patronClasificacion) throws NamingException,
		SQLException, NumberFormatException, RemoteException {
		idParticipantes.addElement(s);
		boolean existe = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaIdParticipanteActivo(s,patronClasificacion);
                return existe;
	}
	public boolean verificaClaveParticipante(String s,int idGrupo, String plan, String patronClasificacion) throws NamingException,
		SQLException, NumberFormatException, RemoteException {
		idParticipantes.addElement(s);
		boolean existe = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaClaveParticipanteActivo(s, idGrupo,plan,patronClasificacion);
                return existe;
	}
        
        
    public String obtenerIdsParticipantes(int idGrupo, String nombreArchivo, String plan, String parametroNumEmpleado) throws NamingException, SQLException {
        String resultado = "";
        EjbParticipantesRemote ejbP = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
        try { // Verificando Datos en el Archivo
                FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
                BufferedReader bufferedreader = new BufferedReader(filereader);
                String s4;
                String numeroEmpleado = parametroNumEmpleado;
                while ( (s4 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
                        if(numeroEmpleado.equals("idParticipante")) {
                            resultado += s4.trim() + ",";
                        }else {
                            resultado += ejbP.buscaIdParticipanteYCuentaPorClave(s4.trim(), idGrupo).getIdParticipante() + ",";
                        }
                }
                bufferedreader.close();
                filereader.close();
        } catch (IOException ioexception) {
                ioexception.printStackTrace();
        }
        return resultado.substring(0, resultado.length()-1); //Para devolver toda la cadena, excepto la última coma
    }
    
    public Hashtable obtenerDatosResumenEstadoDeCuentaIndividual(int idGrupo, String plan, int idParticipante,int tipoUsuario,long fechaSeleccionada, String esParticipante, String estatus) throws SQLException, NamingException, RemoteException{
        Hashtable resultado = new Hashtable();

        /*Se espera el poder ordenar los movimientos en dos columnas diferentes
         una izquierda que represente los movimientos de Aportaciones y sus intereses
         * y una seccion derecha donde aparezcan los egresos, y que no queden huecos
         * en presentación cuando aparece o no un movimiento definido en las Reglas de los Reportes.
         *
         */

         ArrayList movsSeccionIzq = new ArrayList();
         ArrayList movsSeccionDer = new ArrayList();
         Hashtable parametrosEtiquetas = null;

         /*Estas variables solo son necesarias si se quiere especificar la posicion exacta
          en donse se encontrarán el Total de Aportaciones y el Total de Intereses
          a la altura de la seccion derecha(que podria tener más filas y el reporte
          se vea más claro y mejor definido para la vista)*/
         int numFilasSeccionDerecha = 0;
         int numFilasSeccionIzquierda = 0;
         int espaciosEnBlanco = 0;
         int SECCIONES_DE_SALDOS_SECCION_IZQUIERDA = 2; //Que define que es para el SALDO APORTACIONES y el SALDO INTERESES

         String movimientosExistentes = "";

         String ap1=" Empresa";
		 String ap2=" Empleado";
		 String ap3=" Voluntaria";
         String ap4=" Extraordinaria";

         Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

        String tipoArchivoAportacion = (String)parametros.get("59");
        boolean esCajaFlex = tipoArchivoAportacion.equals("3");

        boolean sePublicanExt = false;
        if(tipoUsuario==3 || tipoUsuario==4){
             if(((String)parametros.get("164")).equals("No")){//Si no hay confidencialidad
                sePublicanExt=true;
             }
        }else{
            sePublicanExt=true;
        }

         ObjSaldosMovimientosFA osmfa = null;
         int identificadores[] = null;
         //Se verifica si el participante tiene prestamos en otro idParticipante
         if(estatus.equals("2")){
             identificadores = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaIdParticipantesActivos(idParticipante,idGrupo);
             osmfa = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFA2(identificadores,idGrupo,tipoUsuario,0,fechaSeleccionada,parametros);
         }else{
            osmfa = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFA2(idParticipante,idGrupo,tipoUsuario,0,fechaSeleccionada,parametros);
         }

         boolean existeSeguroMensual = false;

         if((plan.equals("3") & esCajaFlex) | plan.equals("4")){
                  parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(idGrupo);

                  ap1=ap1.replaceAll("Empresa",(String)parametrosEtiquetas.get("1001"));
                  ap2=ap2.replaceAll("Empleado",(String)parametrosEtiquetas.get("1002"));
                  ap3=ap3.replaceAll("Voluntaria",(String)parametrosEtiquetas.get("1003"));
                  ap4=ap4.replaceAll("Extraordinaria",(String)parametrosEtiquetas.get("1026"));

                  int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante, plan);
                  existeSeguroMensual = new sis.ejb.AccesoEJB().inicializaEjbSeguros().verificaExistenciaSeguroXFormaDePago(idCuenta, sis.neg.NegConstantes.CajaFlexible.SEGURO_MENSUAL);
		 }

         String valoresReporte  = (String)parametros.get("11");
         while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";


         /*SECCION DERECHA DEL REPORTE*/

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.PRESTAMO)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta("Pr&eacute;stamos");
             objPreMov.setMonto(osmfa.prestamo);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmfa.prestamo>0) movimientosExistentes += "Pr&eacute;stamo: "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.prestamo)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.INTERES_DE_PRESTAMO)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta("Inter&eacute;s sobre Pr&eacute;stamos");
             objPreMov.setMonto(osmfa.intPrestamo);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmfa.intPrestamo>0) movimientosExistentes += "Inter&eacute;s sobre Pr&eacute;stamos: "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.intPrestamo)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.COMISION_DE_PRESTAMO)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta("Comisi&oacute;n");
             objPreMov.setMonto(osmfa.comision);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmfa.comision>0) movimientosExistentes += "Comisi&oacute;n: "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.comision)+", ";
	     }

         /*RECUPERACION DEL PRESTAMO
          Este movimiento es igual al Prepago Capital + Prepago Interes
          */
         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.TOTAL_PREPAGOS)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta("Recuperaci&oacute;n del Pr&eacute;stamo");
             objPreMov.setMonto(osmfa.prepagoCapital+osmfa.prepagoIntereses);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if((osmfa.prepagoCapital+osmfa.prepagoIntereses)>0) movimientosExistentes += "Recuperaci&oacute;n del Pr&eacute;stamo: "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.prepagoCapital+osmfa.prepagoIntereses)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.INTERES_RECIBIDOS_POR_PRESTAMOS)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta("Intereses Recibidos por Pr&eacute;stamos");
             objPreMov.setMonto(osmfa.intRecibidosPorPrestamo);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmfa.intRecibidosPorPrestamo>0) movimientosExistentes += "Intereses Recibidos por Pr&eacute;stamos: "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.intRecibidosPorPrestamo)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.INTERES_RECIBIDO_POR_DIFERENCIA_LIQUIDACION)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta("Inter&eacute;s Recibido por Diferencia en Liquidaci&oacute;n");
             objPreMov.setMonto(osmfa.intRecPorDifLiquidacion);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmfa.intRecPorDifLiquidacion>0) movimientosExistentes += "Inter&eacute;s Recibido por Diferencia en Liquidaci&oacute;n: "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.intRecPorDifLiquidacion)+", ";
	     }
         /*CASO ESPECIAL PARA LA CAJA DE AHORRO FLEXIBLE*/
         if(existeSeguroMensual){
            if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.PRIMA_SEGURO_DE_VIDA)=='1'){
                ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
                objPreMov.setEtiqueta("Prima Seguro de Vida (Mensual)");
                objPreMov.setMonto(osmfa.comisionSeguro);
                movsSeccionDer.add(objPreMov);
                numFilasSeccionDerecha++;
            }else{
                if(osmfa.comisionSeguro>0) movimientosExistentes += "Prima Seguro de Vida (Mensual): "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.comisionSeguro)+", ";
            }
         }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.TOTAL_PRESTAMOS)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta("Total Pr&eacute;stamos");
             objPreMov.setMonto(osmfa.getSaldoPrestamos());
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmfa.getSaldoPrestamos()>0) movimientosExistentes += "Total Pr&eacute;stamos: "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.getSaldoPrestamos())+", ";
	     }

         /*CASO ESPECIAL CAJA FLEXIBLE*/
         if(esParticipante.equals("true") || (esCajaFlex & sePublicanExt) || plan.equals("4")){
            if(esCajaFlex){
                if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.COMISION_POR_DEPOSITO_EXTRAORDINARIO)=='1'){
                    ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
                    objPreMov.setEtiqueta("Comisi&oacute;n por Dep&oacute;sito " + ap4);
                    objPreMov.setMonto(osmfa.comisionDepositosExtr);
                    movsSeccionDer.add(objPreMov);
                    numFilasSeccionDerecha++;
                }else{
                    if(osmfa.comisionDepositosExtr>0) movimientosExistentes += "Comisi&oacute;n por Dep&oacute;sito " + ap4 +": "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.comisionDepositosExtr)+", ";
                }
            }
         }
         /*La comisión por Dispersión es equivalente a la comisión por Liquidación*/
         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.COMISION_POR_LIQUIDACION)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta("Comisiones por Dispersi&oacute;n");
             objPreMov.setMonto(osmfa.comisionLiquidacion);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmfa.comisionLiquidacion>0) movimientosExistentes += "Comisiones por Dispersi&oacute;n: "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.comisionLiquidacion)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.COMISION_POR_RETIRO)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta("Comisiones por Retiros");
             objPreMov.setMonto(osmfa.comisionRetiro);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmfa.comisionRetiro>0) movimientosExistentes += "Comisiones por Retiros: "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.comisionRetiro)+", ";
	     }

        if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.COMISION_POR_ADMINISTRACION)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta((String)parametros.get("206"));
             objPreMov.setMonto(osmfa.comisionAdministracion);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
        } else {
            if(osmfa.comisionAdministracion>0) movimientosExistentes += ""+((String)parametros.get("206"))+": "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.comisionAdministracion)+", ";
        }
        
        if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.COMISION_2)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta((String)parametros.get("207"));
             objPreMov.setMonto(osmfa.comision2);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
        } else {
            if(osmfa.comision2>0) movimientosExistentes += ""+((String)parametros.get("207"))+": "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.comision2)+", ";
        }
        
        if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.COMISION_3)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta((String)parametros.get("208"));
             objPreMov.setMonto(osmfa.comision3);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
        } else {
            if(osmfa.comision3>0) movimientosExistentes += ""+((String)parametros.get("208"))+": "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.comision3)+", ";
        }
        
        if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.COMISION_4)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta((String)parametros.get("209"));
             objPreMov.setMonto(osmfa.comision4);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
        } else {
            if(osmfa.comision4>0) movimientosExistentes += ""+((String)parametros.get("209"))+": "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.comision4)+", ";
        }
        
        if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.COMISION_5)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta((String)parametros.get("210"));
             objPreMov.setMonto(osmfa.comision5);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
        } else {
            if(osmfa.comision5>0) movimientosExistentes += ""+((String)parametros.get("210"))+": "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.comision5)+", ";
        }

         /*INICIA SECCION DE RETIROS*/
         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.RETIRO_EMPRESA)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta("Retiros " + ap1);
             objPreMov.setMonto(osmfa.retiroEmpresa);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmfa.retiroEmpresa>0) movimientosExistentes += "Retiros " + ap1+": "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.retiroEmpresa)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.RETIRO_EMPLEADO)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta("Retiros " + ap2);
             objPreMov.setMonto(osmfa.retiroParticipante);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmfa.retiroParticipante>0) movimientosExistentes += "Retiros " + ap2+": "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.retiroParticipante)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.RETIRO_VOLUNTARIA)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta("Retiros " + ap3);
             objPreMov.setMonto(osmfa.retiroParticipanteVol);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmfa.retiroParticipanteVol>0) movimientosExistentes += "Retiros " + ap3+": "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.retiroParticipanteVol)+", ";
	     }

         if(esParticipante.equals("true") || (esCajaFlex & sePublicanExt)  || plan.equals("4")){
            if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.RETIRO_EXTRAORDINARIA)=='1'){
                ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
                objPreMov.setEtiqueta("Retiros " + ap4);
                objPreMov.setMonto(osmfa.retiroExtraordinarias);
                movsSeccionDer.add(objPreMov);
                numFilasSeccionDerecha++;
            }else{
                if(osmfa.retiroExtraordinarias>0) movimientosExistentes += "Retiros " + ap4+": "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.retiroExtraordinarias)+", ";
            }
         }
         
         
        if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.RETIRO_INT_EMPRESA)=='1'){
            ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
            objPreMov.setEtiqueta("Retiros Int. " + ap1);
            objPreMov.setMonto(osmfa.retiroIntEmpresa);
            movsSeccionDer.add(objPreMov);
            numFilasSeccionDerecha++;
    	 }else{
            if(osmfa.retiroIntEmpresa>0) movimientosExistentes += "Retiros Int. " + ap1+": "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.retiroIntEmpresa)+", ";
        }
        
        if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.RETIRO_INT_EMPLEADO)=='1'){
            ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
            objPreMov.setEtiqueta("Retiros Int. " + ap2);
            objPreMov.setMonto(osmfa.retiroIntEmpleado);
            movsSeccionDer.add(objPreMov);
            numFilasSeccionDerecha++;
    	 }else{
            if(osmfa.retiroIntEmpleado>0) movimientosExistentes += "Retiros Int. " + ap2+": "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.retiroIntEmpleado)+", ";
        }
        
        if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.RETIRO_INT_VOLUNTARIA)=='1'){
            ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
            objPreMov.setEtiqueta("Retiros Int. " + ap3);
            objPreMov.setMonto(osmfa.retiroIntEmpleadoVol);
            movsSeccionDer.add(objPreMov);
            numFilasSeccionDerecha++;
    	 }else{
            if(osmfa.retiroIntEmpleadoVol>0) movimientosExistentes += "Retiros Int. " + ap3+": "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.retiroIntEmpleadoVol)+", ";
        }
        
        if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.RETIRO_INT_PAGOEXCEDIDO)=='1'){
            ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
            objPreMov.setEtiqueta("Retiros Int. Pago Excedido");
            objPreMov.setMonto(osmfa.retiroIntPagoExcedido);
            movsSeccionDer.add(objPreMov);
            numFilasSeccionDerecha++;
    	 }else{
            if(osmfa.retiroIntPagoExcedido>0) movimientosExistentes += "Retiros Int. Pago Excedido: "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.retiroIntPagoExcedido)+", ";
        }
        
        if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.RETIRO_INT_RECXPRES)=='1'){
            ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
            objPreMov.setEtiqueta("Retiros Int. Rec. por Préstamos");
            objPreMov.setMonto(osmfa.retiroIntRecXPres);
            movsSeccionDer.add(objPreMov);
            numFilasSeccionDerecha++;
    	 }else{
            if(osmfa.retiroIntRecXPres>0) movimientosExistentes += "Retiros Int. Rec. por Préstamos: "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.retiroIntRecXPres)+", ";
        }
        
        if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.RETIRO_INT_RECXLIQ)=='1'){
            ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
            objPreMov.setEtiqueta("Retiros Int. Rec. por Liquidación");
            objPreMov.setMonto(osmfa.retiroIntRecXLiq);
            movsSeccionDer.add(objPreMov);
            numFilasSeccionDerecha++;
    	 }else{
            if(osmfa.retiroIntRecXLiq>0) movimientosExistentes += "Retiros Int. Rec. por Liquidación: "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.retiroIntRecXLiq)+", ";
        }
        
        if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.RETIRO_PREMIOALAHORRO)=='1'){
            ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
            objPreMov.setEtiqueta("Retiros Premio al Ahorro");
            objPreMov.setMonto(osmfa.retiroPremioAlAhorro);
            movsSeccionDer.add(objPreMov);
            numFilasSeccionDerecha++;
    	 }else{
            if(osmfa.retiroPremioAlAhorro>0) movimientosExistentes += "Retiros Premio al Ahorro: "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.retiroPremioAlAhorro)+", ";
        }
        
        if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.TOTAL_RETIROS)=='1'){
            ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
            objPreMov.setEtiqueta("Total Retiros");
            objPreMov.setMonto(osmfa.getSaldoRetiro());
            movsSeccionDer.add(objPreMov);
            numFilasSeccionDerecha++;
    	 }else{
            if(osmfa.getSaldoRetiro()>0) movimientosExistentes += "Total Retiros: "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.getSaldoRetiro())+", ";
        }
         

        
        
         /*TERMINA SECCION DE RETIROS*/

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.PAGO_EXCEDIDO)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta("Pago Excedido");
             objPreMov.setMonto(osmfa.pagoExcedido);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmfa.pagoExcedido>0) movimientosExistentes += "Pago Excedido: "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.pagoExcedido)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.INTERES_PAGO_EXCEDIDO)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta("Inter&eacute;s Pago Excedido");
             objPreMov.setMonto(osmfa.intPagoExcedido);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmfa.intPagoExcedido>0) movimientosExistentes += "Inter&eacute;s Pago Excedido: "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.intPagoExcedido)+", ";
	     }


         /*SECCION IZQUIERDA DEL REPORTE*/

		 if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.APORTACION_EMPRESA)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta("Aportaci&oacute;n " + ap1);
             objPreMov.setMonto(osmfa.apoEmpresa);
             movsSeccionIzq.add(objPreMov);
             numFilasSeccionIzquierda++;
    	 }else{
    		if(osmfa.apoEmpresa>0) movimientosExistentes += "Aportaci&oacute;n " + ap1+": "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.apoEmpresa)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.INTERES_APORTACION_EMPRESA)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta("Interes Aportaci&oacute;n " + ap1);
             objPreMov.setMonto(osmfa.intApoEmpresa);
             movsSeccionIzq.add(objPreMov);
             numFilasSeccionIzquierda++;
    	 }else{
    		if(osmfa.intApoEmpresa>0) movimientosExistentes += "Aportaci&oacute;n " + ap1+": "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.intApoEmpresa)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.APORTACION_EMPLEADO)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta("Aportaci&oacute;n " + ap2);
             objPreMov.setMonto(osmfa.apoEmpleado);
             movsSeccionIzq.add(objPreMov);
             numFilasSeccionIzquierda++;
    	 }else{
    		if(osmfa.apoEmpleado>0) movimientosExistentes += "Aportaci&oacute;n " + ap2+": "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.apoEmpleado)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.INTERES_APORTACION_EMPLEADO)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta("Interes Aportaci&oacute;n " + ap2);
             objPreMov.setMonto(osmfa.intApoEmpleado);
             movsSeccionIzq.add(objPreMov);
             numFilasSeccionIzquierda++;
    	 }else{
    		if(osmfa.intApoEmpleado>0) movimientosExistentes += "Interes Aportaci&oacute;n " + ap2+": "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.intApoEmpleado)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.APORTACION_VOLUNTARIA)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta("Aportaci&oacute;n " + ap3);
             objPreMov.setMonto(osmfa.apoVoluntaria);
             movsSeccionIzq.add(objPreMov);
             numFilasSeccionIzquierda++;
    	 }else{
    		if(osmfa.apoVoluntaria>0) movimientosExistentes += "Aportaci&oacute;n " + ap3+": "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.apoVoluntaria)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.INTERES_APORTACION_VOLUNTARIA)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta("Interes Aportaci&oacute;n " + ap3);
             objPreMov.setMonto(osmfa.intApoVoluntaria);
             movsSeccionIzq.add(objPreMov);
             numFilasSeccionIzquierda++;
    	 }else{
    		if(osmfa.intApoVoluntaria>0) movimientosExistentes += "Interes Aportaci&oacute;n " + ap3+": "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.intApoVoluntaria)+", ";
	     }

         if(esParticipante.equals("true") || (esCajaFlex & sePublicanExt)  || plan.equals("4")){
            if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.APORTACION_EXTRAORDINARIA)=='1'){
                ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
                objPreMov.setEtiqueta("Aportaci&oacute;n " + ap4);
                objPreMov.setMonto(osmfa.aportacionExtraordinaria);
                movsSeccionIzq.add(objPreMov);
                numFilasSeccionIzquierda++;
            }else{
                if(osmfa.aportacionExtraordinaria>0) movimientosExistentes += "Aportaci&oacute;n " + ap4+": "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.aportacionExtraordinaria)+", ";
            }

             if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.INTERES_APORTACION_EXTRAORDINARIA)=='1'){
                ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
                objPreMov.setEtiqueta("Interes Aportaci&oacute;n " + ap4);
                objPreMov.setMonto(osmfa.intAportacionExtraordinaria);
                movsSeccionIzq.add(objPreMov);
                numFilasSeccionIzquierda++;
             }else{
                 if(osmfa.intAportacionExtraordinaria>0) movimientosExistentes += "Interes Aportaci&oacute;n " + ap4+": "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.intAportacionExtraordinaria)+", ";
             }
         }

         if(numFilasSeccionDerecha>(numFilasSeccionIzquierda+SECCIONES_DE_SALDOS_SECCION_IZQUIERDA)){
             espaciosEnBlanco = numFilasSeccionDerecha-numFilasSeccionIzquierda-SECCIONES_DE_SALDOS_SECCION_IZQUIERDA;
         }

         /*ESPACIO(S) EN BLANCO*/
         for(int i=0; i<espaciosEnBlanco; i++){
             ObjPresentacionMovimiento objPreMov1 = new ObjPresentacionMovimiento();
             objPreMov1.setEtiqueta("&nbsp;");
             movsSeccionIzq.add(objPreMov1);
         }

            if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.TOTAL_DE_APORTACIONES)=='1'){
                ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
                objPreMov.setEtiqueta("Total de Aportaciones");
                objPreMov.setMonto(osmfa.getSaldoAportaciones());
                movsSeccionIzq.add(objPreMov);
            }else{
                if(osmfa.getSaldoAportaciones()>0) movimientosExistentes += "Total de Aportaciones: "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.getSaldoAportaciones())+", ";
            }

            if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.TOTAL_DE_INTERESES)=='1'){
                ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
                objPreMov.setEtiqueta("Total de Intereses");
                objPreMov.setMonto(osmfa.getSaldoIntereses());
                movsSeccionIzq.add(objPreMov);
            }else{
                if(osmfa.getSaldoIntereses()>0) movimientosExistentes += "Total de Intereses: "+ sis.neg.HerramientasFormato.formatoNumero(osmfa.getSaldoIntereses())+", ";
            }


         /*Al terminar de asignar los movimientos a su sección correspondiente, se regresan*/
         resultado.put("MovsIzq", movsSeccionIzq);
         resultado.put("MovsDer", movsSeccionDer);
         resultado.put("Osmfa", osmfa);

        return resultado;
    }



    public Hashtable obtenerDatosResumenEstadoDeCuentaPP(int idGrupo, String plan,long fechaSeleccionada) throws SQLException, NamingException, RemoteException{
        Hashtable resultado = new Hashtable();

        /*Se espera el poder ordenar los movimientos en dos columnas diferentes
         una izquierda que represente los movimientos de Aportaciones y sus intereses
         * y una seccion derecha donde aparezcan los egresos, y que no queden huecos
         * en presentación cuando aparece o no un movimiento definido en las Reglas de los Reportes.
         *
         */

         ArrayList movsSeccionIzq = new ArrayList();
         ArrayList movsSeccionDer = new ArrayList();

         /*Estas variables solo son necesarias si se quiere especificar la posicion exacta
          en donse se encontrarán el Total de Aportaciones y el Total de Intereses
          a la altura de la seccion derecha(que podria tener más filas y el reporte
          se vea más claro y mejor definido para la vista)*/
         int numFilasSeccionDerecha = 0;
         int numFilasSeccionIzquierda = 0;
         int espaciosEnBlanco = 0;
         int SECCIONES_DE_SALDOS_SECCION_IZQUIERDA = 2; //Que define que es para el SALDO APORTACIONES y el SALDO INTERESES

         String movimientosExistentes = "";

         Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);


         ObjSaldosMovimientosPP osmpp = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoPPActivos(idGrupo,0,HerramientasFecha.obtenFinDia(fechaSeleccionada),"1");
         ObjSaldosMovimientosPP osmppLiquidados = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoPPActivos(idGrupo,0,HerramientasFecha.obtenFinDia(fechaSeleccionada),"3,"+NegConstantes.IdentificadoresLiquidacion.Pensiones.JUBILACION+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.RETIRO_EDAD_Y_TIEMPO_SERVICIOS+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.CESANTIA_EN_EDAD_AVANZADA+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.INVALIDEZ+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.MUERTE);
         String valoresReporte  = (String)parametros.get("11");
         while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";

/* Publicando textos personalizados en los encabezados del Reporte */
String[] encabezadoReporte = ((String)parametros.get("154")).split(",");
String txtAportacion = encabezadoReporte[0];
String txtInteres = encabezadoReporte[1];
String txtAportaciones = encabezadoReporte[2];
String txtIntereses = encabezadoReporte[3];
String txtAPORTACIONES = txtAportaciones.toUpperCase();
String txtINTERESES = txtIntereses.toUpperCase();
String txtEmpresa = encabezadoReporte[4];
String txtEmpleado = encabezadoReporte[5];
String txtBasica = encabezadoReporte[6];
String txtAdicional = encabezadoReporte[7];
String txtComplementaria = encabezadoReporte[8];
String txtComplementariaExcedida = encabezadoReporte[9];
String txtEmpresaBasica = txtEmpresa+" "+txtBasica;
String txtEmpresaAdicional = txtEmpresa+" "+txtAdicional;
String txtEmpleadoBasica = txtEmpleado+" "+txtBasica;
String txtEmpleadoAdicional = txtEmpleado+" "+txtAdicional;
String txtEmpleadoComplementaria = txtEmpleado+" "+txtComplementaria;
String txtEmpleadoComplementariaExcedida = txtEmpleado+" "+txtComplementariaExcedida;
/* Fin de la publicación de textos personalizados en los encabezados del Reporte */


         /*SECCION DERECHA DEL REPORTE*/

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPRESA_BASICA)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtInteres+" de la "+txtAportacion+" de la "+txtEmpresaBasica);
             objPreMov.setMonto(osmpp.intApoEmprBas);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmpp.intApoEmprBas>0) movimientosExistentes += txtInteres+" de la "+txtAportacion+" de la "+txtEmpresaBasica+": "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.intApoEmprBas)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPRESA_ADICIONAL)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtInteres+" de la "+txtAportacion+" de la "+txtEmpresaAdicional);
             objPreMov.setMonto(osmpp.intApoEmprAdi);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmpp.intApoEmprAdi>0) movimientosExistentes += txtInteres+" de la "+txtAportacion+" de la "+txtEmpresaAdicional+": "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.intApoEmprAdi)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPLEADO_BASICA)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtInteres+" de la "+txtAportacion+" del "+txtEmpleadoBasica);
             objPreMov.setMonto(osmpp.intApoEmplBas);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmpp.intApoEmplBas>0) movimientosExistentes += txtInteres+" de la "+txtAportacion+" del "+txtEmpleadoBasica+": "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.intApoEmplBas)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPLEADO_ADICIONAL)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtInteres+" de la "+txtAportacion+" del "+txtEmpleadoAdicional);
             objPreMov.setMonto(osmpp.intApoEmplAdi);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmpp.intApoEmplAdi>0) movimientosExistentes += txtInteres+" de la "+txtAportacion+" del "+txtEmpleadoAdicional+": "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.intApoEmplAdi)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPLEADO_COMPLEMENTARIA)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtInteres+" de la "+txtAportacion+" del "+txtEmpleadoComplementaria);
             objPreMov.setMonto(osmpp.intApoEmplCom);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmpp.intApoEmplCom>0) movimientosExistentes += txtInteres+" de la "+txtAportacion+" del "+txtEmpleadoComplementaria+": "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.intApoEmplCom)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPLEADO_COMPLEMENTARIA_EXCEDIDA)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtInteres+" de la "+txtAportacion+" del "+txtEmpleadoComplementariaExcedida);
             objPreMov.setMonto(osmpp.intApoEmplComExc);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmpp.intApoEmplComExc>0) movimientosExistentes += txtInteres+" de la "+txtAportacion+" del "+txtEmpleadoComplementariaExcedida+": " + sis.neg.HerramientasFormato.formatoNumero(osmpp.intApoEmplComExc)+", ";
	     }

         /*SECCION IZQUIERDA DEL REPORTE*/

		 if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPRESA_BASICA)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtAportacion+" de la "+txtEmpresaBasica);
             objPreMov.setMonto(osmpp.apoEmprBas);
             movsSeccionIzq.add(objPreMov);
             numFilasSeccionIzquierda++;
    	 }else{
    		if(osmpp.apoEmprBas>0) movimientosExistentes += txtAportacion+" de la "+txtEmpresaBasica+": "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.apoEmprBas)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPRESA_ADICIONAL)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtAportacion+" de la "+txtEmpresaAdicional);
             objPreMov.setMonto(osmpp.apoEmprAdi);
             movsSeccionIzq.add(objPreMov);
             numFilasSeccionIzquierda++;
    	 }else{
    		if(osmpp.apoEmprAdi>0) movimientosExistentes += txtAportacion+" de la "+txtEmpresaAdicional+": "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.apoEmprAdi)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPLEADO_BASICA)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtAportacion+" del "+txtEmpleadoBasica);
             objPreMov.setMonto(osmpp.apoEmplBas);
             movsSeccionIzq.add(objPreMov);
             numFilasSeccionIzquierda++;
    	 }else{
    		if(osmpp.apoEmplBas>0) movimientosExistentes += txtAportacion+" del "+txtEmpleadoBasica+": "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.apoEmplBas)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPLEADO_ADICIONAL)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtAportacion+" del "+txtEmpleadoAdicional);
             objPreMov.setMonto(osmpp.apoEmplAdi);
             movsSeccionIzq.add(objPreMov);
             numFilasSeccionIzquierda++;
    	 }else{
    		if(osmpp.apoEmplAdi>0) movimientosExistentes += txtAportacion+" del "+txtEmpleadoAdicional+": "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.apoEmplAdi)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPLEADO_COMPLEMENTARIA)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtAportacion+" del "+txtEmpleadoComplementaria);
             objPreMov.setMonto(osmpp.apoEmplCom);
             movsSeccionIzq.add(objPreMov);
             numFilasSeccionIzquierda++;
    	 }else{
    		if(osmpp.apoEmplCom>0) movimientosExistentes += txtAportacion+" del "+txtEmpleadoComplementaria+": "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.apoEmplCom)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPLEADO_COMPLEMENTARIA_EXCEDIDA)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtAportacion+" del "+txtEmpleadoComplementariaExcedida);
             objPreMov.setMonto(osmpp.apoEmplComExc);
             movsSeccionIzq.add(objPreMov);
             numFilasSeccionIzquierda++;
    	 }else{
    		if(osmpp.apoEmplComExc>0) movimientosExistentes += txtAportacion+" del "+txtEmpleadoComplementariaExcedida+": "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.apoEmplComExc)+", ";
	     }

         if(numFilasSeccionDerecha>(numFilasSeccionIzquierda+SECCIONES_DE_SALDOS_SECCION_IZQUIERDA)){
             espaciosEnBlanco = numFilasSeccionDerecha-numFilasSeccionIzquierda-SECCIONES_DE_SALDOS_SECCION_IZQUIERDA;
         }

         /*ESPACIO(S) EN BLANCO*/
         for(int i=0; i<espaciosEnBlanco; i++){
             ObjPresentacionMovimiento objPreMov1 = new ObjPresentacionMovimiento();
             objPreMov1.setEtiqueta("&nbsp;");
             movsSeccionIzq.add(objPreMov1);
         }

         /*Al terminar de asignar los movimientos a su sección correspondiente, se regresan*/
         resultado.put("MovsIzq", movsSeccionIzq);
         resultado.put("MovsDer", movsSeccionDer);
         resultado.put("Osmpp", osmpp);
         resultado.put("OsmppLiq", osmppLiquidados);

        return resultado;
    }


 public Hashtable obtenerDatosResumenEstadoDeCuentaIndividualPP(int idGrupo, String plan, int idCuenta,int tipoUsuario,long fechaSeleccionada, String esParticipante) throws SQLException, NamingException, RemoteException{
        Hashtable resultado = new Hashtable();

        /*Se espera el poder ordenar los movimientos en dos columnas diferentes
         una izquierda que represente los movimientos de Aportaciones y sus intereses
         * y una seccion derecha donde aparezcan los egresos, y que no queden huecos
         * en presentación cuando aparece o no un movimiento definido en las Reglas de los Reportes.
         *
         */

         ArrayList movsSeccionIzq = new ArrayList();
         ArrayList movsSeccionDer = new ArrayList();

         /*Estas variables solo son necesarias si se quiere especificar la posicion exacta
          en donse se encontrarán el Total de Aportaciones y el Total de Intereses
          a la altura de la seccion derecha(que podria tener más filas y el reporte
          se vea más claro y mejor definido para la vista)*/
         int numFilasSeccionDerecha = 0;
         int numFilasSeccionIzquierda = 0;
         int espaciosEnBlanco = 0;
         int SECCIONES_DE_SALDOS_SECCION_IZQUIERDA = 2; //Que define que es para el SALDO APORTACIONES y el SALDO INTERESES

         String movimientosExistentes = "";

         Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

         ObjSaldosMovimientosPP osmpp = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoPP(idCuenta,idGrupo,0,fechaSeleccionada);

         String valoresReporte  = (String)parametros.get("11");
         while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";
         
/* Publicando textos personalizados en los encabezados del Reporte */
String[] encabezadoReporte = ((String)parametros.get("154")).split(",");
String txtAportacion = encabezadoReporte[0];
String txtInteres = encabezadoReporte[1];
String txtAportaciones = encabezadoReporte[2];
String txtIntereses = encabezadoReporte[3];
String txtAPORTACIONES = txtAportaciones.toUpperCase();
String txtINTERESES = txtIntereses.toUpperCase();
String txtEmpresa = encabezadoReporte[4];
String txtEmpleado = encabezadoReporte[5];
String txtBasica = encabezadoReporte[6];
String txtAdicional = encabezadoReporte[7];
String txtComplementaria = encabezadoReporte[8];
String txtComplementariaExcedida = encabezadoReporte[9];
String txtEmpresaBasica = txtEmpresa+" "+txtBasica;
String txtEmpresaAdicional = txtEmpresa+" "+txtAdicional;
String txtEmpleadoBasica = txtEmpleado+" "+txtBasica;
String txtEmpleadoAdicional = txtEmpleado+" "+txtAdicional;
String txtEmpleadoComplementaria = txtEmpleado+" "+txtComplementaria;
String txtEmpleadoComplementariaExcedida = txtEmpleado+" "+txtComplementariaExcedida;
/* Fin de la publicación de textos personalizados en los encabezados del Reporte */


         /*SECCION DERECHA DEL REPORTE*/

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPRESA_BASICA)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtInteres+" de la "+txtAportacion+" de la "+txtEmpresaBasica);
             objPreMov.setMonto(osmpp.intApoEmprBas);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmpp.intApoEmprBas>0) movimientosExistentes += txtInteres+" de la "+txtAportacion+" de la "+txtEmpresaBasica+": "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.intApoEmprBas)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPRESA_ADICIONAL)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtInteres+" de la "+txtAportacion+" de la "+txtEmpresaAdicional);
             objPreMov.setMonto(osmpp.intApoEmprAdi);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmpp.intApoEmprAdi>0) movimientosExistentes += txtInteres+" de la "+txtAportacion+" de la "+txtEmpresaAdicional+": "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.intApoEmprAdi)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPLEADO_BASICA)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtInteres+" de la "+txtAportacion+" del "+txtEmpleadoBasica);
             objPreMov.setMonto(osmpp.intApoEmplBas);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmpp.intApoEmplBas>0) movimientosExistentes += txtInteres+" de la "+txtAportacion+" del "+txtEmpleadoBasica+": "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.intApoEmplBas)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPLEADO_ADICIONAL)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtInteres+" de la "+txtAportacion+" del "+txtEmpleadoAdicional);
             objPreMov.setMonto(osmpp.intApoEmplAdi);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmpp.intApoEmplAdi>0) movimientosExistentes += txtInteres+" de la "+txtAportacion+" del "+txtEmpleadoAdicional+": "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.intApoEmplAdi)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPLEADO_COMPLEMENTARIA)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtInteres+" de la "+txtAportacion+" del "+txtEmpleadoComplementaria);
             objPreMov.setMonto(osmpp.intApoEmplCom);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmpp.intApoEmplCom>0) movimientosExistentes += txtInteres+" de la "+txtAportacion+" del "+txtEmpleadoComplementaria+": "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.intApoEmplCom)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPLEADO_COMPLEMENTARIA_EXCEDIDA)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtInteres+" de la "+txtAportacion+" del "+txtEmpleadoComplementariaExcedida);
             objPreMov.setMonto(osmpp.intApoEmplComExc);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmpp.intApoEmplComExc>0) movimientosExistentes += txtInteres+" de la "+txtAportacion+" del "+txtEmpleadoComplementariaExcedida+": " + sis.neg.HerramientasFormato.formatoNumero(osmpp.intApoEmplComExc)+", ";
	     }
         /*
         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERESES_MOVIMIENTOS_TRANSITO)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta("Intereses de Movimientos en Tránsito");
             objPreMov.setMonto(osmpp.intTransito);
             movsSeccionDer.add(objPreMov);
             numFilasSeccionDerecha++;
    	 }else{
    		if(osmpp.intTransito>0) movimientosExistentes += "Intereses de Movimientos en Tránsito: "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.intTransito)+", ";
	     }
         */
         /*SECCION IZQUIERDA DEL REPORTE*/

		 if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPRESA_BASICA)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtAportacion+" de la "+txtEmpresaBasica);
             objPreMov.setMonto(osmpp.apoEmprBas);
             movsSeccionIzq.add(objPreMov);
             numFilasSeccionIzquierda++;
    	 }else{
    		if(osmpp.apoEmprBas>0) movimientosExistentes += txtAportacion+" de la "+txtEmpresaBasica+": "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.apoEmprBas)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPRESA_ADICIONAL)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtAportacion+" de la "+txtEmpresaAdicional);
             objPreMov.setMonto(osmpp.apoEmprAdi);
             movsSeccionIzq.add(objPreMov);
             numFilasSeccionIzquierda++;
    	 }else{
    		if(osmpp.apoEmprAdi>0) movimientosExistentes += txtAportacion+" de la "+txtEmpresaAdicional+": "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.apoEmprAdi)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPLEADO_BASICA)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtAportacion+" del "+txtEmpleadoBasica);
             objPreMov.setMonto(osmpp.apoEmplBas);
             movsSeccionIzq.add(objPreMov);
             numFilasSeccionIzquierda++;
    	 }else{
    		if(osmpp.apoEmplBas>0) movimientosExistentes += txtAportacion+" del "+txtEmpleadoBasica+": "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.apoEmplBas)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPLEADO_ADICIONAL)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtAportacion+" del "+txtEmpleadoAdicional);
             objPreMov.setMonto(osmpp.apoEmplAdi);
             movsSeccionIzq.add(objPreMov);
             numFilasSeccionIzquierda++;
    	 }else{
    		if(osmpp.apoEmplAdi>0) movimientosExistentes += txtAportacion+" del "+txtEmpleadoAdicional+": "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.apoEmplAdi)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPLEADO_COMPLEMENTARIA)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtAportacion+" del "+txtEmpleadoComplementaria);
             objPreMov.setMonto(osmpp.apoEmplCom);
             movsSeccionIzq.add(objPreMov);
             numFilasSeccionIzquierda++;
    	 }else{
    		if(osmpp.apoEmplCom>0) movimientosExistentes += txtAportacion+" del "+txtEmpleadoComplementaria+": "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.apoEmplCom)+", ";
	     }

         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPLEADO_COMPLEMENTARIA_EXCEDIDA)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta(txtAportacion+" del "+txtEmpleadoComplementariaExcedida);
             objPreMov.setMonto(osmpp.apoEmplComExc);
             movsSeccionIzq.add(objPreMov);
             numFilasSeccionIzquierda++;
    	 }else{
    		if(osmpp.apoEmplComExc>0) movimientosExistentes += txtAportacion+" del "+txtEmpleadoComplementariaExcedida+": "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.apoEmplComExc)+", ";
	     }
         /*
         if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.MOVIMIENTOS_TRANSITO)=='1'){
             ObjPresentacionMovimiento objPreMov = new ObjPresentacionMovimiento();
             objPreMov.setEtiqueta("Movimientos en Tránsito");
             objPreMov.setMonto(osmpp.transito);
             movsSeccionIzq.add(objPreMov);
             numFilasSeccionIzquierda++;
    	 }else{
    		if(osmpp.transito>0) movimientosExistentes += "Movimientos en Tránsito: "+ sis.neg.HerramientasFormato.formatoNumero(osmpp.transito)+", ";
	     }
         */
         if(numFilasSeccionDerecha>(numFilasSeccionIzquierda+SECCIONES_DE_SALDOS_SECCION_IZQUIERDA)){
             espaciosEnBlanco = numFilasSeccionDerecha-numFilasSeccionIzquierda-SECCIONES_DE_SALDOS_SECCION_IZQUIERDA;
         }

         /*ESPACIO(S) EN BLANCO*/
         for(int i=0; i<espaciosEnBlanco; i++){
             ObjPresentacionMovimiento objPreMov1 = new ObjPresentacionMovimiento();
             objPreMov1.setEtiqueta("&nbsp;");
             movsSeccionIzq.add(objPreMov1);
         }

         /*Al terminar de asignar los movimientos a su sección correspondiente, se regresan*/
         resultado.put("MovsIzq", movsSeccionIzq);
         resultado.put("MovsDer", movsSeccionDer);
         resultado.put("Osmpp", osmpp);

        return resultado;
    }
}