package sis.neg;

import java.rmi.RemoteException;
import java.sql.SQLException;
import javax.naming.NamingException;
import sis.obj.*;
import java.util.*;

public class NegParametros {
	public NegParametros() {
	}

	public String modificaGrupo(int idGrupo, String nombreImagen, String banco) {
		try {
			Vector parametros = new Vector();

			ObjParametro objNombreImagen = new ObjParametro();
			objNombreImagen.setIdGrupo(idGrupo);
			objNombreImagen.setTipo(1);
			objNombreImagen.setValor(nombreImagen);

			ObjParametro objParametroBanco = new ObjParametro();
			objParametroBanco.setIdGrupo(idGrupo);
			objParametroBanco.setTipo(6);
			objParametroBanco.setValor(banco);

			parametros.addElement(objNombreImagen);
			parametros.addElement(objParametroBanco);

			new sis.ejb.AccesoEJB().inicializaEjbParametros().actualizarParametros(parametros);

		} catch (Exception e) {
			e.printStackTrace();
			return e.getMessage();
		}
		return null;
	}

    	public String modificaSalarioYRelacionados(int idGrupo, String salarioMin, String limiteSalariosMin, String dias) {
		try {
			Vector parametros = new Vector();

			ObjParametro objSalarioMin = new ObjParametro();
			objSalarioMin.setIdGrupo(idGrupo);
			objSalarioMin.setTipo(126);
			objSalarioMin.setValor(salarioMin);

			ObjParametro objLimiteSalariosMin = new ObjParametro();
			objLimiteSalariosMin.setIdGrupo(idGrupo);
			objLimiteSalariosMin.setTipo(127);
			objLimiteSalariosMin.setValor(limiteSalariosMin);

			ObjParametro objDias = new ObjParametro();
			objDias.setIdGrupo(idGrupo);
			objDias.setTipo(128);
			objDias.setValor(dias);

			parametros.addElement(objSalarioMin);
			parametros.addElement(objLimiteSalariosMin);
			parametros.addElement(objDias);

			new sis.ejb.AccesoEJB().inicializaEjbParametros().actualizarParametros(parametros);

		} catch (Exception e) {
			e.printStackTrace();
			return e.getMessage();
		}
		return null;
	}

	public String modificaGrupoOtrosParametros(int idGrupo, String promotor,String sucursal,String observaciones,String cartaCompromiso,String cartaRecursos,String cartaISR,String estatutos, String layout,String logo, String liquidado,String renovado,String contratoMonex,String porcentajeAportacion,
                String parametro202, String parametro203) {
		try {
			Vector parametros = new Vector();

			ObjParametro objParametroPromotor = new ObjParametro();
			objParametroPromotor.setIdGrupo(idGrupo);
			objParametroPromotor.setTipo(12);
			objParametroPromotor.setValor(promotor);

			ObjParametro objParametroSucursal = new ObjParametro();
			objParametroSucursal.setIdGrupo(idGrupo);
			objParametroSucursal.setTipo(13);
			objParametroSucursal.setValor(sucursal);

			ObjParametro objParametroObservaciones = new ObjParametro();
			objParametroObservaciones.setIdGrupo(idGrupo);
			objParametroObservaciones.setTipo(14);
			objParametroObservaciones.setValor(observaciones);

			ObjParametro objParametroCartaCompromiso = new ObjParametro();
			objParametroCartaCompromiso.setIdGrupo(idGrupo);
			objParametroCartaCompromiso.setTipo(15);
			objParametroCartaCompromiso.setValor(cartaCompromiso);

			ObjParametro objParametroCartaRecursos = new ObjParametro();
			objParametroCartaRecursos.setIdGrupo(idGrupo);
			objParametroCartaRecursos.setTipo(16);
			objParametroCartaRecursos.setValor(cartaRecursos);

			ObjParametro objParametroCartaISR = new ObjParametro();
			objParametroCartaISR.setIdGrupo(idGrupo);
			objParametroCartaISR.setTipo(17);
			objParametroCartaISR.setValor(cartaISR);

			ObjParametro objParametroEstatutos = new ObjParametro();
			objParametroEstatutos.setIdGrupo(idGrupo);
			objParametroEstatutos.setTipo(18);
			objParametroEstatutos.setValor(estatutos);

			ObjParametro objParametroLayout = new ObjParametro();
			objParametroLayout.setIdGrupo(idGrupo);
			objParametroLayout.setTipo(19);
			objParametroLayout.setValor(layout);

			ObjParametro objParametroLogo = new ObjParametro();
			objParametroLogo.setIdGrupo(idGrupo);
			objParametroLogo.setTipo(20);
			objParametroLogo.setValor(logo);

			ObjParametro objParametroLiquidado = new ObjParametro();
			objParametroLiquidado.setIdGrupo(idGrupo);
			objParametroLiquidado.setTipo(21);
			objParametroLiquidado.setValor(liquidado);

			ObjParametro objParametroRenovado = new ObjParametro();
			objParametroRenovado.setIdGrupo(idGrupo);
			objParametroRenovado.setTipo(22);
			objParametroRenovado.setValor(renovado);

			ObjParametro objParametroContratoMonex = new ObjParametro();
			objParametroContratoMonex.setIdGrupo(idGrupo);
			objParametroContratoMonex.setTipo(23);
			objParametroContratoMonex.setValor(contratoMonex);

			ObjParametro objParametroPorcentajeAportacion = new ObjParametro();
			objParametroPorcentajeAportacion.setIdGrupo(idGrupo);
			objParametroPorcentajeAportacion.setTipo(24);
			objParametroPorcentajeAportacion.setValor(porcentajeAportacion);

                        ObjParametro objParametro202 = new ObjParametro();
			objParametro202.setIdGrupo(idGrupo);
			objParametro202.setTipo(202);
			objParametro202.setValor(parametro202);

                        ObjParametro objParametro203 = new ObjParametro();
			objParametro203.setIdGrupo(idGrupo);
			objParametro203.setTipo(203);
			objParametro203.setValor(parametro203);

			parametros.addElement(objParametro202);
                        parametros.addElement(objParametro203);
                        parametros.addElement(objParametroPromotor);
			parametros.addElement(objParametroSucursal);
			parametros.addElement(objParametroObservaciones);
			parametros.addElement(objParametroCartaCompromiso);
			parametros.addElement(objParametroCartaRecursos);
			parametros.addElement(objParametroCartaISR);
			parametros.addElement(objParametroEstatutos);
			parametros.addElement(objParametroLayout);
			parametros.addElement(objParametroLogo);
			parametros.addElement(objParametroLiquidado);
			parametros.addElement(objParametroRenovado);
			parametros.addElement(objParametroContratoMonex);
			parametros.addElement(objParametroPorcentajeAportacion);

			new sis.ejb.AccesoEJB().inicializaEjbParametros().actualizarParametros(parametros);

		} catch (Exception e) {
			e.printStackTrace();
			return e.getMessage();
		}
		return null;
	}

