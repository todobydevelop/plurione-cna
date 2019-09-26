package sis.neg;

import java.rmi.RemoteException;
import java.sql.SQLException;
import java.util.*;
import javax.naming.NamingException;
import sis.obj.ObjPrestamoOrdinario;
import sis.ejb.EjbParametrosRemote;
import sis.obj.ObjConstanteSistema;

public class NegValidacionPrestamo {
	public NegValidacionPrestamo() {
	}


	public boolean verificaNumeroDouble(String numero) throws Exception {
		try {
			Double numeroPrueba = Double.valueOf(numero);
		} catch (Exception e) {
			return false;
		}
		return true;
	}
        
        public String validaPrestamoOrdinario(long fechaEmpresa, long fechaPlan, Hashtable parametros){
            
            String resultado = "<b>No se puede solicitar el préstamo</b> <br><br>";
            boolean antiguedadEmpresa = false, antiguedadFondo = false;  
            
            Date fechaActual = new Date();
            int diasEnEmpresa = 0, diasEnPlan = 0;
            
            //Valida Fecha de acceso a la Empresa
            diasEnEmpresa   = sis.neg.HerramientasFecha.calculaDiferenciaDeFechas(new java.util.Date(fechaEmpresa), fechaActual);
            diasEnPlan      = sis.neg.HerramientasFecha.calculaDiferenciaDeFechas(new java.util.Date(fechaPlan), fechaActual); 
           
            if(((String)parametros.get("40")).equals("11")){// detectando que la empresa tiene activada la opcion simulador
                
                int tiempoEmpresa=0;     // parametro en anios
                int tiempoCaja=0;        // parametro en meses
                
                int diasPerAnio=Integer.parseInt((String)parametros.get("181"));
                
                tiempoEmpresa=Integer.parseInt((String)parametros.get("258"));
                tiempoCaja=Integer.parseInt((String)parametros.get("259"));

                if(diasEnEmpresa >= (tiempoEmpresa * diasPerAnio)){  // parametro descrito en anios
                    antiguedadEmpresa = true;
                }else{
                    resultado += "No se cumple con la antig&uuml;edad en la Empresa <BR>";
                }

                if((diasEnPlan >= (tiempoCaja * 30))){
                    antiguedadFondo = true;
                }else{
                    resultado += "No se cumple con la antig&uuml;edad en :" + (String)parametros.get("99") +" <BR>";
                }
                
                
                
            
            }else{// cuando no es simulador
            
            
            if(diasEnEmpresa >= (sis.neg.NegConstantes.VALIDA_PRESTAMOS_ORDINARIOS.ANTIGUEDAD_ANIOS_EMPRESA * 365)){
                antiguedadEmpresa = true;
            }else{
                resultado += "No se cumple con la antig&uuml;edad en la Empresa <BR>";
            }
            
            if((diasEnPlan >= (sis.neg.NegConstantes.VALIDA_PRESTAMOS_ORDINARIOS.ANTIGUEDAD_MESES_PLAN * 30))){
                antiguedadFondo = true;
            }else{
                resultado += "No se cumple con la antig&uuml;edad en :" + (String)parametros.get("99") +" <BR>";
            }
            } /////////////////////////////////////////////FIN ELSE SIMULADOR  
            if(antiguedadEmpresa && antiguedadFondo){
                resultado = "";
            }
            
            return resultado;
        }
        
        
        public ObjPrestamoOrdinario getInformacionPrestamoOrdinario(long fechaIngresoEmpresa,double salarioMensual, double maxPrestar){
            ObjPrestamoOrdinario objPrestamoOrdinario = new ObjPrestamoOrdinario();
                        
            int aniosEnEmpresa = sis.neg.HerramientasFecha.getNumeroAnios(new java.util.Date(fechaIngresoEmpresa), new java.util.Date());
            double cantidadAPrestar=0;
            switch(aniosEnEmpresa){
                
                case 0:
                        {
                    objPrestamoOrdinario.setMesesDeSalarioOtorgados(0);
                    objPrestamoOrdinario.setPlazoMaximoDePago(0);
                    cantidadAPrestar = salarioMensual * objPrestamoOrdinario.getMesesDeSalarioOtorgados();
                    if (cantidadAPrestar > maxPrestar) {
                        cantidadAPrestar = maxPrestar;
                    }
                    objPrestamoOrdinario.setMaximoAPrestar(cantidadAPrestar);
                    break;
                }   
                case 1:
                case 2:
                       {
                    objPrestamoOrdinario.setMesesDeSalarioOtorgados(1);
                    objPrestamoOrdinario.setPlazoMaximoDePago(12);
                    cantidadAPrestar = salarioMensual * objPrestamoOrdinario.getMesesDeSalarioOtorgados();
                    if (cantidadAPrestar > maxPrestar) {
                        cantidadAPrestar = maxPrestar;
                    }
                    objPrestamoOrdinario.setMaximoAPrestar(cantidadAPrestar);
                    break;
                }  
                case 3:
                case 4:
                case 5:
                case 6:
                     {
                    objPrestamoOrdinario.setMesesDeSalarioOtorgados(2);
                    objPrestamoOrdinario.setPlazoMaximoDePago(18);
                    cantidadAPrestar = salarioMensual * objPrestamoOrdinario.getMesesDeSalarioOtorgados();
                    if (cantidadAPrestar > maxPrestar) {
                        cantidadAPrestar = maxPrestar;
                    }
                    objPrestamoOrdinario.setMaximoAPrestar(cantidadAPrestar);
                    break;
                }                  
                case 7:
                case 8:
                case 9:
                case 10:
                case 11:    
                         {
                    objPrestamoOrdinario.setMesesDeSalarioOtorgados(3);
                    objPrestamoOrdinario.setPlazoMaximoDePago(24);
                    cantidadAPrestar = salarioMensual * objPrestamoOrdinario.getMesesDeSalarioOtorgados();
                    if (cantidadAPrestar > maxPrestar) {
                        cantidadAPrestar = maxPrestar;
                    }
                    objPrestamoOrdinario.setMaximoAPrestar(cantidadAPrestar);
                    break;
                }   
                case 12:
                case 13:
                case 14:
                case 15: 
                         {
                    objPrestamoOrdinario.setMesesDeSalarioOtorgados(4);
                    objPrestamoOrdinario.setPlazoMaximoDePago(36);
                    cantidadAPrestar = salarioMensual * objPrestamoOrdinario.getMesesDeSalarioOtorgados();
                    if (cantidadAPrestar > maxPrestar) {
                        cantidadAPrestar = maxPrestar;
                    }
                    objPrestamoOrdinario.setMaximoAPrestar(cantidadAPrestar);
                    break;
                }     
                        
                default: {
                    objPrestamoOrdinario.setMesesDeSalarioOtorgados(4);
                    objPrestamoOrdinario.setPlazoMaximoDePago(42);
                    cantidadAPrestar = salarioMensual * objPrestamoOrdinario.getMesesDeSalarioOtorgados();
                    if (cantidadAPrestar > maxPrestar) {
                        cantidadAPrestar = maxPrestar;
                    }
                    objPrestamoOrdinario.setMaximoAPrestar(cantidadAPrestar);
                    break;
                }  
            }

            
            return objPrestamoOrdinario;
        }

}
