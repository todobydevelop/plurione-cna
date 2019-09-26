/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.neg;

import java.rmi.RemoteException;
import java.util.*;
import sis.obj.*;

/**
 *
 * @author Alejandro Ramos
 */
public class NegCronograma {

    public Hashtable obtenerTotalInteresesDePrestamo(double montoPrestamo, int periodos, double tasaDiaria, int diasPorAnio,int numeroDias,int diferenciaDias) throws RemoteException{
        double totalIntereses = 0, pagoFijo = 0;
        double montoPrestamoInicial = montoPrestamo;

        Hashtable resultado = new Hashtable();

        Vector periodosCrono = new Vector();
        
        

        for(int i=0; i<periodos; i++){
            ObjCronograma objCronograma = new ObjCronograma();
            objCronograma.setPagoCapital(montoPrestamo);
            objCronograma.setPagoACapital(montoPrestamoInicial/periodos);
            
            if(i==0){
                if(diferenciaDias>0){
                    objCronograma.setInteresesDelPeriodo(objCronograma.getPagoCapital() * tasaDiaria * diferenciaDias);
                }else{
                    objCronograma.setInteresesDelPeriodo(objCronograma.getPagoCapital() * tasaDiaria * numeroDias);
                }
            }else{
                objCronograma.setInteresesDelPeriodo(objCronograma.getPagoCapital() * tasaDiaria * numeroDias);
            }
            
            objCronograma.setSaldoInsoluto(objCronograma.getPagoCapital()-objCronograma.getPagoACapital());
            objCronograma.setPagoVariable(objCronograma.getPagoACapital()+objCronograma.getInteresesDelPeriodo());

            periodosCrono.add(objCronograma);
            montoPrestamo = objCronograma.getSaldoInsoluto();
            totalIntereses += objCronograma.getInteresesDelPeriodo();
        }

        pagoFijo = (montoPrestamoInicial + totalIntereses) / periodos;

        resultado.put("periodosCrono", periodosCrono);
        resultado.put("pagoFijo", Double.valueOf(""+pagoFijo));
        resultado.put("totalIntereses", Double.valueOf(""+totalIntereses));
        resultado.put("resultadoPeriodos", resultado);

        return resultado;
    }

    public Hashtable obtenerTotalInteresesDePrestamoSegmentado(double montoPrestamoFinFondo, int periodosFinFondo, double montoPrestamoQuincenal, int periodosQuincenal, double tasaDiaria, int diasPorAnio,int numeroDias,int diferenciaDias) throws RemoteException{
        double totalIntereses = 0, pagoFijo = 0;
        double montoPrestamoInicial = montoPrestamoFinFondo + montoPrestamoQuincenal;
        double montoPrestamo = montoPrestamoFinFondo + montoPrestamoQuincenal;

        Hashtable resultado = new Hashtable();

        Vector periodosCrono = new Vector();

        for(int i=1; i<(periodosFinFondo); i++){
            ObjCronograma objCronograma = new ObjCronograma();
            objCronograma.setPagoCapital(montoPrestamo);
            
            if(i < periodosQuincenal+1){
                objCronograma.setPagoACapital(montoPrestamoQuincenal/periodosQuincenal);
            }
            /*
            if(i==1){
                if(diferenciaDias>0){
                    objCronograma.setInteresesDelPeriodo(objCronograma.getPagoCapital() * tasaDiaria * diferenciaDias);
                }else{
                    objCronograma.setInteresesDelPeriodo(objCronograma.getPagoCapital() * tasaDiaria * numeroDias);
                }
            }else{
                    */
                objCronograma.setInteresesDelPeriodo(objCronograma.getPagoCapital() * tasaDiaria * numeroDias);
           // }
            
            objCronograma.setSaldoInsoluto(objCronograma.getPagoCapital()-objCronograma.getPagoACapital());
            objCronograma.setPagoVariable(objCronograma.getPagoACapital()+objCronograma.getInteresesDelPeriodo());

            
            if(i < periodosQuincenal+1){
                pagoFijo += objCronograma.getPagoVariable();
            }else{
                objCronograma.setPagoFijo(objCronograma.getInteresesDelPeriodo());
            }
            
            periodosCrono.add(objCronograma);
            
            if(i < periodosQuincenal+1){
                montoPrestamo = objCronograma.getSaldoInsoluto();
            }else{
                montoPrestamo = montoPrestamoFinFondo;
            }
            totalIntereses += objCronograma.getInteresesDelPeriodo();
            

            
        }


        resultado.put("periodosCrono", periodosCrono);
        resultado.put("pagoFijo", (""+pagoFijo));
        resultado.put("totalIntereses", Double.valueOf(""+totalIntereses));
        resultado.put("resultadoPeriodos", resultado);

        return resultado;
    }

}