	public String modificaGrupoPorSeccion(int idGrupo, int tipo, String valor,String comentariosResumenEsatdoCuenta ,String textoReporteF1, String numeroEmpleado, String periodoReporte,String datoParaDigitoVerificador, String numReferencias, String tipoCalculadora,String fechaFinDia, String clasificacion,String paginadoRep,String parametroNombresDispersion,String parametroNombresPromotor,String tamReporte, String cartaDeBienvenida[],String firma, String periodos, String modificaGrupoPorSeccion, String mostrarReportePrestamosSolicitados, String mostrarReportePrepagos, String mostrarAceptacion, String mostrarValidacion,String mostrarDescargaReportes,String textoAceptacion, String mostrarSubtotales, String mostrarReportePrestamos, String mostrarContadorEmpleados, String mostrarCifrasControl,String layoutConComision,String cargoDispersion, String nombreReporteFiniquito, String parametroNombresAnalista, String leyendaAportacionNoPermanente, String mostrarFondoDeContingencia, String textoEncabezadoReporte,String mostrarPorcentajeInversion,String etiquetaCuentaVirtual, String msgDisp, String hrInicioDisp, String hrFinDisp,String montoMenosComision, String confidencialidad, String comentariosEstadoDeCuenta,String mesesAcumulados, String mostrarPorcentajePrestamo, String mostrarNombreEmpresa, String mostrarElCronograma, String mostrarPorcentajeInversionPart,String mostrarDietzSimple,String estadoCtaReal,String mostrarSaldoDisponible,String mostrarSaldoComision,String saldosIniciales,String saldosFinales,String saldoDisponibleAPrestar,String montrarFirmaCartaDispersion,String formaPago1,String formaPago2,String formaPago3,String param195,String param196,String param197,String param198,String param200,String param201,String programaInversion,
                                              String etiquetaComisionPorAdministracion, String etiquetaComision2, String etiquetaComision3, String etiquetaComision4, String etiquetaComision5, String param213, String param214, String param215) {
		try {
			Vector parametros = new Vector();
			String [] tipoCalculadoraU  =	{"Ninguna","De Prestamos","De Universidades","De Prestamos General"};

			ObjParametro objParametro = new ObjParametro();
			objParametro.setIdGrupo(idGrupo);
			objParametro.setTipo(tipo);
			objParametro.setValor(valor);

			ObjParametro objTextoReporteF1 = new ObjParametro();
			objTextoReporteF1.setIdGrupo(idGrupo);
			objTextoReporteF1.setTipo(62);
			objTextoReporteF1.setValor(textoReporteF1);

			ObjParametro objNumeroEmpleado = new ObjParametro();
			objNumeroEmpleado.setIdGrupo(idGrupo);
			objNumeroEmpleado.setTipo(68);
			objNumeroEmpleado.setValor(numeroEmpleado);

			ObjParametro objPeriodoReporte = new ObjParametro();
			objPeriodoReporte.setIdGrupo(idGrupo);
			objPeriodoReporte.setTipo(70);
			objPeriodoReporte.setValor(periodoReporte);

			ObjParametro objDatoParaDigitoVerificador = new ObjParametro();
			objDatoParaDigitoVerificador.setIdGrupo(idGrupo);
			objDatoParaDigitoVerificador.setTipo(75);
			objDatoParaDigitoVerificador.setValor(datoParaDigitoVerificador);

			ObjParametro objNumReferencias = new ObjParametro();
			objNumReferencias.setIdGrupo(idGrupo);
			objNumReferencias.setTipo(77);
			objNumReferencias.setValor(numReferencias);

			ObjParametro objComentariosResumenEstadoCuenta = new ObjParametro();
			objComentariosResumenEstadoCuenta.setIdGrupo(idGrupo);
			objComentariosResumenEstadoCuenta.setTipo(91);
			objComentariosResumenEstadoCuenta.setValor(comentariosResumenEsatdoCuenta);


			ObjParametro objFinDia = new ObjParametro();
			objFinDia.setIdGrupo(idGrupo);
			objFinDia.setTipo(92);
			objFinDia.setValor(fechaFinDia);


			ObjParametro objClasificacion = new ObjParametro();
			objClasificacion.setIdGrupo(idGrupo);
			objClasificacion.setTipo(93);
			objClasificacion.setValor(clasificacion);

			ObjParametro objPaginadoRep = new ObjParametro();
			objPaginadoRep.setIdGrupo(idGrupo);
			objPaginadoRep.setTipo(94);
			objPaginadoRep.setValor(paginadoRep);

			ObjParametro objNombresDispersion = new ObjParametro();
			objNombresDispersion.setIdGrupo(idGrupo);
			objNombresDispersion.setTipo(95);
			objNombresDispersion.setValor(parametroNombresDispersion);

			ObjParametro objNombresPromotor = new ObjParametro();
			objNombresPromotor.setIdGrupo(idGrupo);
			objNombresPromotor.setTipo(97);
			objNombresPromotor.setValor(parametroNombresPromotor);


			ObjParametro objTamReportefiniquito = new ObjParametro();
			objTamReportefiniquito.setIdGrupo(idGrupo);
			objTamReportefiniquito.setTipo(96);
			objTamReportefiniquito.setValor(tamReporte);


			ObjParametro objTipoCalculadora = new ObjParametro();
			for(int i=0; i<tipoCalculadoraU.length; i++ ){
				if(tipoCalculadora.equals(tipoCalculadoraU[i])){
					objTipoCalculadora.setIdGrupo(idGrupo);
					objTipoCalculadora.setTipo(78);
					objTipoCalculadora.setValor(""+i);
					break;
				}
			}

			ObjParametro objFirma = new ObjParametro();
			objFirma.setIdGrupo(idGrupo);
			objFirma.setTipo(122);
			objFirma.setValor(firma);

			ObjParametro objperiodos = new ObjParametro();
			objperiodos.setIdGrupo(idGrupo);
			objperiodos.setTipo(123);
			objperiodos.setValor(periodos);

                        ObjParametro objGrupoPorSeccion = new ObjParametro();
			objGrupoPorSeccion.setIdGrupo(idGrupo);
			objGrupoPorSeccion.setTipo(129);
			objGrupoPorSeccion.setValor(modificaGrupoPorSeccion);

                        ObjParametro objMostrarReportePrestamosSolicitados = new ObjParametro();
			objMostrarReportePrestamosSolicitados.setIdGrupo(idGrupo);
			objMostrarReportePrestamosSolicitados.setTipo(135);
			objMostrarReportePrestamosSolicitados.setValor(mostrarReportePrestamosSolicitados);

                        ObjParametro objMostrarReportePrepagos = new ObjParametro();
			objMostrarReportePrepagos.setIdGrupo(idGrupo);
			objMostrarReportePrepagos.setTipo(137);
			objMostrarReportePrepagos.setValor(mostrarReportePrepagos);

                        ObjParametro objMostrarAceptacion = new ObjParametro();
			objMostrarAceptacion.setIdGrupo(idGrupo);
			objMostrarAceptacion.setTipo(139);
			objMostrarAceptacion.setValor(mostrarAceptacion);
                        
                        ObjParametro objMostrarValidacion = new ObjParametro();
			objMostrarValidacion.setIdGrupo(idGrupo);
			objMostrarValidacion.setTipo(262);
			objMostrarValidacion.setValor(mostrarValidacion);
                        
                        ObjParametro objMostrarDescargaReportes = new ObjParametro();
                        objMostrarDescargaReportes.setIdGrupo(idGrupo);
                        objMostrarDescargaReportes.setTipo(263);
                        objMostrarDescargaReportes.setValor(mostrarDescargaReportes);


                         ObjParametro objTextoAceptacion = new ObjParametro();
			objTextoAceptacion.setIdGrupo(idGrupo);
			objTextoAceptacion.setTipo(140);
			objTextoAceptacion.setValor(textoAceptacion);

                        ObjParametro objMostrarSubtotales = new ObjParametro();
			objMostrarSubtotales.setIdGrupo(idGrupo);
			objMostrarSubtotales.setTipo(141);
			objMostrarSubtotales.setValor(mostrarSubtotales);

                        ObjParametro objMostrarReportePrestamos = new ObjParametro();
			objMostrarReportePrestamos.setIdGrupo(idGrupo);
			objMostrarReportePrestamos.setTipo(142);
			objMostrarReportePrestamos.setValor(mostrarReportePrestamos);

                        ObjParametro objMostrarContadorEmpleados = new ObjParametro();
			objMostrarContadorEmpleados.setIdGrupo(idGrupo);
			objMostrarContadorEmpleados.setTipo(143);
			objMostrarContadorEmpleados.setValor(mostrarContadorEmpleados);

                        ObjParametro objMostrarCifrasControl = new ObjParametro();
			objMostrarCifrasControl.setIdGrupo(idGrupo);
			objMostrarCifrasControl.setTipo(144);
			objMostrarCifrasControl.setValor(mostrarCifrasControl);
                        
                        ObjParametro objLayoutConComision = new ObjParametro();
			objLayoutConComision.setIdGrupo(idGrupo);
			objLayoutConComision.setTipo(146);
			objLayoutConComision.setValor(layoutConComision);
                        
                        ObjParametro objCargoDispersion = new ObjParametro();
			objCargoDispersion.setIdGrupo(idGrupo);
			objCargoDispersion.setTipo(147);
			objCargoDispersion.setValor(cargoDispersion);
                        
                         
                        //CesarORG 060110: Nombre del reporte
                        ObjParametro objNombreReporteFiniquito = new ObjParametro();
			objTextoAceptacion.setIdGrupo(idGrupo);
			objTextoAceptacion.setTipo(149);
			objTextoAceptacion.setValor(nombreReporteFiniquito);

                        ObjParametro objNombreAnalistaDispersion = new ObjParametro();
			objNombreAnalistaDispersion.setIdGrupo(idGrupo);
			objNombreAnalistaDispersion.setTipo(150);
			objNombreAnalistaDispersion.setValor(parametroNombresAnalista);

                        ObjParametro objLeyendaAportacionNoPermanente = new ObjParametro();
			objLeyendaAportacionNoPermanente.setIdGrupo(idGrupo);
			objLeyendaAportacionNoPermanente.setTipo(151);
			objLeyendaAportacionNoPermanente.setValor(leyendaAportacionNoPermanente);

                        ObjParametro objMostrarFondoDeContingencia = new ObjParametro();
			objMostrarFondoDeContingencia.setIdGrupo(idGrupo);
			objMostrarFondoDeContingencia.setTipo(153);
			objMostrarFondoDeContingencia.setValor(mostrarFondoDeContingencia);

                        ObjParametro objTextoEncabezadoReporte = new ObjParametro();
			objTextoEncabezadoReporte.setIdGrupo(idGrupo);
			objTextoEncabezadoReporte.setTipo(154);
			objTextoEncabezadoReporte.setValor(textoEncabezadoReporte);

                        ObjParametro objMostrarPorcentajeInversion = new ObjParametro();
			objMostrarPorcentajeInversion.setIdGrupo(idGrupo);
			objMostrarPorcentajeInversion.setTipo(155);
			objMostrarPorcentajeInversion.setValor(mostrarPorcentajeInversion);

                        ObjParametro objEtiquetaCuentaVirtual = new ObjParametro();
			objEtiquetaCuentaVirtual.setIdGrupo(idGrupo);
			objEtiquetaCuentaVirtual.setTipo(156);
			objEtiquetaCuentaVirtual.setValor(etiquetaCuentaVirtual);

                        ObjParametro objMsgDisp = new ObjParametro();
			objMsgDisp.setIdGrupo(idGrupo);
			objMsgDisp.setTipo(157);
			objMsgDisp.setValor(msgDisp);

                        ObjParametro objHrInicioDisp = new ObjParametro();
			objHrInicioDisp.setIdGrupo(idGrupo);
			objHrInicioDisp.setTipo(158);
			objHrInicioDisp.setValor(hrInicioDisp);

                        ObjParametro objHrFinDisp = new ObjParametro();
			objHrFinDisp.setIdGrupo(idGrupo);
			objHrFinDisp.setTipo(159);
			objHrFinDisp.setValor(hrFinDisp);

                        ObjParametro objMontoMenosComision = new ObjParametro();
			objMontoMenosComision.setIdGrupo(idGrupo);
			objMontoMenosComision.setTipo(160);
			objMontoMenosComision.setValor(montoMenosComision);

                        ObjParametro objConfidencialidad = new ObjParametro();
			objConfidencialidad.setIdGrupo(idGrupo);
			objConfidencialidad.setTipo(164);
			objConfidencialidad.setValor(confidencialidad);

                        ObjParametro objComentariosEstadoDeCuenta = new ObjParametro();
			objComentariosEstadoDeCuenta.setIdGrupo(idGrupo);
			objComentariosEstadoDeCuenta.setTipo(167);
			objComentariosEstadoDeCuenta.setValor(comentariosEstadoDeCuenta);

                        ObjParametro objmesesAcumulados = new ObjParametro();
			objmesesAcumulados.setIdGrupo(idGrupo);
			objmesesAcumulados.setTipo(170);
			objmesesAcumulados.setValor(mesesAcumulados);

                        ObjParametro objMostrarPorcentajePrestamo = new ObjParametro();
			objMostrarPorcentajePrestamo.setIdGrupo(idGrupo);
			objMostrarPorcentajePrestamo.setTipo(171);
			objMostrarPorcentajePrestamo.setValor(mostrarPorcentajePrestamo);

                        ObjParametro objMostrarNombreEmpresa = new ObjParametro();
			objMostrarNombreEmpresa.setIdGrupo(idGrupo);
			objMostrarNombreEmpresa.setTipo(173);
			objMostrarNombreEmpresa.setValor(mostrarNombreEmpresa);

                        ObjParametro objMostrarElCronograma = new ObjParametro();
			objMostrarElCronograma.setIdGrupo(idGrupo);
			objMostrarElCronograma.setTipo(176);
			objMostrarElCronograma.setValor(mostrarElCronograma);

                        ObjParametro objMostrarPorcentajeInversionPart = new ObjParametro();
			objMostrarPorcentajeInversionPart.setIdGrupo(idGrupo);
			objMostrarPorcentajeInversionPart.setTipo(178);
			objMostrarPorcentajeInversionPart.setValor(mostrarPorcentajeInversionPart);

                        ObjParametro objMostrarDietzSimple = new ObjParametro();
			objMostrarDietzSimple.setIdGrupo(idGrupo);
			objMostrarDietzSimple.setTipo(179);
			objMostrarDietzSimple.setValor(mostrarDietzSimple);

                        ObjParametro objEstadoCtaReal = new ObjParametro();
			objEstadoCtaReal.setIdGrupo(idGrupo);
			objEstadoCtaReal.setTipo(180);
			objEstadoCtaReal.setValor(estadoCtaReal);

                        ObjParametro objMostrarSaldoDisponible = new ObjParametro();
			objMostrarSaldoDisponible.setIdGrupo(idGrupo);
			objMostrarSaldoDisponible.setTipo(183);
			objMostrarSaldoDisponible.setValor(mostrarSaldoDisponible);

                        ObjParametro objMostrarSaldoComision = new ObjParametro();
			objMostrarSaldoComision.setIdGrupo(idGrupo);
			objMostrarSaldoComision.setTipo(186);
			objMostrarSaldoComision.setValor(mostrarSaldoComision);

                        ObjParametro objSaldosIniciales = new ObjParametro();
			objSaldosIniciales.setIdGrupo(idGrupo);
			objSaldosIniciales.setTipo(187);
			objSaldosIniciales.setValor(saldosIniciales);

                        ObjParametro objSaldosFinales = new ObjParametro();
			objSaldosFinales.setIdGrupo(idGrupo);
			objSaldosFinales.setTipo(188);
			objSaldosFinales.setValor(saldosFinales);
                        
                        ObjParametro objSaldoDisponibleAPrestar = new ObjParametro();
			objSaldoDisponibleAPrestar.setIdGrupo(idGrupo);
			objSaldoDisponibleAPrestar.setTipo(253);
			objSaldoDisponibleAPrestar.setValor(saldoDisponibleAPrestar);

                        ObjParametro objMontrarFirmaCartaDispersion = new ObjParametro();
			objMontrarFirmaCartaDispersion.setIdGrupo(idGrupo);
			objMontrarFirmaCartaDispersion.setTipo(189);
			objMontrarFirmaCartaDispersion.setValor(montrarFirmaCartaDispersion);

                        ObjParametro objFormaPago1 = new ObjParametro();
			objFormaPago1.setIdGrupo(idGrupo);
			objFormaPago1.setTipo(192);
			objFormaPago1.setValor(formaPago1);

                        ObjParametro objFormaPago2 = new ObjParametro();
			objFormaPago2.setIdGrupo(idGrupo);
			objFormaPago2.setTipo(193);
			objFormaPago2.setValor(formaPago2);

                        ObjParametro objFormaPago3 = new ObjParametro();
			objFormaPago3.setIdGrupo(idGrupo);
			objFormaPago3.setTipo(194);
			objFormaPago3.setValor(formaPago3);

                        ObjParametro objParam195 = new ObjParametro();
			objParam195.setIdGrupo(idGrupo);
			objParam195.setTipo(195);
			objParam195.setValor(param195);

                        ObjParametro objParam196 = new ObjParametro();
			objParam196.setIdGrupo(idGrupo);
			objParam196.setTipo(196);
			objParam196.setValor(param196);

                        ObjParametro objParam197 = new ObjParametro();
			objParam197.setIdGrupo(idGrupo);
			objParam197.setTipo(197);
			objParam197.setValor(param197);

                        ObjParametro objParam198 = new ObjParametro();
			objParam198.setIdGrupo(idGrupo);
			objParam198.setTipo(198);
			objParam198.setValor(param198);

                        ObjParametro objParam200 = new ObjParametro();
			objParam200.setIdGrupo(idGrupo);
			objParam200.setTipo(200);
			objParam200.setValor(param200);

                        ObjParametro objParam201 = new ObjParametro();
			objParam201.setIdGrupo(idGrupo);
			objParam201.setTipo(201);
			objParam201.setValor(param201);
                                
                        ObjParametro objProgramaInversion = new ObjParametro();
			objProgramaInversion.setIdGrupo(idGrupo);
			objProgramaInversion.setTipo(211);
			objProgramaInversion.setValor(programaInversion);

                        ObjParametro objEtiquetaComisionPorAdministracion = new ObjParametro();
			objEtiquetaComisionPorAdministracion.setIdGrupo(idGrupo);
			objEtiquetaComisionPorAdministracion.setTipo(206);
			objEtiquetaComisionPorAdministracion.setValor(etiquetaComisionPorAdministracion);

                        ObjParametro objEtiquetaComision2 = new ObjParametro();
			objEtiquetaComision2.setIdGrupo(idGrupo);
			objEtiquetaComision2.setTipo(207);
			objEtiquetaComision2.setValor(etiquetaComision2);

                        ObjParametro objEtiquetaComision3 = new ObjParametro();
			objEtiquetaComision3.setIdGrupo(idGrupo);
			objEtiquetaComision3.setTipo(208);
			objEtiquetaComision3.setValor(etiquetaComision3);

                        ObjParametro objEtiquetaComision4 = new ObjParametro();
			objEtiquetaComision4.setIdGrupo(idGrupo);
			objEtiquetaComision4.setTipo(209);
			objEtiquetaComision4.setValor(etiquetaComision4);

                        ObjParametro objEtiquetaComision5 = new ObjParametro();
			objEtiquetaComision5.setIdGrupo(idGrupo);
			objEtiquetaComision5.setTipo(210);
			objEtiquetaComision5.setValor(etiquetaComision5);
                        
                        ObjParametro objParam213 = new ObjParametro();
			objParam213.setIdGrupo(idGrupo);
			objParam213.setTipo(213);
			objParam213.setValor(param213);
                        
                        ObjParametro objParam214 = new ObjParametro();
			objParam214.setIdGrupo(idGrupo);
			objParam214.setTipo(214);
			objParam214.setValor(param214);
                        
                        ObjParametro objParam215 = new ObjParametro();
			objParam215.setIdGrupo(idGrupo);
			objParam215.setTipo(215);
			objParam215.setValor(param215);
                        
                        parametros.addElement(objParam215);
                        parametros.addElement(objParam214);
                        parametros.addElement(objParam213);
                        parametros.addElement(objEtiquetaComisionPorAdministracion);
                        parametros.addElement(objEtiquetaComision2);
                        parametros.addElement(objEtiquetaComision3);
                        parametros.addElement(objEtiquetaComision4);
                        parametros.addElement(objEtiquetaComision5);
                        parametros.addElement(objProgramaInversion);
                        parametros.addElement(objParam201);
                        parametros.addElement(objParam200);
                        parametros.addElement(objParam198);
                        parametros.addElement(objParam197);
                        parametros.addElement(objParam195);
                        parametros.addElement(objParam196);
                        parametros.addElement(objFormaPago3);
                        parametros.addElement(objFormaPago2);
                        parametros.addElement(objFormaPago1);
                        parametros.addElement(objMontrarFirmaCartaDispersion);
                        parametros.addElement(objMostrarSaldoComision);
			parametros.addElement(objParametro);
			parametros.addElement(objTextoReporteF1);
			parametros.addElement(objNumeroEmpleado);
			parametros.addElement(objPeriodoReporte);
			parametros.addElement(objDatoParaDigitoVerificador);
			parametros.addElement(objNumReferencias);
			parametros.addElement(objTipoCalculadora);
			parametros.addElement(objComentariosResumenEstadoCuenta);
			parametros.addElement(objFinDia);
			parametros.addElement(objClasificacion);
			parametros.addElement(objPaginadoRep);
			parametros.addElement(objNombresDispersion);
			parametros.addElement(objNombresPromotor);
			parametros.addElement(objTamReportefiniquito);
			parametros.addElement(objFirma);
			parametros.addElement(objperiodos);
                        parametros.addElement(objGrupoPorSeccion);
                        parametros.addElement(objMostrarReportePrestamosSolicitados);
                        parametros.addElement(objMostrarReportePrepagos);
                        parametros.addElement(objMostrarAceptacion);
                        parametros.addElement(objMostrarValidacion);
                        parametros.addElement(objMostrarDescargaReportes);
                        parametros.addElement(objTextoAceptacion);
                        parametros.addElement(objMostrarSubtotales);
                        parametros.addElement(objMostrarReportePrestamos);
                        parametros.addElement(objMostrarContadorEmpleados);
                        parametros.addElement(objMostrarCifrasControl);
                        parametros.addElement(objLayoutConComision);
                        parametros.addElement(objCargoDispersion);
                        parametros.addElement(objNombreReporteFiniquito);
                        parametros.addElement(objNombreAnalistaDispersion);
                        parametros.addElement(objLeyendaAportacionNoPermanente);
                        parametros.addElement(objMostrarFondoDeContingencia);
                        parametros.addElement(objTextoEncabezadoReporte);
                        parametros.addElement(objMostrarPorcentajeInversion);
                        parametros.addElement(objEtiquetaCuentaVirtual);
                        parametros.addElement(objMsgDisp);
                        parametros.addElement(objHrInicioDisp);
                        parametros.addElement(objHrFinDisp);
                        parametros.addElement(objMontoMenosComision);
                        parametros.addElement(objConfidencialidad);
                        parametros.addElement(objComentariosEstadoDeCuenta);
                        parametros.addElement(objmesesAcumulados);
                        parametros.addElement(objMostrarPorcentajePrestamo);
                        parametros.addElement(objMostrarNombreEmpresa);
                        parametros.addElement(objMostrarElCronograma);
                        parametros.addElement(objMostrarPorcentajeInversionPart);
                        parametros.addElement(objMostrarDietzSimple);
                        parametros.addElement(objEstadoCtaReal);
                        parametros.addElement(objMostrarSaldoDisponible);
                        parametros.addElement(objSaldosIniciales);
                        parametros.addElement(objSaldosFinales);
                        parametros.addElement(objSaldoDisponibleAPrestar);

			/* Agregado por Carlos Olaguibert el 11/06/2008 para texto de Carta de bienvenida */
			for(int i = 0; i< cartaDeBienvenida.length ; i++){
				ObjParametro objCartaDeBienvenida = new ObjParametro();
				objCartaDeBienvenida.setIdGrupo(idGrupo);
				objCartaDeBienvenida.setTipo(119 + i);
				objCartaDeBienvenida.setValor(cartaDeBienvenida[i]);

				parametros.addElement(objCartaDeBienvenida); //agrega el parametro
			}
			/**********************************************************************************/

			new sis.ejb.AccesoEJB().inicializaEjbParametros().actualizarParametros(parametros);

		} catch (Exception e) {
			String metodo = "String modificaGrupoPorSeccion(" + idGrupo + ", " + tipo + ", " + valor + ", " + comentariosResumenEsatdoCuenta + ", " + textoReporteF1 + ", " + numeroEmpleado + ", " + periodoReporte + ", " + datoParaDigitoVerificador + ", " + numReferencias + ", " + tipoCalculadora + ", " + fechaFinDia + ", " + clasificacion + ", " + paginadoRep + ", " + parametroNombresDispersion + ", " + parametroNombresPromotor + ", " + tamReporte + ", " + cartaDeBienvenida + ", " + firma + ", " + periodos + ", " + modificaGrupoPorSeccion + ", " + mostrarReportePrestamosSolicitados + ", " + mostrarReportePrepagos + ", " + mostrarAceptacion + ", " + mostrarValidacion + ", " + mostrarDescargaReportes + ", " + textoAceptacion + ", " + mostrarSubtotales + ", " + mostrarReportePrestamos + ", " + mostrarContadorEmpleados + ", " + mostrarCifrasControl + ", " + layoutConComision + ", " + cargoDispersion + ", " + nombreReporteFiniquito + ", " + parametroNombresAnalista + ", " + leyendaAportacionNoPermanente + ", " + mostrarFondoDeContingencia + ", " + textoEncabezadoReporte + ", " + mostrarPorcentajeInversion + ", " + etiquetaCuentaVirtual + ", " + msgDisp + ", " + hrInicioDisp + ", " + hrFinDisp + ")";
			System.out.println("Error en el metodo: "+metodo+" por causa de "+e.getCause()+" "+e.getMessage());

			return e.getMessage();
		}
		return null;
	}

	public String modificaGrupoSeccionPrestamos(int idGrupo,String tasa, String comision,String admitePrestamos,String aniosEmpresa,String mesesCapital,String fechaMaximaPrestamos,String numeroPrestamos,String maximoPrestamos,String cobroIntereses,String prestamosMayores,String mecanicaPrestamosMayores,String opcionPrestamo,String numeroOpcionPrestamo, String descontarComision, String descontarIntereses, String cumplirReglas, String porcentajeDeducciones, String porcentajeDeduccionesRespecto, String prestamoAfectaIntFondo, String periodicidad, String dispersionPorIgual, String repartirInteresesFinFondo, String considerarInteresesNegativos, String distrIntSinTomarPrestamos, String repartirIntereses, String dispersionPorIgualATodos, String intPrestAportPatrimoniales, String parametroDireccionCorreos, String mensajeTexto, String mostrarMensajeTexto, String opcionesMensajeEnCombo, String opcionesDePago, String fechamaximaPagoPrestamos, String validarXPrestamo, String porcentajeIntRecPresFondoContingencia, String mostrarCentavos,String segmentarPrestamos,String mensajeConfPrestamo1,String mensajeConfPrestamo2,String cronogramaInfonavit,String modoDeCalculo,String historicosRetroactivos,String participantePrestamos,String capitalizarIntereses, String mostrarComisionPrestamoEnComisiones, String conteoPrestamos, String idEnDolicitudes,
                                                    String especificacionVariable, String idPrestamoEmpresa, String autPrestamos,String maximoPrestamosAnalista, String maxGarantia, String maxOrdinarios, String tiempoEmpresa, String tiempoCaja, String msjSolicitudPrestamos,String prestamosentreplanes,String conteoprestamosentreplanes, String porcentajeprestamosEY, String quincenasCalculadoraEY[],String fechainicialCalculadoraEY, String inicioFinLimiteEY[]) { // MONEXCAMBIOS8 SE AGREGÓ EL NUEVO PARAMETRO AL MÉTODO ORIGINAL
         
		try {
			Vector parametros = new Vector();
			long fechaMaximaPrestamosNueva = HerramientasFecha.convierteCadenaCortaALong(fechaMaximaPrestamos);
			String[] opciones = new String[] {"43", "44", "45","98"};
			String [] mecanicaDeducciones = {"Salario Neto","Salario Bruto"};

			ObjParametro objDescontarComision = new ObjParametro();
			objDescontarComision.setIdGrupo(idGrupo);
			objDescontarComision.setTipo(27);
			objDescontarComision.setValor(descontarIntereses);

			ObjParametro objDescontarIntereses = new ObjParametro();
			objDescontarIntereses.setIdGrupo(idGrupo);
			objDescontarIntereses.setTipo(26);
			objDescontarIntereses.setValor(descontarComision);

			ObjParametro objParametroTasa = new ObjParametro();
			objParametroTasa.setIdGrupo(idGrupo);
			objParametroTasa.setTipo(8);
			objParametroTasa.setValor(tasa);

			ObjParametro objParametroComision = new ObjParametro();
			objParametroComision.setIdGrupo(idGrupo);
			objParametroComision.setTipo(9);
			objParametroComision.setValor(comision);

			ObjParametro objParametroAdmitePrestamos = new
				ObjParametro();
			objParametroAdmitePrestamos.setIdGrupo(idGrupo);
			objParametroAdmitePrestamos.setTipo(10);
			objParametroAdmitePrestamos.setValor(admitePrestamos);

			ObjParametro objParametroAniosEmpresa = new
				ObjParametro();
			objParametroAniosEmpresa.setIdGrupo(idGrupo);
			objParametroAniosEmpresa.setTipo(36);
			objParametroAniosEmpresa.setValor(aniosEmpresa);

			ObjParametro objParametroMesesCapital = new
				ObjParametro();
			objParametroMesesCapital.setIdGrupo(idGrupo);
			objParametroMesesCapital.setTipo(37);
			objParametroMesesCapital.setValor(mesesCapital);

			ObjParametro objParametroNumeroPrestamos = new
				ObjParametro();
			objParametroNumeroPrestamos.setIdGrupo(idGrupo);
			objParametroNumeroPrestamos.setTipo(39);
			objParametroNumeroPrestamos.setValor(numeroPrestamos);

			ObjParametro objParametroMaximoPrestamos = new
				ObjParametro();
			objParametroMaximoPrestamos.setIdGrupo(idGrupo);
			objParametroMaximoPrestamos.setTipo(42);
			objParametroMaximoPrestamos.setValor(maximoPrestamos);

			ObjParametro objParametroCobroIntereses = new
				ObjParametro();
			objParametroCobroIntereses.setIdGrupo(idGrupo);
			objParametroCobroIntereses.setTipo(34);
			objParametroCobroIntereses.setValor(cobroIntereses);

			ObjParametro objParametroPrestamosMayores = new
				ObjParametro();
			objParametroPrestamosMayores.setIdGrupo(idGrupo);
			objParametroPrestamosMayores.setTipo(41);
			objParametroPrestamosMayores.setValor(prestamosMayores);

			ObjParametro objParametroFechaMaximaPrestamos = new
				ObjParametro();
			objParametroFechaMaximaPrestamos.setIdGrupo(idGrupo);
			objParametroFechaMaximaPrestamos.setTipo(38);
			objParametroFechaMaximaPrestamos.setValor("" +
				fechaMaximaPrestamosNueva);

			ObjParametro objParametroMecanicaPrestamosMayores = new
				ObjParametro();
			objParametroMecanicaPrestamosMayores.setIdGrupo(idGrupo);
			objParametroMecanicaPrestamosMayores.setTipo(40);
			objParametroMecanicaPrestamosMayores.setValor(
				mecanicaPrestamosMayores);

			for (int i = 0; i < opciones.length; i++) {
				if (opciones[i].equals(numeroOpcionPrestamo)) {
					ObjParametro objParametroOpcionPrestamo = new
						ObjParametro();
					objParametroOpcionPrestamo.setIdGrupo(idGrupo);
					objParametroOpcionPrestamo.setTipo(Integer.
						parseInt(numeroOpcionPrestamo));
					objParametroOpcionPrestamo.setValor(
						opcionPrestamo);
					parametros.addElement(
						objParametroOpcionPrestamo);
				} else {
					ObjParametro objParametroOpcionPrestamo = new
						ObjParametro();
					objParametroOpcionPrestamo.setIdGrupo(idGrupo);
					objParametroOpcionPrestamo.setTipo(Integer.
						parseInt(
							opciones[i]));
					objParametroOpcionPrestamo.setValor("0");
					parametros.addElement(
						objParametroOpcionPrestamo);
				}
			}

			ObjParametro objCumplirReglas = new ObjParametro();
			objCumplirReglas.setIdGrupo(idGrupo);
			objCumplirReglas.setTipo(60);
			objCumplirReglas.setValor(cumplirReglas);

			ObjParametro objPorcentajeDeducciones = new ObjParametro();
			objPorcentajeDeducciones.setIdGrupo(idGrupo);
			objPorcentajeDeducciones.setTipo(63);
			objPorcentajeDeducciones.setValor(porcentajeDeducciones);

			ObjParametro objPrestamoAfectaIntFondo = new ObjParametro();
			objPrestamoAfectaIntFondo.setIdGrupo(idGrupo);
			objPrestamoAfectaIntFondo.setTipo(65);
			objPrestamoAfectaIntFondo.setValor(prestamoAfectaIntFondo);
		//	periodicidad
			ObjParametro objPorcentajeDeduccionesRespecto = new ObjParametro();
			for(int i=0; i<mecanicaDeducciones.length; i++ ){
				if(porcentajeDeduccionesRespecto.equals(mecanicaDeducciones[i])){
					objPorcentajeDeduccionesRespecto.setIdGrupo(idGrupo);
					objPorcentajeDeduccionesRespecto.setTipo(64);
					objPorcentajeDeduccionesRespecto.setValor(""+i);
					break;
				}
			}

			ObjParametro objPeriodicidad = new ObjParametro();
			objPeriodicidad.setIdGrupo(idGrupo);
			objPeriodicidad.setTipo(69);
			objPeriodicidad.setValor(periodicidad);

			ObjParametro objDispersionPorIgual = new ObjParametro();
			objDispersionPorIgual.setIdGrupo(idGrupo);
			objDispersionPorIgual.setTipo(71);
			objDispersionPorIgual.setValor(dispersionPorIgual);

			ObjParametro objRepartirInteresesFinFondo = new ObjParametro();
			objRepartirInteresesFinFondo.setIdGrupo(idGrupo);
			objRepartirInteresesFinFondo.setTipo(72);
			objRepartirInteresesFinFondo.setValor(repartirInteresesFinFondo);

			ObjParametro objConsiderarInteresesNegativos = new ObjParametro();
			objConsiderarInteresesNegativos.setIdGrupo(idGrupo);
			objConsiderarInteresesNegativos.setTipo(73);
			objConsiderarInteresesNegativos.setValor(considerarInteresesNegativos);
                        
			ObjParametro objMostrarComisionPrestamoEnComisiones = new ObjParametro();
			objMostrarComisionPrestamoEnComisiones.setIdGrupo(idGrupo);
			objMostrarComisionPrestamoEnComisiones.setTipo(199);
			objMostrarComisionPrestamoEnComisiones.setValor(mostrarComisionPrestamoEnComisiones);

			ObjParametro objDistrIntSinTomarPrestamos = new ObjParametro();
			objDistrIntSinTomarPrestamos.setIdGrupo(idGrupo);
			objDistrIntSinTomarPrestamos.setTipo(76);
			objDistrIntSinTomarPrestamos.setValor(distrIntSinTomarPrestamos);

			ObjParametro objRepartirIntereses = new ObjParametro();
			objRepartirIntereses.setIdGrupo(idGrupo);
			objRepartirIntereses.setTipo(86);
			objRepartirIntereses.setValor(repartirIntereses);

			ObjParametro objDispersionPorIgualATodos = new ObjParametro();
			objDispersionPorIgualATodos.setIdGrupo(idGrupo);
			objDispersionPorIgualATodos.setTipo(118);
			objDispersionPorIgualATodos.setValor(dispersionPorIgualATodos);

			ObjParametro objIntPrestAportPatrimoniales = new ObjParametro();
			objIntPrestAportPatrimoniales.setIdGrupo(idGrupo);
			objIntPrestAportPatrimoniales.setTipo(124);
			objIntPrestAportPatrimoniales.setValor(intPrestAportPatrimoniales);

            ObjParametro objListaCorreos = new ObjParametro();
			objListaCorreos.setIdGrupo(idGrupo);
			objListaCorreos.setTipo(125);
			objListaCorreos.setValor(parametroDireccionCorreos);

            ObjParametro objMensajeTexto = new ObjParametro();
			objMensajeTexto.setIdGrupo(idGrupo);
			objMensajeTexto.setTipo(130);
			objMensajeTexto.setValor(mensajeTexto);

            ObjParametro objMostrarMensajeTexto = new ObjParametro();
			objMostrarMensajeTexto.setIdGrupo(idGrupo);
			objMostrarMensajeTexto.setTipo(131);
			objMostrarMensajeTexto.setValor(mostrarMensajeTexto);

            ObjParametro objOpcionesMensajeEnCombo = new ObjParametro();
			objOpcionesMensajeEnCombo.setIdGrupo(idGrupo);
			objOpcionesMensajeEnCombo.setTipo(132);
			objOpcionesMensajeEnCombo.setValor(opcionesMensajeEnCombo);

            ObjParametro objOpcionesDePago = new ObjParametro();
			objOpcionesDePago.setIdGrupo(idGrupo);
			objOpcionesDePago.setTipo(133);
			objOpcionesDePago.setValor(opcionesDePago);

            ObjParametro objFechamaximaPagoPrestamos = new ObjParametro();
			objFechamaximaPagoPrestamos.setIdGrupo(idGrupo);
			objFechamaximaPagoPrestamos.setTipo(134);
			objFechamaximaPagoPrestamos.setValor("" + HerramientasFecha.convierteCadenaCortaALong(fechamaximaPagoPrestamos));

            ObjParametro objValidarXPrestamo = new ObjParametro();
			objValidarXPrestamo.setIdGrupo(idGrupo);
			objValidarXPrestamo.setTipo(136);
			objValidarXPrestamo.setValor(validarXPrestamo);

            ObjParametro objorcentajeIntRecPresFondoContingencia = new ObjParametro();
			objorcentajeIntRecPresFondoContingencia.setIdGrupo(idGrupo);
			objorcentajeIntRecPresFondoContingencia.setTipo(152);
			objorcentajeIntRecPresFondoContingencia.setValor(porcentajeIntRecPresFondoContingencia);

                        ObjParametro obMostrarCentavos = new ObjParametro();
			obMostrarCentavos.setIdGrupo(idGrupo);
			obMostrarCentavos.setTipo(162);
			obMostrarCentavos.setValor(mostrarCentavos);

                        ObjParametro obSegmentarPrestamos = new ObjParametro();
			obSegmentarPrestamos.setIdGrupo(idGrupo);
			obSegmentarPrestamos.setTipo(168);
			obSegmentarPrestamos.setValor(segmentarPrestamos);

                        ObjParametro objMensajeConfPrestamo1 = new ObjParametro();
			objMensajeConfPrestamo1.setIdGrupo(idGrupo);
			objMensajeConfPrestamo1.setTipo(174);
			objMensajeConfPrestamo1.setValor(mensajeConfPrestamo1);

                        ObjParametro objMensajeConfPrestamo2 = new ObjParametro();
			objMensajeConfPrestamo2.setIdGrupo(idGrupo);
			objMensajeConfPrestamo2.setTipo(175);
			objMensajeConfPrestamo2.setValor(mensajeConfPrestamo2);

                        ObjParametro objCronogramaInfonavit = new ObjParametro();
			objCronogramaInfonavit.setIdGrupo(idGrupo);
			objCronogramaInfonavit.setTipo(177);
			objCronogramaInfonavit.setValor(cronogramaInfonavit);

                        ObjParametro objModoDeCalculo = new ObjParametro();
			objModoDeCalculo.setIdGrupo(idGrupo);
			objModoDeCalculo.setTipo(182);
			objModoDeCalculo.setValor(modoDeCalculo);

                        ObjParametro objHistoricosRetroactivos = new ObjParametro();
			objHistoricosRetroactivos.setIdGrupo(idGrupo);
			objHistoricosRetroactivos.setTipo(184);
			objHistoricosRetroactivos.setValor(historicosRetroactivos);

                        ObjParametro objParticipantePrestamos = new ObjParametro();
			objParticipantePrestamos.setIdGrupo(idGrupo);
			objParticipantePrestamos.setTipo(190);
			objParticipantePrestamos.setValor(participantePrestamos);

                        ObjParametro objCapitalizarIntereses = new ObjParametro();
			objCapitalizarIntereses.setIdGrupo(idGrupo);
			objCapitalizarIntereses.setTipo(191);
			objCapitalizarIntereses.setValor(capitalizarIntereses);
                        
                        ObjParametro objConteoPrestamos = new ObjParametro();
			objConteoPrestamos.setIdGrupo(idGrupo);
			objConteoPrestamos.setTipo(245);
			objConteoPrestamos.setValor(conteoPrestamos);
                        
                        ObjParametro objIdEnDolicitudes = new ObjParametro();
			objIdEnDolicitudes.setIdGrupo(idGrupo);
			objIdEnDolicitudes.setTipo(246);
			objIdEnDolicitudes.setValor(idEnDolicitudes);
                        
                        
                        ObjParametro objAutPrestamo = new ObjParametro();
                        objAutPrestamo.setIdGrupo(idGrupo);
                        objAutPrestamo.setTipo(254);
                        objAutPrestamo.setValor(autPrestamos);
                        
                        ObjParametro objprestamosentreplanes = new ObjParametro(); // MONEXCAMBIOS8
                        objprestamosentreplanes.setIdGrupo(idGrupo);
                        objprestamosentreplanes.setTipo(264);
                        objprestamosentreplanes.setValor(prestamosentreplanes);
                        
                        ObjParametro objnumeroprestamosentreplanes = new ObjParametro(); // MONEXCAMBIOS8
                        objnumeroprestamosentreplanes.setIdGrupo(idGrupo);
                        objnumeroprestamosentreplanes.setTipo(265);
                        objnumeroprestamosentreplanes.setValor(conteoprestamosentreplanes);
                        
                        ObjParametro objporcentajecalculadoraEY = new ObjParametro(); // MONEXCAMBIOS8
                        objporcentajecalculadoraEY.setIdGrupo(idGrupo);
                        objporcentajecalculadoraEY.setTipo(267);
                        objporcentajecalculadoraEY.setValor(porcentajeprestamosEY);
                        
                        //MONEXCAMBIOS8
                        //EL SIGUIENTE OBJETO SE OCUPA PARA GUARDAR LAS 21 QUINCENAS DEL NUEVO REQUERIMIENTO DE MANCERA,
                        //EL PARAMETRO ES 269, SE USA UN FOR PARA GUARDAR TODAS LAS FECHAS CONCATENANDO UNA , POR CADA ELEMENTO
                        //A EXCEPCIÓN DEL ULTIMO ELEMENTO, LA VARIABLE CADENA GUARDA TODA LA CADENA DE LAS 21 QUINCENAS
                        
                        ObjParametro objquincenasCalculadoraEY = new ObjParametro();
                        String cadena = "";
			for(int i=0; i<quincenasCalculadoraEY.length; i++ ){
                          
                            if(i==20 ){
                                cadena += ""+HerramientasFecha.convierteCadenaCortaALong(quincenasCalculadoraEY[i]);
                            }else{
                                 cadena += HerramientasFecha.convierteCadenaCortaALong(quincenasCalculadoraEY[i])+",";
                            }
                            System.out.print(HerramientasFecha.convierteCadenaCortaALong(quincenasCalculadoraEY[i])+",");
				objquincenasCalculadoraEY.setValor(""+cadena);
					objquincenasCalculadoraEY.setIdGrupo(idGrupo);
					objquincenasCalculadoraEY.setTipo(269);
					
				
				
			}
                        //MONEXCAMBIOS8
                        //PARAMETRO 268 QUE GUARDA LA FECHA INICIAL DE LA CALCULADORA DE MANCERA
                        ObjParametro objFechaInicialCalculadoraEY = new ObjParametro();
			objFechaInicialCalculadoraEY.setIdGrupo(idGrupo);
			objFechaInicialCalculadoraEY.setTipo(268);
			objFechaInicialCalculadoraEY.setValor("" + HerramientasFecha.convierteCadenaCortaALong(fechainicialCalculadoraEY));
                        
                         //MONEXCAMBIOS8
                        //PARAMETRO 266 QUE GUARDA EL INICIO, FIN Y LIMITE DE PRESTAMO DE LA CALCULADORA EY
                        
                         ObjParametro objInicioFinLimiteEY = new ObjParametro();
                        String cadenaInicioFinLimite = "";
			for(int i=0; i<inicioFinLimiteEY.length; i++ ){
                          
                            if(i==4 ){
                                cadenaInicioFinLimite += ""+inicioFinLimiteEY[i];
                            }else{
                                 cadenaInicioFinLimite += inicioFinLimiteEY[i]+",";
                            }
                            System.out.print(inicioFinLimiteEY[i]+",");
				objInicioFinLimiteEY.setValor(""+cadenaInicioFinLimite);
					objInicioFinLimiteEY.setIdGrupo(idGrupo);
					objInicioFinLimiteEY.setTipo(266);
					
				
				
			}
                       
                        ObjParametro objEspecificacionVariable = new ObjParametro();
			objEspecificacionVariable.setIdGrupo(idGrupo);
			objEspecificacionVariable.setTipo(49);
			objEspecificacionVariable.setValor(especificacionVariable);
                        
                        ObjParametro objIdPrestamoEmpresa = new ObjParametro();
			objIdPrestamoEmpresa.setIdGrupo(idGrupo);
			objIdPrestamoEmpresa.setTipo(254);
			objIdPrestamoEmpresa.setValor(idPrestamoEmpresa);
                        
                        ObjParametro objPrestamoAnalista = new ObjParametro();
			objPrestamoAnalista.setIdGrupo(idGrupo);
			objPrestamoAnalista.setTipo(255);
			objPrestamoAnalista.setValor(maximoPrestamosAnalista);
                        
                        ObjParametro objSimulador = new ObjParametro();
                        objSimulador.setIdGrupo(idGrupo);
			objSimulador.setTipo(256);
			objSimulador.setValor(maxGarantia);  
                        
                        ObjParametro objSimulador2 = new ObjParametro();
                        objSimulador2.setIdGrupo(idGrupo);
			objSimulador2.setTipo(257);
			objSimulador2.setValor(maxOrdinarios);
                        
                        ObjParametro objSimulador3 = new ObjParametro();
                        objSimulador3.setIdGrupo(idGrupo);
			objSimulador3.setTipo(258);
			objSimulador3.setValor(tiempoEmpresa);  
                        
                        ObjParametro objSimulador4 = new ObjParametro();
                        objSimulador4.setIdGrupo(idGrupo);
			objSimulador4.setTipo(259);
			objSimulador4.setValor(tiempoCaja);
                        
                        ObjParametro objParam = new ObjParametro();
                        objParam.setIdGrupo(idGrupo);
			objParam.setTipo(260);
			objParam.setValor(msjSolicitudPrestamos);
                        

                        parametros.addElement(objSimulador);
                        parametros.addElement(objSimulador2);                        
                        parametros.addElement(objSimulador3);
                        parametros.addElement(objSimulador4);
                        parametros.addElement(objParam);
                        parametros.addElement(objprestamosentreplanes); // MONEXCAMBIOS8
                         parametros.addElement(objnumeroprestamosentreplanes); // MONEXCAMBIOS8
                         parametros.addElement(objporcentajecalculadoraEY); // MONEXCAMBIOS8
                          parametros.addElement(objquincenasCalculadoraEY); // MONEXCAMBIOS8
                           parametros.addElement(objFechaInicialCalculadoraEY); //MONEXCAMBIOS8
                           parametros.addElement(objInicioFinLimiteEY); //MONEXCAMBIOS8
                        parametros.addElement(objPrestamoAnalista);
                        parametros.addElement(objIdPrestamoEmpresa);
                        parametros.addElement(objEspecificacionVariable);
                        parametros.addElement(objIdEnDolicitudes);
                        parametros.addElement(objConteoPrestamos);
                        parametros.addElement(objCapitalizarIntereses);
                        parametros.addElement(objParticipantePrestamos);
                        parametros.addElement(objHistoricosRetroactivos);
			parametros.addElement(objPrestamoAfectaIntFondo);
			parametros.addElement(objDescontarComision);
			parametros.addElement(objDescontarIntereses);
			parametros.addElement(objParametroTasa);
			parametros.addElement(objParametroComision);
			parametros.addElement(objParametroAdmitePrestamos);
			parametros.addElement(objParametroAniosEmpresa);
			parametros.addElement(objParametroMesesCapital);
			parametros.addElement(objParametroNumeroPrestamos);
			parametros.addElement(objParametroMaximoPrestamos);
			parametros.addElement(objParametroCobroIntereses);
			parametros.addElement(objParametroPrestamosMayores);
			parametros.addElement(objParametroFechaMaximaPrestamos);
			parametros.addElement(objParametroMecanicaPrestamosMayores);
			parametros.addElement(objCumplirReglas);
			parametros.addElement(objPorcentajeDeducciones);
			parametros.addElement(objPorcentajeDeduccionesRespecto);
			parametros.addElement(objPeriodicidad);
			parametros.addElement(objDispersionPorIgual);
			parametros.addElement(objRepartirInteresesFinFondo);
			parametros.addElement(objConsiderarInteresesNegativos);
			parametros.addElement(objMostrarComisionPrestamoEnComisiones);
			parametros.addElement(objDistrIntSinTomarPrestamos);
			parametros.addElement(objRepartirIntereses);
			parametros.addElement(objDispersionPorIgualATodos);
			parametros.addElement(objIntPrestAportPatrimoniales);
                        parametros.addElement(objListaCorreos);
                        parametros.addElement(objMensajeTexto);
                        parametros.addElement(objMostrarMensajeTexto);
                        parametros.addElement(objOpcionesMensajeEnCombo);
                        parametros.addElement(objOpcionesDePago);
                        parametros.addElement(objFechamaximaPagoPrestamos);
                        parametros.addElement(objValidarXPrestamo);
                        parametros.addElement(objorcentajeIntRecPresFondoContingencia);
                        parametros.addElement(obMostrarCentavos);
                        parametros.addElement(obSegmentarPrestamos);
                        parametros.addElement(objMensajeConfPrestamo1);
                        parametros.addElement(objMensajeConfPrestamo2);
                        parametros.addElement(objCronogramaInfonavit);
                        parametros.addElement(objModoDeCalculo);
                        parametros.addElement(objAutPrestamo);


			new sis.ejb.AccesoEJB().inicializaEjbParametros().actualizarParametros(parametros);

		} catch (Exception e) {
			e.printStackTrace();
			return e.getMessage();
		}
		return null;
	}

	public String modificaGrupoSeccionReglasDelFondo(int idGrupo, String fechaFinDeFondo, String fechaInicioFondo, String identificador, String premioAlAhorro, String porcPremioAlAhorro, String formaDeRepartir, String titulo_fondo, String esquemaSegmentacion, String liquidada, String comisionAdministracion,String movimientosInformativos,String fechaMovimientosInformativos,String empresaMto,String diasPorAnio) {
		try {
			Vector parametros = new Vector();

			long fechaFinDeFondoNueva = HerramientasFecha.convierteCadenaCortaALong(fechaFinDeFondo);
			long fechaInicioFondoNueva = HerramientasFecha.convierteCadenaCortaALong(fechaInicioFondo);
                        long fechaMovimientosInformativosNueva = HerramientasFecha.convierteCadenaCortaALong(fechaMovimientosInformativos);

			ObjParametro objParametroFechaFinDeFondo = new ObjParametro();
			objParametroFechaFinDeFondo.setIdGrupo(idGrupo);
			objParametroFechaFinDeFondo.setTipo(2);
			objParametroFechaFinDeFondo.setValor("" + fechaFinDeFondoNueva);

			ObjParametro objParametroFechaInicioFondo = new ObjParametro();
			objParametroFechaInicioFondo.setIdGrupo(idGrupo);
			objParametroFechaInicioFondo.setTipo(3);
			objParametroFechaInicioFondo.setValor("" + fechaInicioFondoNueva);

			ObjParametro objParametroIdentificadorFondo = new ObjParametro();
			objParametroIdentificadorFondo.setIdGrupo(idGrupo);
			objParametroIdentificadorFondo.setTipo(82);
			objParametroIdentificadorFondo.setValor("" + identificador);

			ObjParametro objParametroPremioAlAhorro = new ObjParametro();
			objParametroPremioAlAhorro.setIdGrupo(idGrupo);
			objParametroPremioAlAhorro.setTipo(83);
			objParametroPremioAlAhorro.setValor(premioAlAhorro);

			ObjParametro objParametroPorcPremioAlAhorro = new ObjParametro();
			objParametroPorcPremioAlAhorro.setIdGrupo(idGrupo);
			objParametroPorcPremioAlAhorro.setTipo(84);
			objParametroPorcPremioAlAhorro.setValor(porcPremioAlAhorro);

			ObjParametro objParametroFormaDeRepartir = new ObjParametro();
			objParametroFormaDeRepartir.setIdGrupo(idGrupo);
			objParametroFormaDeRepartir.setTipo(85);
			objParametroFormaDeRepartir.setValor(formaDeRepartir);

			ObjParametro objParametroTituloFondo = new ObjParametro();
			objParametroTituloFondo.setIdGrupo(idGrupo);
			objParametroTituloFondo.setTipo(99);
			objParametroTituloFondo.setValor(titulo_fondo);

                        ObjParametro objParametroEsquemaSegmentacion = new ObjParametro();
			objParametroEsquemaSegmentacion.setIdGrupo(idGrupo);
			objParametroEsquemaSegmentacion.setTipo(145);
			objParametroEsquemaSegmentacion.setValor(esquemaSegmentacion);

			ObjParametro objParametroEmpresaLiquidada = new ObjParametro();
			objParametroEmpresaLiquidada.setIdGrupo(idGrupo);
			objParametroEmpresaLiquidada.setTipo(163);
			objParametroEmpresaLiquidada.setValor(liquidada);
                        
                        ObjParametro objParametroComisionAdministracion = new ObjParametro();
			objParametroComisionAdministracion.setIdGrupo(idGrupo);
			objParametroComisionAdministracion.setTipo(247);
			objParametroComisionAdministracion.setValor(comisionAdministracion);

                        ObjParametro objMovimientosInformativos = new ObjParametro();
			objMovimientosInformativos.setIdGrupo(idGrupo);
			objMovimientosInformativos.setTipo(165);
			objMovimientosInformativos.setValor(movimientosInformativos);

                        ObjParametro objFechaMovimientosInformativosNueva = new ObjParametro();
			objFechaMovimientosInformativosNueva.setIdGrupo(idGrupo);
			objFechaMovimientosInformativosNueva.setTipo(166);
			objFechaMovimientosInformativosNueva.setValor("" + fechaMovimientosInformativosNueva);

                        ObjParametro objEmpresaMto = new ObjParametro();
			objEmpresaMto.setIdGrupo(idGrupo);
			objEmpresaMto.setTipo(169);
			objEmpresaMto.setValor(empresaMto);

                        ObjParametro objDiasPorAnio = new ObjParametro();
			objDiasPorAnio.setIdGrupo(idGrupo);
			objDiasPorAnio.setTipo(181);
			objDiasPorAnio.setValor(diasPorAnio);

                        if(liquidada.equals("Si")){
                            new sis.ejb.AccesoEJB().inicializaEjbGrupos().modificaNombreDeGrupo(idGrupo);
                        }

			parametros.addElement(objParametroFechaFinDeFondo);
			parametros.addElement(objParametroFechaInicioFondo);
			parametros.addElement(objParametroIdentificadorFondo);
			parametros.addElement(objParametroPremioAlAhorro);
			parametros.addElement(objParametroPorcPremioAlAhorro);
			parametros.addElement(objParametroFormaDeRepartir);
			parametros.addElement(objParametroTituloFondo);
                        parametros.addElement(objParametroEsquemaSegmentacion);
                        parametros.addElement(objParametroEmpresaLiquidada);
                        parametros.addElement(objParametroComisionAdministracion);
                        parametros.addElement(objMovimientosInformativos);
                        parametros.addElement(objFechaMovimientosInformativosNueva);
                        parametros.addElement(objEmpresaMto);
                        parametros.addElement(objDiasPorAnio);

			new sis.ejb.AccesoEJB().inicializaEjbParametros().actualizarParametros(parametros);

		} catch (Exception e) {
			e.printStackTrace();
			return e.getMessage();
		}
		return null;
	}

	public String modificaGrupoSeccionIntereses(int idGrupo, String porcentaje,String repartoIntereses) {
		try {
			Vector parametros = new Vector();

			ObjParametro objParametroPorcentaje = new ObjParametro();
			objParametroPorcentaje.setIdGrupo(idGrupo);
			objParametroPorcentaje.setTipo(74);
			objParametroPorcentaje.setValor(porcentaje);

                        ObjParametro objRepartoIntereses = new ObjParametro();
			objRepartoIntereses.setIdGrupo(idGrupo);
			objRepartoIntereses.setTipo(172);
			objRepartoIntereses.setValor(repartoIntereses);

			parametros.addElement(objParametroPorcentaje);
                        parametros.addElement(objRepartoIntereses);

			new sis.ejb.AccesoEJB().inicializaEjbParametros().actualizarParametros(parametros);

		} catch (Exception e) {
			e.printStackTrace();
			return e.getMessage();
		}
		return null;
	}

	public String modificaGrupoSeccionAportacionesDelFondo(int idGrupo, String fechaProximaAportacion, String periodicidad, String porcentajeMaximo, String porcentajeMaximoRespecto, String valorPorcentajeMaximo, String mecanicaAportacionMax, String montoMaximo, String porcentajeMinimo, String porcentajeMinimoRespecto, String valorPorcentajeMinimo, String mecanicaAportacionMin, String montoMinimo, String primerDia, String segundoDia , String tipoArchivoUtilizado, String ap1, String ap2, String ap3, String ap4, String ap5, String ao1, String ao2, String ao3, String ao4, String au1, String au2, String au3, String au4, String ae1, String ae2, String ae3, String ae4, String ae5, String comDepExtr,String clasificacionCodigos,String empresaTipoJabil,String param216,String param239,
                                                                String mPersonasDesignadas, String mBeneficiariosAportaciones, String mBeneficiariosSeguros, String mAseguradora, String mResumenUniversitarias,String param248,String param249,String param250,String param251,String param252){
		try {
			Vector parametros = new Vector();
			String[] mecanicas = {"Salario Neto","Salario Bruto"};
			String[] tipoArchivoAportacion  =	{"Sin información de Salario","Con información de Salario","Monex", "Monex Multiplan", "Fonac","Infonavit","Educacional","-"};

			//long fechaProximaAportacionNueva = HerramientasFecha.convierteCadenaCortaALong(fechaProximaAportacion);

			ObjParametro objParametroFechaProximaAportacion = new ObjParametro();
			objParametroFechaProximaAportacion.setIdGrupo(idGrupo);
			objParametroFechaProximaAportacion.setTipo(4);
			objParametroFechaProximaAportacion.setValor("" + fechaProximaAportacion);

			ObjParametro objParametroPeriodicidad = new ObjParametro();
			objParametroPeriodicidad.setIdGrupo(idGrupo);
			objParametroPeriodicidad.setTipo(5);
			objParametroPeriodicidad.setValor(periodicidad);

			ObjParametro objParametroPorcentajeMaximo = new ObjParametro();
			objParametroPorcentajeMaximo.setIdGrupo(idGrupo);
			objParametroPorcentajeMaximo.setTipo(29);
			objParametroPorcentajeMaximo.setValor(porcentajeMaximo);

			ObjParametro objPorcentajeMaximoRespecto = new ObjParametro();
			objPorcentajeMaximoRespecto.setIdGrupo(idGrupo);
			objPorcentajeMaximoRespecto.setTipo(52);
			objPorcentajeMaximoRespecto.setValor(porcentajeMaximoRespecto);

			ObjParametro objValorPorcentajeMaximo = new ObjParametro();
			objValorPorcentajeMaximo.setIdGrupo(idGrupo);
			objValorPorcentajeMaximo.setTipo(50);
			objValorPorcentajeMaximo.setValor(valorPorcentajeMaximo);

			ObjParametro objMecanicaAportacionMax = new ObjParametro();
			for(int i=0; i<mecanicas.length; i++ ){
				if(mecanicaAportacionMax.equals(mecanicas[i])){
					objMecanicaAportacionMax.setIdGrupo(idGrupo);
					objMecanicaAportacionMax.setTipo(51);
					objMecanicaAportacionMax.setValor(""+i);
					break;
				}
			}

			ObjParametro objMontoMaximo = new ObjParametro();
			objMontoMaximo.setIdGrupo(idGrupo);
			objMontoMaximo.setTipo(53);
			objMontoMaximo.setValor(montoMaximo);

			ObjParametro objParametroPorcentajeMinimo = new ObjParametro();
			objParametroPorcentajeMinimo.setIdGrupo(idGrupo);
			objParametroPorcentajeMinimo.setTipo(54);
			objParametroPorcentajeMinimo.setValor(porcentajeMinimo);

			ObjParametro objPorcentajeMinimoRespecto = new ObjParametro();
			objPorcentajeMinimoRespecto.setIdGrupo(idGrupo);
			objPorcentajeMinimoRespecto.setTipo(55);
			objPorcentajeMinimoRespecto.setValor(porcentajeMinimoRespecto);

			ObjParametro objValorPorcentajeMinimo = new ObjParametro();
			objValorPorcentajeMinimo.setIdGrupo(idGrupo);
			objValorPorcentajeMinimo.setTipo(56);
			objValorPorcentajeMinimo.setValor(valorPorcentajeMinimo);

			ObjParametro objMecanicaAportacionMin = new ObjParametro();
			for(int i=0; i<mecanicas.length; i++ ){
				if(mecanicaAportacionMin.equals(mecanicas[i])){
					objMecanicaAportacionMin.setIdGrupo(idGrupo);
					objMecanicaAportacionMin.setTipo(57);
					objMecanicaAportacionMin.setValor(""+i);
					break;
				}
			}

			ObjParametro objMontoMinimo = new ObjParametro();
			objMontoMinimo.setIdGrupo(idGrupo);
			objMontoMinimo.setTipo(58);
			objMontoMinimo.setValor(montoMinimo);

			ObjParametro objParametroPrimerDia = new ObjParametro();
			objParametroPrimerDia.setIdGrupo(idGrupo);
			objParametroPrimerDia.setTipo(47);
			objParametroPrimerDia.setValor(primerDia);

			ObjParametro objParametroSegundoDia = new ObjParametro();
			objParametroSegundoDia.setIdGrupo(idGrupo);
			objParametroSegundoDia.setTipo(48);
			objParametroSegundoDia.setValor(segundoDia);

			ObjParametro objTipoArchivoUtilizado = new ObjParametro();
			for(int i=0; i<tipoArchivoAportacion.length; i++ ){
				if(tipoArchivoUtilizado.equals(tipoArchivoAportacion[i])){
					objTipoArchivoUtilizado.setIdGrupo(idGrupo);
					objTipoArchivoUtilizado.setTipo(59);
					objTipoArchivoUtilizado.setValor(""+i);
					break;
				}
			}

                        //TODO: Se elimina por solicitud de Fernando Hernández, a pesar de que se había agregado por su solicitud
//			ObjParametro objParametroCamposReporte = new ObjParametro();
//			if(tipoArchivoUtilizado.equals("Monex Multiplan")){
//				objParametroCamposReporte.setIdGrupo(idGrupo);
//				objParametroCamposReporte.setTipo(11);
//				objParametroCamposReporte.setValor("001111111111110111111111111111110001100111111000000000000000000");
//			}

			ObjParametro objap1 = new ObjParametro();
			objap1.setIdGrupo(idGrupo);
			objap1.setTipo(100);
			objap1.setValor(ap1);

			ObjParametro objap2 = new ObjParametro();
			objap2.setIdGrupo(idGrupo);
			objap2.setTipo(101);
			objap2.setValor(ap2);

			ObjParametro objap3 = new ObjParametro();
			objap3.setIdGrupo(idGrupo);
			objap3.setTipo(102);
			objap3.setValor(ap3);

			ObjParametro objap4 = new ObjParametro();
			objap4.setIdGrupo(idGrupo);
			objap4.setTipo(103);
			objap4.setValor(ap4);

			ObjParametro objap5 = new ObjParametro();
			objap5.setIdGrupo(idGrupo);
			objap5.setTipo(104);
			objap5.setValor(ap5);

			ObjParametro objao1 = new ObjParametro();
			objao1.setIdGrupo(idGrupo);
			objao1.setTipo(105);
			objao1.setValor(ao1);

			ObjParametro objao2 = new ObjParametro();
			objao2.setIdGrupo(idGrupo);
			objao2.setTipo(106);
			objao2.setValor(ao2);

			ObjParametro objao3 = new ObjParametro();
			objao3.setIdGrupo(idGrupo);
			objao3.setTipo(107);
			objao3.setValor(ao3);

			ObjParametro objao4 = new ObjParametro();
			objao4.setIdGrupo(idGrupo);
			objao4.setTipo(108);
			objao4.setValor(ao4);

			ObjParametro objau1 = new ObjParametro();
			objau1.setIdGrupo(idGrupo);
			objau1.setTipo(109);
			objau1.setValor(au1);

			ObjParametro objau2 = new ObjParametro();
			objau2.setIdGrupo(idGrupo);
			objau2.setTipo(110);
			objau2.setValor(au2);

			ObjParametro objau3 = new ObjParametro();
			objau3.setIdGrupo(idGrupo);
			objau3.setTipo(111);
			objau3.setValor(au3);

			ObjParametro objau4 = new ObjParametro();
			objau4.setIdGrupo(idGrupo);
			objau4.setTipo(112);
			objau4.setValor(au4);

			ObjParametro objae1 = new ObjParametro();
			objae1.setIdGrupo(idGrupo);
			objae1.setTipo(113);
			objae1.setValor(ae1);

			ObjParametro objae2 = new ObjParametro();
			objae2.setIdGrupo(idGrupo);
			objae2.setTipo(114);
			objae2.setValor(ae2);

			ObjParametro objae3 = new ObjParametro();
			objae3.setIdGrupo(idGrupo);
			objae3.setTipo(115);
			objae3.setValor(ae3);

			ObjParametro objae4 = new ObjParametro();
			objae4.setIdGrupo(idGrupo);
			objae4.setTipo(116);
			objae4.setValor(ae4);

			ObjParametro objae5 = new ObjParametro();
			objae5.setIdGrupo(idGrupo);
			objae5.setTipo(117);
			objae5.setValor(ae5);

			ObjParametro objComDepExtr = new ObjParametro();
			objComDepExtr.setIdGrupo(idGrupo);
			objComDepExtr.setTipo(79);
			objComDepExtr.setValor(comDepExtr);

			ObjParametro objClasificacionCodigos = new ObjParametro();
			objClasificacionCodigos.setIdGrupo(idGrupo);
			objClasificacionCodigos.setTipo(185);
			objClasificacionCodigos.setValor(clasificacionCodigos);
                        
                        ObjParametro objEmpresaTipoJabil = new ObjParametro();
			objEmpresaTipoJabil.setIdGrupo(idGrupo);
			objEmpresaTipoJabil.setTipo(212);
			objEmpresaTipoJabil.setValor(empresaTipoJabil);
                        
                        ObjParametro objParam216 = new ObjParametro();
			objParam216.setIdGrupo(idGrupo);
			objParam216.setTipo(216);
			objParam216.setValor(param216);
                        
                        ObjParametro objParam239 = new ObjParametro();
			objParam239.setIdGrupo(idGrupo);
			objParam239.setTipo(239);
			objParam239.setValor(param239);
                        
                        ObjParametro objParam240 = new ObjParametro();
			objParam240.setIdGrupo(idGrupo);
			objParam240.setTipo(240);
			objParam240.setValor(mPersonasDesignadas);
                        
                        ObjParametro objParam241 = new ObjParametro();
			objParam241.setIdGrupo(idGrupo);
			objParam241.setTipo(241);
			objParam241.setValor(mBeneficiariosAportaciones);
                        
                        ObjParametro objParam242 = new ObjParametro();
			objParam242.setIdGrupo(idGrupo);
			objParam242.setTipo(242);
			objParam242.setValor(mBeneficiariosSeguros);
                        
                        ObjParametro objParam243 = new ObjParametro();
			objParam243.setIdGrupo(idGrupo);
			objParam243.setTipo(243);
			objParam243.setValor(mAseguradora);
                        
                        ObjParametro objParam244 = new ObjParametro();
			objParam244.setIdGrupo(idGrupo);
			objParam244.setTipo(244);
			objParam244.setValor(mResumenUniversitarias);
                        
                        ObjParametro objParam248 = new ObjParametro();
			objParam248.setIdGrupo(idGrupo);
			objParam248.setTipo(248);
			objParam248.setValor(param248);
                        
                        ObjParametro objParam249 = new ObjParametro();
			objParam249.setIdGrupo(idGrupo);
			objParam249.setTipo(249);
			objParam249.setValor(param249);
                        
                        ObjParametro objParam250 = new ObjParametro();
			objParam250.setIdGrupo(idGrupo);
			objParam250.setTipo(250);
			objParam250.setValor(param250);
                        
                        ObjParametro objParam251 = new ObjParametro();
			objParam251.setIdGrupo(idGrupo);
			objParam251.setTipo(251);
			objParam251.setValor(param251);
                        
                        ObjParametro objParam252 = new ObjParametro();
			objParam252.setIdGrupo(idGrupo);
			objParam252.setTipo(252);
			objParam252.setValor(param252);
                        
                        parametros.addElement(objParam252);
                        parametros.addElement(objParam251);
                        parametros.addElement(objParam250);
                        parametros.addElement(objParam249);
                        parametros.addElement(objParam248);
                        parametros.addElement(objParam240);
                        parametros.addElement(objParam241);
                        parametros.addElement(objParam242);
                        parametros.addElement(objParam243);
                        parametros.addElement(objParam244);
                        parametros.addElement(objParam239);
                        parametros.addElement(objParam216);
                        parametros.addElement(objEmpresaTipoJabil);
                        parametros.addElement(objClasificacionCodigos);
			parametros.addElement(objParametroFechaProximaAportacion);
			parametros.addElement(objParametroPeriodicidad);
			parametros.addElement(objParametroPorcentajeMaximo);
			parametros.addElement(objPorcentajeMaximoRespecto);
			parametros.addElement(objValorPorcentajeMaximo);
			parametros.addElement(objMecanicaAportacionMax);
			parametros.addElement(objMontoMaximo);
			parametros.addElement(objParametroPorcentajeMinimo);
			parametros.addElement(objPorcentajeMinimoRespecto);
			parametros.addElement(objValorPorcentajeMinimo);
			parametros.addElement(objMecanicaAportacionMin);
			parametros.addElement(objMontoMinimo);
			parametros.addElement(objParametroPrimerDia);
			parametros.addElement(objParametroSegundoDia);
			parametros.addElement(objTipoArchivoUtilizado);
                        
                        //TODO: Se elimina por solicitud de Fernando Hernández, a pesar de que se había agregado por su solicitud
//			if(tipoArchivoUtilizado.equals("Monex Multiplan")){
//				parametros.addElement(objParametroCamposReporte);
//			}
			parametros.addElement(objap1);
			parametros.addElement(objap2);
			parametros.addElement(objap3);
			parametros.addElement(objap4);
			parametros.addElement(objap5);
			parametros.addElement(objao1);
			parametros.addElement(objao2);
			parametros.addElement(objao3);
			parametros.addElement(objao4);
			parametros.addElement(objau1);
			parametros.addElement(objau2);
			parametros.addElement(objau3);
			parametros.addElement(objau4);
			parametros.addElement(objae1);
			parametros.addElement(objae2);
			parametros.addElement(objae3);
			parametros.addElement(objae4);
			parametros.addElement(objae5);
			parametros.addElement(objComDepExtr);
			new sis.ejb.AccesoEJB().inicializaEjbParametros().actualizarParametros(parametros);

		} catch (Exception e) {
			e.printStackTrace();
			return e.getMessage();
		}
		return null;
	}

    public boolean modificaEtiquetasMonexMultiplan(int idGrupo, String patrimonial, String ordinaria, String universitaria, String extraordinaria) throws SQLException, NamingException, RemoteException{
        boolean resultado = false;

            new sis.ejb.AccesoEJB().inicializaEjbParametros().estableceEtiquetasTipoDeMovimientosMonexMultiplan(idGrupo, patrimonial, ordinaria, universitaria, extraordinaria);

        return resultado;
    }

	public String modificaGrupoSeccionRetirosDelFondo(int idGrupo, String admiteRetiros, String cantidadRetiros, String retirosMayores, String cobrarComision, String comision,String tipoNumeroDiasRetiro,String numDiasEspecificos,
                                                        String param217, String param218, String param219, String param220, String param221, String param222, String param223,
                                                        String param224, String param225, String param226, String param227, String param228, String param229, String param230,
                                                        String param231, String param232, String param233, String param234, String param235, String param236, String param237, String param238,
                                                        String param261) {
		try {
			Vector parametros = new Vector();

			ObjParametro objParametroAdmiteRetiros = new ObjParametro();
			objParametroAdmiteRetiros.setIdGrupo(idGrupo);
			objParametroAdmiteRetiros.setTipo(30);
			objParametroAdmiteRetiros.setValor(admiteRetiros);

			ObjParametro objParametroCantidadRetiros = new ObjParametro();
			objParametroCantidadRetiros.setIdGrupo(idGrupo);
			objParametroCantidadRetiros.setTipo(31);
			objParametroCantidadRetiros.setValor(cantidadRetiros);

			ObjParametro objParametroRetirosMayores = new ObjParametro();
			objParametroRetirosMayores.setIdGrupo(idGrupo);
			objParametroRetirosMayores.setTipo(32);
			objParametroRetirosMayores.setValor(retirosMayores);

			ObjParametro objParametroCobrarComision = new ObjParametro();
			objParametroCobrarComision.setIdGrupo(idGrupo);
			objParametroCobrarComision.setTipo(87);
			objParametroCobrarComision.setValor(cobrarComision);

			ObjParametro objParametroComision = new ObjParametro();
			objParametroComision.setIdGrupo(idGrupo);
			objParametroComision.setTipo(88);
			objParametroComision.setValor(comision);

			ObjParametro objParametroNumeroRetiro = new ObjParametro();
			objParametroNumeroRetiro.setIdGrupo(idGrupo);
			objParametroNumeroRetiro.setTipo(89);
			objParametroNumeroRetiro.setValor(tipoNumeroDiasRetiro);

			ObjParametro objParametroNumeroDiasRetiroEspecificos = new ObjParametro();
			objParametroNumeroDiasRetiroEspecificos.setIdGrupo(idGrupo);
			objParametroNumeroDiasRetiroEspecificos.setTipo(90);
			objParametroNumeroDiasRetiroEspecificos.setValor(numDiasEspecificos);

			ObjParametro objParametro217 = new ObjParametro(); // El participante podrá solicitar retiros
			objParametro217.setIdGrupo(idGrupo);
			objParametro217.setTipo(217);
			objParametro217.setValor(param217);

			ObjParametro objParametro218 = new ObjParametro(); 
			objParametro218.setIdGrupo(idGrupo);
			objParametro218.setTipo(218);
			objParametro218.setValor(param218);

			ObjParametro objParametro219 = new ObjParametro(); 
			objParametro219.setIdGrupo(idGrupo);
			objParametro219.setTipo(219);
			objParametro219.setValor(param219);

			ObjParametro objParametro220 = new ObjParametro(); 
			objParametro220.setIdGrupo(idGrupo);
			objParametro220.setTipo(220);
			objParametro220.setValor(param220);

			ObjParametro objParametro221 = new ObjParametro(); 
			objParametro221.setIdGrupo(idGrupo);
			objParametro221.setTipo(221);
			objParametro221.setValor(param221);

			ObjParametro objParametro222 = new ObjParametro(); 
			objParametro222.setIdGrupo(idGrupo);
			objParametro222.setTipo(222);
			objParametro222.setValor(param222);

			ObjParametro objParametro223 = new ObjParametro(); 
			objParametro223.setIdGrupo(idGrupo);
			objParametro223.setTipo(223);
			objParametro223.setValor(param223);

			ObjParametro objParametro224 = new ObjParametro(); 
			objParametro224.setIdGrupo(idGrupo);
			objParametro224.setTipo(224);
			objParametro224.setValor(param224);

			ObjParametro objParametro225 = new ObjParametro(); 
			objParametro225.setIdGrupo(idGrupo);
			objParametro225.setTipo(225);
			objParametro225.setValor(param225);

			ObjParametro objParametro226 = new ObjParametro(); 
			objParametro226.setIdGrupo(idGrupo);
			objParametro226.setTipo(226);
			objParametro226.setValor(param226);

			ObjParametro objParametro227 = new ObjParametro(); 
			objParametro227.setIdGrupo(idGrupo);
			objParametro227.setTipo(227);
			objParametro227.setValor(param227);

			ObjParametro objParametro228 = new ObjParametro(); 
			objParametro228.setIdGrupo(idGrupo);
			objParametro228.setTipo(228);
			objParametro228.setValor(param228);

			ObjParametro objParametro229 = new ObjParametro(); 
			objParametro229.setIdGrupo(idGrupo);
			objParametro229.setTipo(229);
			objParametro229.setValor(param229);

			ObjParametro objParametro230 = new ObjParametro(); 
			objParametro230.setIdGrupo(idGrupo);
			objParametro230.setTipo(230);
			objParametro230.setValor(param230);

			ObjParametro objParametro231 = new ObjParametro(); 
			objParametro231.setIdGrupo(idGrupo);
			objParametro231.setTipo(231);
			objParametro231.setValor(param231);

			ObjParametro objParametro232 = new ObjParametro(); 
			objParametro232.setIdGrupo(idGrupo);
			objParametro232.setTipo(232);
			objParametro232.setValor(param232);

			ObjParametro objParametro233 = new ObjParametro(); 
			objParametro233.setIdGrupo(idGrupo);
			objParametro233.setTipo(233);
			objParametro233.setValor(param233);

			ObjParametro objParametro234 = new ObjParametro(); 
			objParametro234.setIdGrupo(idGrupo);
			objParametro234.setTipo(234);
			objParametro234.setValor(param234);

			ObjParametro objParametro235 = new ObjParametro(); 
			objParametro235.setIdGrupo(idGrupo);
			objParametro235.setTipo(235);
			objParametro235.setValor(param235);

			ObjParametro objParametro236 = new ObjParametro(); 
			objParametro236.setIdGrupo(idGrupo);
			objParametro236.setTipo(236);
			objParametro236.setValor(param236);

			ObjParametro objParametro237 = new ObjParametro(); 
			objParametro237.setIdGrupo(idGrupo);
			objParametro237.setTipo(237);
			objParametro237.setValor(param237);

			ObjParametro objParametro238 = new ObjParametro(); 
			objParametro238.setIdGrupo(idGrupo);
			objParametro238.setTipo(238);
			objParametro238.setValor(param238);

                        ObjParametro objParametro261 = new ObjParametro(); 
			objParametro261.setIdGrupo(idGrupo);
			objParametro261.setTipo(261);
			objParametro261.setValor(param261);


			parametros.addElement(objParametroAdmiteRetiros);
			parametros.addElement(objParametroCantidadRetiros);
			parametros.addElement(objParametroRetirosMayores);
			parametros.addElement(objParametroCobrarComision);
			parametros.addElement(objParametroComision);
			parametros.addElement(objParametroNumeroRetiro);
			parametros.addElement(objParametroNumeroDiasRetiroEspecificos);
			parametros.addElement(objParametro217);
			parametros.addElement(objParametro218);
			parametros.addElement(objParametro219);
			parametros.addElement(objParametro220);
			parametros.addElement(objParametro221);
			parametros.addElement(objParametro222);
			parametros.addElement(objParametro223);
			parametros.addElement(objParametro224);
			parametros.addElement(objParametro225);
			parametros.addElement(objParametro226);
			parametros.addElement(objParametro227);
			parametros.addElement(objParametro228);
			parametros.addElement(objParametro229);
			parametros.addElement(objParametro230);
			parametros.addElement(objParametro231);
			parametros.addElement(objParametro232);
			parametros.addElement(objParametro233);
			parametros.addElement(objParametro234);
			parametros.addElement(objParametro235);
			parametros.addElement(objParametro236);
			parametros.addElement(objParametro237);
			parametros.addElement(objParametro238);
			parametros.addElement(objParametro261);
			new sis.ejb.AccesoEJB().inicializaEjbParametros().actualizarParametros(parametros);

		} catch (Exception e) {
			e.printStackTrace();
			return e.getMessage();
		}
		return null;
	}

	public String modificaGrupoSeccionLiquidacionesDelFondo(int idGrupo, String descontarComision, String mecanicaLiquidacion, String comisionLiquidaciones, String reingresos, String cobrarInteresesAntesFinFondo, String cobrarInteresesDespuesFinFondo, String montoComision, String sobranteLiquidacion) {
		try {
			Vector parametros = new Vector();

			ObjParametro objParametroDescontarComision = new ObjParametro();
			objParametroDescontarComision.setIdGrupo(idGrupo);
			objParametroDescontarComision.setTipo(33);
			objParametroDescontarComision.setValor(descontarComision);

			ObjParametro objParametroMecanicaLiquidacion = new ObjParametro();
			objParametroMecanicaLiquidacion.setIdGrupo(idGrupo);
			objParametroMecanicaLiquidacion.setTipo(25);
			objParametroMecanicaLiquidacion.setValor(mecanicaLiquidacion);

			ObjParametro objParametroComisionLiquidaciones = new ObjParametro();
			objParametroComisionLiquidaciones.setIdGrupo(idGrupo);
			objParametroComisionLiquidaciones.setTipo(35);
			objParametroComisionLiquidaciones.setValor(comisionLiquidaciones);

			ObjParametro objParametroReingresos = new ObjParametro();
			objParametroReingresos.setIdGrupo(idGrupo);
			objParametroReingresos.setTipo(61);
			objParametroReingresos.setValor(reingresos);

			ObjParametro objParametroCobrarInteresesAFF = new ObjParametro();
			objParametroCobrarInteresesAFF.setIdGrupo(idGrupo);
			objParametroCobrarInteresesAFF.setTipo(66);
			objParametroCobrarInteresesAFF.setValor(cobrarInteresesAntesFinFondo);

			ObjParametro objParametroCobrarInteresesDFF = new ObjParametro();
			objParametroCobrarInteresesDFF.setIdGrupo(idGrupo);
			objParametroCobrarInteresesDFF.setTipo(67);
			objParametroCobrarInteresesDFF.setValor(cobrarInteresesDespuesFinFondo);


			ObjParametro objParametroMontoComision = new ObjParametro();
			objParametroMontoComision.setIdGrupo(idGrupo);
			objParametroMontoComision.setTipo(80);
			objParametroMontoComision.setValor(montoComision);

			ObjParametro objSobranteLiquidacion = new ObjParametro();
			objSobranteLiquidacion.setIdGrupo(idGrupo);
			objSobranteLiquidacion.setTipo(138);
			objSobranteLiquidacion.setValor(sobranteLiquidacion);

			parametros.addElement(objParametroDescontarComision);
			parametros.addElement(objParametroMecanicaLiquidacion);
			parametros.addElement(objParametroComisionLiquidaciones);
			parametros.addElement(objParametroReingresos);
			parametros.addElement(objParametroCobrarInteresesAFF);
			parametros.addElement(objParametroCobrarInteresesDFF);
			parametros.addElement(objParametroMontoComision);
            parametros.addElement(objSobranteLiquidacion);

			new sis.ejb.AccesoEJB().inicializaEjbParametros().actualizarParametros(parametros);

		} catch (Exception e) {
			e.printStackTrace();
			return e.getMessage();
		}
		return null;
	}

	public String agregarTipoParametroComercial(int idParametroComercial, String descripcion, String valorDefault) {
		try {
			//Si no existe este tipo de parametro lo agregas (tipoParametrosComerciales)
			//Si existe verificas que grupos lo tienen, si no lo tienen se agregas al (parametroscomerciales)
			new sis.ejb.AccesoEJB().inicializaEjbParametros().agregarTipoParametroComercial(idParametroComercial, descripcion, valorDefault);
		} catch (Exception e) {
			e.printStackTrace();
			return e.getMessage();
		}
		return null;
	}

	public boolean actualizaParametroComercial(int idGrupo, String valor, int tipo) {
		boolean resultado = true;
		try {
			ObjParametro objParametro = new ObjParametro();
			objParametro.setIdGrupo(idGrupo);
			objParametro.setValor(valor);
			objParametro.setTipo(tipo);

			new sis.ejb.AccesoEJB().inicializaEjbParametros().actualizarParametro(objParametro);
		} catch (Exception e) {
			resultado = false;
			e.printStackTrace();
		}
		return resultado;
	}

}
