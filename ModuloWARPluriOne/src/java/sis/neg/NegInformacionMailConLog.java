package sis.neg;

import java.rmi.RemoteException;
import java.sql.SQLException;
import java.text.*;
import java.util.*;
import javax.naming.NamingException;
import sis.obj.ObjCronograma;
import sis.obj.ObjGrupo;
import sis.obj.ObjParticipante;
import org.apache.log4j.Logger;
import sis.obj.ObjFechasMancera;

public class NegInformacionMailConLog {
    
	public NegInformacionMailConLog() {

	}

	public String completaInformacionMail(String empresa, String participante, double saldoDisponible, String cantidad, String select1, String select2, String correo, String telefono,int folio, String opcionesDePago,String identificador) {

		NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
		DecimalFormat df = (DecimalFormat) nf;
		df.applyPattern("$###,###,###,##0.00");



		String cad = "<HTML><HEAD><TITLE>Prestamos Monex</TITLE>" +
			"<META http-equiv=Content-Type content=\"text/html charset=iso-8859-1\">" +
			"<BODY bgColor=#FFFFFF>" +
			"<TABLE cellSpacing=0 cellPadding=0 width=\"100%\" border=0>" +
			"<body topmargin=0 leftmargin=0 >" +
			"<TBODY>" +
			"<TR>" +
			"	<TD align=middle>" +
			"    <TABLE cellSpacing=0 cellPadding=0 width=\"100%\" border=0>" +
			"    <TBODY>" +
			"      <TR>" +
			"			<TD>" +
			"				<TABLE cellSpacing=0 cellPadding=0 width=\"80%\" border=0>" +
			"					<TBODY>" +
			"					<TR>" +
			"					  <TD width=\"18%\"></TD>" +
			"					  <TD class=Forma width=\"69%\">" +
			"						<DIV class=PrestamosMonex align=center><font size=\"4\">SOLICITUD DE CONFIRMACION DE PRESTAMO SISTEMA FONDOS</font></DIV></TD>" +
			"					  <TD width=\"13%\">" +
			"						<DIV align=center></DIV></TD></TR>" +
			"                  <TR>" +
			"					  <TD class=fondo colSpan=3 height=27>&nbsp;</TD></TR></TBODY></TABLE></TD></TR>" +
			"        <TR>" +
			"      <TD vAlign=top width=\"100%\">" +
			"        <TABLE height=353 cellSpacing=1 cellPadding=0 width=\"80%\" border=0><TBODY>" +
			"          <TR>" +
			"            <TD width=\"300%\" height=351>" +
			"              <TABLE cellSpacing=0 borderColorDark=1369A2 cellPadding=0 " +
			"              width=\"100%\" borderColorLight=#1369A2 border=1>" +
			"                <TBODY>" +
			"                <TR>" +
			"                  <TD class=Titulos width=\"100%\">&nbsp;</TD></TR>" +
			"                <TR bgColor=C9E0ED>" +
			"                  <TD class=Titulos bgColor=0089CF>" +
			"                    <DIV align=center><font size=\"3\" color=\"#FFFFFF\">Informaci&oacute;n del pr&eacute;stamo solicitado:</font></DIV></TD></TR>" +
			"                  <TD class=Titulos height=30>&nbsp;" +
			"                    <P>&nbsp;</P>" +
			"                    <TABLE cellSpacing=0 cellPadding=0 width=\"100%\" border=0>" +
			"" +
			"                      <TBODY>" +

			"                      <TR>" +
			"                        <TD colspan=\"4\" align=\"right\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Folio de solicitud:</font><font face=\"Arial\" size=\"3\" color=\"#000000\"><u>" + folio + "</u></font></b>&nbsp;&nbsp;&nbsp;</TD>" +
            "                      </TR>" +

			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Empresa</font></b></TD>" +
			"                        <TD width=\"45%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + empresa + "</font></b></TD>" +
			"                        <TD width=\"5%\"></TD></TR>" +

			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Empleado</font></b></TD>" +
			"                        <TD width=\"45%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + participante + "</font></b></TD>" +
			"                        <TD width=\"5%\"></TD></TR>" +

			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Identificador</font></b></TD>" +
			"                        <TD width=\"45%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + identificador + "</font></b></TD>" +
			"                        <TD width=\"5%\"></TD></TR>" +                        
                        
			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Saldo Anterior&nbsp;</font></b></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + df.format(saldoDisponible) + "</font></b></TD>" +
			"                       <TD width=\"25%\"></TD></TR>" +

			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Prestamo Solicitado</font></b></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + df.format((Double.parseDouble(cantidad))) + "</font></b></TD>" +
			"                        <TD width=\"25%\"></TD></TR>";

                        if( sis.neg.HerramientasStrings.contains(opcionesDePago,"Descuento vía")){

                        cad +=
			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Numero de pagos</font></b></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + select1 + "</font></b></TD>" +
			"                        <TD width=\"25%\"></TD></TR>";
                        }

                        cad +=
			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Tipo de Nomina</font></b></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + sis.neg.NegConstantes.TIPO_DE_NOMINA[Integer.parseInt(select2)] + "</font></b></TD>" +
			"                        <TD width=\"25%\"></TD></TR>" +

			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Correo Electronico</font></b></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + correo + "</font></b></TD>" +
			"                        <TD width=\"25%\"></TD></TR>" +

			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Numero telefonico</font></b></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + telefono + "</font></b></TD>" +
			"                        <TD width=\"25%\"></TD></TR>" +

			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Opciones de pago</font></b></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + opcionesDePago + "</font></b></TD>" +
			"                        <TD width=\"25%\"></TD></TR>" +

			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"></TD></TR></TBODY></TABLE>" +
			"                    <P align=center>&nbsp;</P>" +
			"                    <P>&nbsp;</P></TD></TR></TBODY></TABLE></TD></TR></TBODY></TABLE></TD></TR></TBODY></TABLE></TD></TR></TBODY></TABLE></BODY></HTML>";
		return cad;
	}

	public String completaInformacionMailOrdinario(String empresa, String participante, String cantidad, String select1,int folio, String opcionesDePago,String identificador, String nomina) {

		NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
		DecimalFormat df = (DecimalFormat) nf;
		df.applyPattern("$###,###,###,##0.00");



		String cad = "<HTML><HEAD><TITLE>Prestamos Monex</TITLE>" +
			"<META http-equiv=Content-Type content=\"text/html charset=iso-8859-1\">" +
			"<BODY bgColor=#FFFFFF>" +
			"<TABLE cellSpacing=0 cellPadding=0 width=\"100%\" border=0>" +
			"<body topmargin=0 leftmargin=0 >" +
			"<TBODY>" +
			"<TR>" +
			"	<TD align=middle>" +
			"    <TABLE cellSpacing=0 cellPadding=0 width=\"100%\" border=0>" +
			"    <TBODY>" +
			"      <TR>" +
			"			<TD>" +
			"				<TABLE cellSpacing=0 cellPadding=0 width=\"80%\" border=0>" +
			"					<TBODY>" +
			"					<TR>" +
			"					  <TD width=\"18%\"></TD>" +
			"					  <TD class=Forma width=\"69%\">" +
			"						<DIV class=PrestamosMonex align=center><font size=\"4\">SOLICITUD DE CONFIRMACION DE PRESTAMO SISTEMA FONDOS</font></DIV></TD>" +
			"					  <TD width=\"13%\">" +
			"						<DIV align=center></DIV></TD></TR>" +
			"                  <TR>" +
			"					  <TD class=fondo colSpan=3 height=27>&nbsp;</TD></TR></TBODY></TABLE></TD></TR>" +
			"        <TR>" +
			"      <TD vAlign=top width=\"100%\">" +
			"        <TABLE height=353 cellSpacing=1 cellPadding=0 width=\"80%\" border=0><TBODY>" +
			"          <TR>" +
			"            <TD width=\"300%\" height=351>" +
			"              <TABLE cellSpacing=0 borderColorDark=1369A2 cellPadding=0 " +
			"              width=\"100%\" borderColorLight=#1369A2 border=1>" +
			"                <TBODY>" +
			"                <TR>" +
			"                  <TD class=Titulos width=\"100%\">&nbsp;</TD></TR>" +
			"                <TR bgColor=C9E0ED>" +
			"                  <TD class=Titulos bgColor=0089CF>" +
			"                    <DIV align=center><font size=\"3\" color=\"#FFFFFF\">Informaci&oacute;n del pr&eacute;stamo solicitado:</font></DIV></TD></TR>" +
			"                  <TD class=Titulos height=30>&nbsp;" +
			"                    <P>&nbsp;</P>" +
			"                    <TABLE cellSpacing=0 cellPadding=0 width=\"100%\" border=0>" +
			"" +
			"                      <TBODY>" +

			"                      <TR>" +
			"                        <TD colspan=\"4\" align=\"right\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Folio de solicitud:</font><font face=\"Arial\" size=\"3\" color=\"#000000\"><u>" + folio + "</u></font></b>&nbsp;&nbsp;&nbsp;</TD>" +
            "                      </TR>" +

			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Empresa</font></b></TD>" +
			"                        <TD width=\"45%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + empresa + "</font></b></TD>" +
			"                        <TD width=\"5%\"></TD></TR>" +

			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Empleado</font></b></TD>" +
			"                        <TD width=\"45%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + participante + "</font></b></TD>" +
			"                        <TD width=\"5%\"></TD></TR>" +

			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Identificador</font></b></TD>" +
			"                        <TD width=\"45%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + identificador + "</font></b></TD>" +
			"                        <TD width=\"5%\"></TD></TR>" +                        

			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Prestamo Solicitado</font></b></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + df.format((Double.parseDouble(cantidad))) + "</font></b></TD>" +
			"                        <TD width=\"25%\"></TD></TR>";

                        

                        cad +=
			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Numero de pagos</font></b></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + select1 + "</font></b></TD>" +
			"                        <TD width=\"25%\"></TD></TR>";
                        
                        cad +=
			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Tipo de Nomina</font></b></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + nomina + "</font></b></TD>" +
			"                        <TD width=\"25%\"></TD></TR>";

                        cad +=

			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"></TD></TR></TBODY></TABLE>" +
			"                    <P align=center>&nbsp;</P>" +
			"                    <P>&nbsp;</P></TD></TR></TBODY></TABLE></TD></TR></TBODY></TABLE></TD></TR></TBODY></TABLE></TD></TR></TBODY></TABLE></BODY></HTML>";
		return cad;
	}

        
	public String completaInformacionMailBoehringer(String empresa, String participante, 
                String fechaIngreso, String antMeses, String antAnios, String tuSalarioMensual,
                String salarioMinimoMensual, String subTotal, String subTotal30,
                String ultimaApo, String ultimoDescPrestamo, String totalDesc, String capacidadPago,
                String mesesPermitidosASolicitar, String maximoAPrestar, String numeroPagos, 
                String monto, String totalConIntereses, String descPorMes, String saldoDePrestamos) {

            NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
            DecimalFormat df = (DecimalFormat) nf;
            df.applyPattern("$###,###,###,##0.00");
            StringBuffer cad = new StringBuffer();
            
            try{
            
            String prestamoEspecial = "";
            if(Integer.parseInt(mesesPermitidosASolicitar)>3) {
                prestamoEspecial = "<TR><TD BGCOLOR='#FFFFFF' ALIGN='left' COLSPAN='3'><SPAN CLASS='lista'>&nbsp;</SPAN></TD>"+
                                    "<TD BGCOLOR='#FFFFFF' ALIGN='center' COLSPAN='1'><SPAN CLASS='listaMensaje'><B>PRÉSTAMO ESPECIAL</B></SPAN>"+
                                    "</TD><TD BGCOLOR='#FFFFFF' ALIGN='center' COLSPAN='1'><SPAN CLASS='lista'>&nbsp;</SPAN></TD></TR>";
            }

            cad.append("<HTML><HEAD><TITLE>Prestamos Monex</TITLE>");
            cad.append("<META http-equiv=Content-Type content=\"text/html charset=iso-8859-1\"/></HEAD>");
            cad.append("<br/><BODY style=\"font-family: 'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif; font-size: 11px; color: #1369A2; padding: 3px;\">");
            cad.append("<table width='60%' bgcolor='#0089CF' align='center'>");
            cad.append("<tr><td style=\"font-size: 13px; color: #FFFFFF;\">&nbsp;&nbsp;<b>SOLICITUD DE PRÉSTAMO - "+empresa+"</b></td></tr>");
            cad.append("<tr><td bgcolor='#FFFFFF'><br/><center>");
                cad.append("<TABLE CELLSPACING='2' CELLPADDING='1' BORDER='0' WIDTH='90%'>");
                cad.append("<TR><TD BGCOLOR='#C9E0ED' COLSPAN='5'><SPAN CLASS='lista'><B>Empleado: "+participante+"</B></SPAN></TD></TR>");
                cad.append("<TR><TD BGCOLOR='#FFFFFF' COLSPAN='5'><SPAN CLASS='lista'>&nbsp;</SPAN></TD></TR>");
                cad.append("<TR><TD BGCOLOR='#C9E0ED' align='left'><SPAN CLASS='lista'><B>FECHA DE INGRESO A LA EMPRESA:</B></SPAN></TD>");
                cad.append("<TD BGCOLOR='#C9E0ED' align='left'><SPAN CLASS='lista'><B>"+fechaIngreso+"</B></SPAN></TD>");
                cad.append("<TD BGCOLOR='#FFFFFF'><SPAN CLASS='lista'>&nbsp;</SPAN></TD>");
                cad.append("<TD BGCOLOR='#C9E0ED' align='right'><SPAN CLASS='lista'><B>ANTIGÜEDAD:</B></SPAN></TD>");
                cad.append("<TD BGCOLOR='#C9E0ED' align='center'><SPAN CLASS='lista'><B>"+antAnios+" Años</B></SPAN> <BR/><SPAN CLASS='lista'><B>"+antMeses+" Meses</B></SPAN></TD>");
                cad.append("</TR><TR><TD BGCOLOR='#FFFFFF' COLSPAN='5'><SPAN CLASS='lista'>&nbsp;</SPAN></TD></TR>");
                cad.append("<TR><TD BGCOLOR='#C9E0ED' ALIGN='center' COLSPAN='5'><SPAN CLASS='lista'><B>DATOS DEL EMPLEADO</B></SPAN></TD></TR>");
                cad.append("<TR><TD BGCOLOR='#FFFFFF' ALIGN='left' COLSPAN='3'><SPAN CLASS='lista'><B>Salario mensual: </B></SPAN></TD>");
                cad.append("<TD BGCOLOR='#FFFFFF' ALIGN='left' COLSPAN='2'>"+tuSalarioMensual+"</TD>");
                cad.append("</TR><TR><TD BGCOLOR='#FFFFFF' ALIGN='left' COLSPAN='3'><SPAN CLASS='lista'>Menos salario mínimo mensual: </SPAN></TD>");
                cad.append("<TD BGCOLOR='#FFFFFF' ALIGN='left' COLSPAN='2'><SPAN CLASS='lista'>"+salarioMinimoMensual+"</SPAN></TD>");
                cad.append("</TR><TR><TD BGCOLOR='#FFFFFF' ALIGN='left' COLSPAN='3'><SPAN CLASS='lista'>Subtotal: </SPAN></TD>");
                cad.append("<TD BGCOLOR='#FFFFFF' ALIGN='left' COLSPAN='2'><SPAN CLASS='lista'>"+subTotal+"</SPAN></TD></TR>");
                cad.append("<TR><TD BGCOLOR='#FFFFFF' ALIGN='left' COLSPAN='3'><SPAN CLASS='lista'>30% del Subtotal: </SPAN></TD>");
                cad.append("<TD BGCOLOR='#FFFFFF' ALIGN='left' COLSPAN='2'><SPAN CLASS='lista'>"+subTotal30+"</SPAN></TD>");
                cad.append("</TR><TR><TD BGCOLOR='#FFFFFF' COLSPAN='5'><SPAN CLASS='lista'>&nbsp;</SPAN></TD></TR>");
                cad.append("<TR><TD BGCOLOR='#FFFFFF' ALIGN='left' COLSPAN='3'><SPAN CLASS='lista'>Aportación a la Caja de Ahorro: </SPAN></TD>");
                cad.append("<TD BGCOLOR='#FFFFFF' ALIGN='left' COLSPAN='2'><SPAN CLASS='lista'>"+ultimaApo+"</SPAN></TD>");
                cad.append("</TR><TR><TD BGCOLOR='#FFFFFF' ALIGN='left' COLSPAN='3'><SPAN CLASS='lista'>Descuento Préstamo(s): </SPAN></TD>");
                cad.append("<TD BGCOLOR='#FFFFFF' ALIGN='left' COLSPAN='2'><SPAN CLASS='lista'>"+ultimoDescPrestamo+"</SPAN></TD>");
                cad.append("</TR><TR><TD BGCOLOR='#FFFFFF' ALIGN='left' COLSPAN='3'><SPAN CLASS='lista'><B>Total de Descuentos: </B></SPAN></TD>");
                cad.append("<TD BGCOLOR='#FFFFFF' ALIGN='left' COLSPAN='2'><SPAN CLASS='lista'><B>"+totalDesc+"</B></SPAN></TD>");
                cad.append("</TR><TR><TD BGCOLOR='#FFFFFF' ALIGN='left' COLSPAN='3'><SPAN CLASS='lista'><B>Capacidad de Pago: </B></SPAN></TD>");
                cad.append("<TD BGCOLOR='#FFFFFF' ALIGN='left' COLSPAN='2'><SPAN CLASS='lista'><B>"+capacidadPago+"</B></SPAN></TD></TR>");
                cad.append("<TR><TD BGCOLOR='#FFFFFF' COLSPAN='5'><SPAN CLASS='lista'>&nbsp;</SPAN></TD></TR>");
                cad.append("<TR><TD BGCOLOR='#C9E0ED' ALIGN='center' COLSPAN='5'><SPAN CLASS='lista'><B>SOLICITAR PRÉSTAMO</B></SPAN></TD></TR>");
                cad.append(prestamoEspecial);
                cad.append("<TR><TD BGCOLOR='#FFFFFF' ALIGN='left' COLSPAN='3'><SPAN CLASS='lista'>&nbsp;</SPAN></TD>");
                cad.append("<TD BGCOLOR='#FFFFFF' ALIGN='center' COLSPAN='1'><SPAN CLASS='lista'><B>Meses</B></SPAN></TD>");
                cad.append("<TD BGCOLOR='#FFFFFF' ALIGN='center' COLSPAN='1'><SPAN CLASS='lista'><B>Cantidad</B></SPAN></TD></TR>");
                cad.append("<TR><TD BGCOLOR='#FFFFFF' ALIGN='left' COLSPAN='3'><SPAN CLASS='lista'><B>Máximo a Prestar:</B></SPAN></TD>");
                cad.append("<TD BGCOLOR='#FFFFFF' ALIGN='center' COLSPAN='1'><SPAN CLASS='lista'><B>"+mesesPermitidosASolicitar+"</B></SPAN></TD>");
                cad.append("<TD BGCOLOR='#FFFFFF' ALIGN='center' COLSPAN='1'><SPAN CLASS='lista'><B>"+df.format(Double.parseDouble(maximoAPrestar))+"</B></SPAN></TD></TR>");
                cad.append("<TR><TD BGCOLOR='#FFFFFF' ALIGN='right' COLSPAN='4'><SPAN CLASS='lista'><B>Saldo Préstamo Actual:</B></SPAN></TD>");
                cad.append("<TD BGCOLOR='#FFFFFF' ALIGN='right' COLSPAN='1'><SPAN CLASS='lista'><B>"+df.format(Double.parseDouble(saldoDePrestamos))+"</B></SPAN></TD></TR>");
                cad.append("<TR><TD BGCOLOR='#FFFFFF' ALIGN='right' COLSPAN='4'><SPAN CLASS='lista'><B>Total:</B></SPAN></TD><TD BGCOLOR='#FFFFFF' ALIGN='right' COLSPAN='1'>");
                cad.append("<SPAN CLASS='lista'><B>"+df.format(Double.parseDouble(maximoAPrestar)-Double.parseDouble(saldoDePrestamos))+"</B></SPAN></TD></TR>");
                cad.append("<TR><TD BGCOLOR='#FFFFFF' COLSPAN='5'><SPAN CLASS='lista'>&nbsp;</SPAN></TD></TR>");
                cad.append("<TR><TD BGCOLOR='#FFFFFF' ALIGN='center' COLSPAN='5'><SPAN CLASS='lista'><B>De acuerdo a su <U>Capacidad de Pago</U> usted puede solicitar:</B></SPAN></TD>");
                cad.append("</TR><TR><TD BGCOLOR='#FFFFFF' COLSPAN='5'><SPAN CLASS='lista'>&nbsp;</SPAN></TD></TR>");
                cad.append("<TR><TD BGCOLOR='#FFFFFF' ALIGN='left' COLSPAN='2'><SPAN CLASS='lista'>&nbsp;</SPAN></TD>");
                cad.append("<TD BGCOLOR='#FFFFFF' ALIGN='center' COLSPAN='1'><SPAN CLASS='lista'><B>Préstamo</B></SPAN></TD>");
                cad.append("<TD BGCOLOR='#FFFFFF' ALIGN='center' COLSPAN='1'><SPAN CLASS='lista'><B>C/Intereses</B></SPAN></TD>");
                cad.append("<TD BGCOLOR='#FFFFFF' ALIGN='center' COLSPAN='1'><SPAN CLASS='lista'><B>Desc. por Mes</B></SPAN></TD>");
                cad.append("</TR><TR><TD BGCOLOR='#FFFFFF' ALIGN='left' COLSPAN='2'><SPAN CLASS='lista'><B>"+numeroPagos+" Meses</B></SPAN></TD>");
                cad.append("<TD BGCOLOR='#FFFFFF' ALIGN='center' COLSPAN='1'><SPAN CLASS='lista'><B>"+monto+"</B></SPAN></TD>");
                cad.append("<TD BGCOLOR='#FFFFFF' ALIGN='center' COLSPAN='1'><SPAN CLASS='lista'><B>"+totalConIntereses+"</B></SPAN>");
                cad.append("</TD><TD BGCOLOR='#FFFFFF' ALIGN='center' COLSPAN='1'><SPAN CLASS='lista'><B>"+descPorMes+"</B></SPAN></TD></TR>");
            cad.append("</TABLE></center><br/></td></tr></table></body></html>");
            
            }catch(Exception e){
                Logger.getLogger(NegClasificacion.class).error("Participante : " +participante + " - Empresa : " + empresa + " - Monto : " + monto + " :: " +  e.getCause().getMessage());
                Logger.getLogger(NegClasificacion.class).error("Participante : " +participante + " - Empresa : " + empresa + " - Monto : " + monto + " :: " +  e.getMessage());
            }
            
            return cad.toString();
	}

     
	public String completaInformacionMailEY(String empresa, String claveParticipante, 
                String nombreParticipante, String porNomina, String porLiquidacion, String numeroDePagos,
                double total, int folio) {

            NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
            DecimalFormat df = (DecimalFormat) nf;
            df.applyPattern("$###,###,###,##0.00");
            
            StringBuffer cad = new StringBuffer();

            cad.append("<HTML><HEAD><TITLE>Prestamos Monex</TITLE>");
            cad.append("<META http-equiv=Content-Type content=\"text/html charset=iso-8859-1\"/></HEAD>");
            cad.append("<br/><BODY style=\"font-family: 'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif; font-size: 11px; color: #1369A2; padding: 3px;\">");
            cad.append("<table width='60%' bgcolor='#0089CF' align='center'>");
            cad.append("<tr><td style=\"font-size: 13px; color: #FFFFFF;\">&nbsp;&nbsp;<b>SOLICITUD DE PRÉSTAMO - "+empresa+"</b></td></tr>");
            cad.append("<tr><td bgcolor='#FFFFFF'><br/><center>");
            cad.append("<TABLE CELLSPACING='2' CELLPADDING='1' BORDER='0' WIDTH='90%'>");
            cad.append("<TR><TD><SPAN CLASS='texto'><B>Folio: </B></SPAN></TD>");
            cad.append("<TD><SPAN CLASS='texto' align=\"right\">"+folio+"</SPAN></TD></TR>");
            cad.append("<TR><TD><SPAN CLASS='texto'><B>Empleado: </B></SPAN></TD>");
            cad.append("<TD><SPAN CLASS='texto' align=\"right\">"+nombreParticipante+"</SPAN></TD></TR>");
            cad.append("<TR><TD><SPAN CLASS='texto'><B>Identificador: </B></SPAN></TD>");
            cad.append("<TD><SPAN CLASS='texto' align=\"right\">"+claveParticipante+"</SPAN></TD></TR>");
            cad.append("<TR><TD><SPAN CLASS='texto'><B>Monto solicitado: </B></SPAN></TD>");
            cad.append("<TD><SPAN CLASS='texto' align=\"right\">"+df.format(total)+"</SPAN></TD></TR>");
            cad.append("<TR><TD><SPAN CLASS='texto'><B>Por nómina: </B></SPAN></TD>");
            cad.append("<TD><SPAN CLASS='texto' align=\"right\">"+df.format(Double.parseDouble(porNomina))+"</SPAN></TD></TR>");
            cad.append("<TR><TD><SPAN CLASS='texto'><B>Por liquidación: </B></SPAN></TD>");
            cad.append("<TD><SPAN CLASS='texto' align=\"right\">"+df.format(Double.parseDouble(porLiquidacion))+"</SPAN></TD></TR>");
            cad.append("<TR><TD><SPAN CLASS='texto'><B>Número de pagos por nómina: </B></SPAN></TD>");
            cad.append("<TD><SPAN CLASS='texto' align=\"right\">"+numeroDePagos+"</SPAN></TD></TR>");

            cad.append("</TABLE></center><br/></td></tr></table></body></html>");
            return cad.toString();
	}
        
    public String generaPagare(String idPrestamo,String nombre,String claveParticipante,String monto,String sueldo,String meses,String folio,String montoConInteres) {

            NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
            DecimalFormat df = (DecimalFormat) nf;
            
            StringBuffer cad = new StringBuffer();

            cad.append("<!DOCTYPE html PUBLIC \"-//W3C//DTD XHTML 1.0 Transitional//EN\" \"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd\">\n");
            cad.append("<html xmlns=\"http://www.w3.org/1999/xhtml\">\n");
            cad.append("<head>\n" );
            cad.append("<meta http-equiv=\"Content-Type\" content=\"text/html; charset=iso-8859-1\" />\n" );
            cad.append("\n" );
            cad.append("<title>Pagar&eacute;</title>\n" );
            cad.append("<style type=\"text/css\">\n" );
            cad.append("<!--\n"  );
            cad.append(".Estilo1 {\n" );
            cad.append("	color: #000000;\n" );
            cad.append("	font-weight: bold;\n" );
            cad.append("}\n" );
            cad.append("\n" );
            cad.append("#borde1 { \n" );
            cad.append("padding: 0; \n" );
            cad.append("margin: 0; \n" );
            cad.append("background-color:#FFFFFF; \n" );
            cad.append("border: solid 2px #000000; \n" );
            cad.append("} \n" );
            cad.append("-->\n" );
            cad.append("</style>\n" );
            cad.append("</head>\n" );
            cad.append("\n" );
            cad.append("<body>\n" );
            cad.append("<table width=\"800\">\n" );
            cad.append("\n" );
            cad.append("  <tr bordercolor=\"#000000\" bgcolor=\"#F0F0F0\">\n" );
            cad.append("    <td colspan=\"5\" bgcolor=\"#FFFFFF\"><div align=\"center\"><strong>SOLICITUD DE PRESTAMO CAJA DE AHORRO</strong></div></td>\n" );
            cad.append("  </tr>\n" );
            cad.append("\n" );
            cad.append("  <tr bordercolor=\"#000000\" bgcolor=\"#F0F0F0\">\n" );
            cad.append("    <td colspan=\"5\" bgcolor=\"#FFFFFF\">&nbsp;</td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr bordercolor=\"#000000\" bgcolor=\"#F0F0F0\">\n" );
            cad.append("      <td bgcolor=\"#FFFFFF\" width=\"106\"><div align=\"left\">Fecha: </div></td>\n" );
            cad.append("	<td bgcolor=\"#FFFFFF\" width=\"374\" style=\"border-bottom:1px solid #000000\"><div align=\"left\">");
            cad.append(sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date()));
            cad.append("</div></td>\n" );
            cad.append("	<td bgcolor=\"#FFFFFF\" colspan=\"2\"><div align=\"left\">Solicitud no. </div></td>\n" );
            cad.append("	<td bgcolor=\"#FFFFFF\" width=\"158\" style=\"border-bottom:1px solid #000000\"><div align=\"left\">");
            cad.append(idPrestamo);
            cad.append("</div></td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  \n" );
            cad.append("  <tr bordercolor=\"#000000\" bgcolor=\"#F0F0F0\">\n" );
            cad.append("    <td colspan=\"5\" bgcolor=\"#FFFFFF\" id=\"borde1\"><div align=\"center\" class=\"Estilo1\">PARA USO EXCLUSIVO DEL SOLICITANTE </div></td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  \n" );
            cad.append("  <tr>\n" );
            cad.append("  <td colspan=\"5\">\n" );
            cad.append("  <table width=\"100%\" id=\"borde1\">\n" );
            cad.append("  \n" );
            cad.append("  <tr>\n" );
            cad.append("    <td width=\"152\"><strong>Nombre:</strong></td>\n" );
            cad.append("    <td colspan=\"4\" style=\"border-bottom:1px solid #000000\">");
            cad.append(nombre);
            cad.append("</td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr>\n" );
            cad.append("    <td><strong>No de empleado: </strong></td>\n" );
            cad.append("    <td width=\"190\" style=\"border-bottom:1px solid #000000\">");
            cad.append(claveParticipante);
            cad.append("</td>\n" );
            cad.append("    <td width=\"205\"><strong>Sindicalizado:</strong></td>\n" );
            cad.append("    <td width=\"124\"><div align=\"center\"><strong>(SI)</strong></div></td>\n" );
            cad.append("    <td width=\"114\"><div align=\"center\"><strong>(NO)</strong></div></td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr>\n" );
            cad.append("    <td><strong>Sueldo:</strong></td>\n" );
            cad.append("    <td style=\"border-bottom:1px solid #000000\">");
            cad.append(sueldo);
            cad.append("</td>\n" );
            cad.append("    <td><strong>Socio:</strong></td>\n" );
            cad.append("    <td><div align=\"center\"><strong>(SI)</strong></div></td>\n" );
            cad.append("    <td><div align=\"center\"><strong>(NO)</strong></div></td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr>\n" );
            cad.append("    <td><strong>Pr&eacute;stamo solicitado :</strong></td>\n" );
            cad.append("    <td style=\"border-bottom:1px solid #000000\">");
            cad.append(monto);
            cad.append("</td>\n" );
            cad.append("    <td><strong>Plazo del pr&eacute;stamo: </strong></td>\n" );
            cad.append("    <td style=\"border-bottom:1px solid #000000\">");
            cad.append(meses);
            cad.append("</td>\n" );
            cad.append("    <td><strong>Meses</strong></td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr>\n" );
            cad.append("    <td colspan=\"2\">&nbsp;</td>\n" );
            cad.append("    <td><strong>Fecha del 1o descuento : </strong></td>\n" );
            cad.append("    <td colspan=\"2\" style=\"border-bottom:1px solid #000000\">&nbsp;</td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr>\n" );
            cad.append("    <td colspan=\"3\">&nbsp;</td>\n" );
            cad.append("    <td colspan=\"2\"><div align=\"left\"><strong>&nbsp;&nbsp;&nbsp;DIA&nbsp;&nbsp;&nbsp;MES&nbsp;&nbsp;&nbsp;A&Ntilde;O </strong></div></td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  </table>  </td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  \n" );
            cad.append("  <tr>\n" );
            cad.append("  <td colspan=\"5\">\n" );
            cad.append("  <table width=\"100%\" id=\"borde1\">\n" );
            cad.append("  \n" );
            cad.append("  \n" );
            cad.append("  <tr>\n" );
            cad.append("    <td colspan=\"5\"><div align=\"center\"><b>OBSERVACIONES</b></div></td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr>\n" );
            cad.append("    <td colspan=\"5\" style=\"border-bottom:1px solid #000000\">&nbsp;</td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr>\n" );
            cad.append("    <td colspan=\"5\" style=\"border-bottom:1px solid #000000\">&nbsp;</td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr>\n" );
            cad.append("    <td colspan=\"5\" style=\"border-bottom:1px solid #000000\">&nbsp;</td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr>\n" );
            cad.append("    <td colspan=\"5\">Otorgo mi conformidad para que este pr&eacute;stamo me sea descontado de mis percepciones que devengo en esta compa&ntilde;&iacute;a: </td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr>\n" );
            cad.append("    <td colspan=\"5\">&nbsp;</td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr>\n" );
            cad.append("    <td colspan=\"2\"><div align=\"left\" style=\"border-bottom:1px solid #000000\"></div></td>\n" );
            cad.append("    <td colspan=\"3\">&nbsp;</td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr>\n" );
            cad.append("    <td colspan=\"5\"><b>FIRMA DEL EMPLEADO</b></td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  </table>  </td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  \n" );
            cad.append("  <tr>\n" );
            cad.append("    <td colspan=\"5\">&nbsp;</td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr>\n" );
            cad.append("    <td colspan=\"5\"><b><h3>PAGARE</h3></b></td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr>\n" );
            cad.append("    <td width=\"106\">PAGARE No : </td>\n" );
            cad.append("    <td width=\"374\" bordercolor=\"#000000\" bgcolor=\"#FFFFFF\" id=\"borde1\" align=\"center\">");
            cad.append(folio);
            cad.append("</td>\n" );
            cad.append("    <td width=\"140\"><div align=\"center\">BUENO POR </div></td>\n" );
            cad.append("    <td colspan=\"2\" id=\"borde1\">");
            cad.append(montoConInteres);
            cad.append("</td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr>\n" );
            cad.append("    <td colspan=\"5\">&nbsp;</td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr>\n" );
            cad.append("    <td colspan=\"5\"><div align=\"left\">\n" );
            cad.append("      <p align=\"justify\">Por el presente pagar&eacute; recon_____ deber&nbsp; y _____ oblig______ a pagar en esta ciudad o  en cualquier otra en que se _____ requiera de pago a __________ o a su orden el  d&iacute;a ______________ la cantidad de: __________</p>\n" );
            cad.append("      <p align=\"justify\">Valor recibido en ________________ a _____ entera  satisfacci&oacute;n. La cantidad que ampara este pagar&eacute; es parte de cantidad mayor,  por la cual se otorgan otros pagar&eacute;s con vencimientos posteriores y queda  expresamente convenido que si no es pagado este documento precisamente a su  vencimiento, se dar&aacute;n por vencidos anticipadamente los dem&aacute;s pagar&eacute;s a que se  refiere esta cl&aacute;usula.</p>\n" );
            cad.append("      <p align=\"justify\">Este pagar&eacute; es mercantil y est&aacute; regido por la Ley  General de T&iacute;tulos y Operaciones de Cr&eacute;dito en su Articulo 173 parte final y  art&iacute;culos correlativos&nbsp; por no ser pagar&eacute;  domiciliado.<br />\n" );
            cad.append("        De no verificarse el pago de la cantidad que este  pagar&eacute; expresa el d&iacute;a de su vencimiento abonar&eacute;, __________ el r&eacute;dito de  __________ por ciento mensual por todo el tiempo que est&eacute; insoluto, sin  perjuicio al cobro m&aacute;s los gastos que por ello se originen.&nbsp; </p>\n" );
            cad.append("    </div></td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr>\n" );
            cad.append("    <td colspan=\"5\">&nbsp;</td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr>\n" );
            cad.append("    <td>Otorgante: </td>\n" );
            cad.append("    <td style=\"border-bottom:1px solid #000000\">");
            cad.append("&nbsp;");
            cad.append("</td>\n" );
            cad.append("	<td width=\"50\"></td>\n" );
            cad.append("        <td width=\"200\" style=\"border-bottom:1px solid #000000\" colspan=\"2\"><div align=\"center\" >");
            cad.append(sis.neg.HerramientasFecha.convierteFechaEspanolReducida(new java.util.Date()));
            cad.append(" del "); 
            cad.append(sis.neg.HerramientasFecha.obtenAnio(new java.util.Date().getTime()));
            cad.append("</div></td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr>\n" );
            cad.append("    <td colspan=\"5\">&nbsp;</td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr>\n" );
            cad.append("    <td>Domicilio: </td>\n" );
            cad.append("    <td style=\"border-bottom:1px solid #000000\">&nbsp;</td>\n" );
            cad.append("	<td width=\"50\"></td>\n" );
            cad.append("    <td><div align=\"right\">Firma:</div></td>\n" );
            cad.append("    <td style=\"border-bottom:1px solid #000000\" width=\"250\"><div align=\"center\">&nbsp;</div></td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr>\n" );
            cad.append("    <td colspan=\"5\">&nbsp;</td>\n" );
            cad.append("  </tr>\n" );
            cad.append("  <tr>\n" );
            cad.append("    <td colspan=\"5\">&nbsp;</td>\n" );
            cad.append("  </tr>\n" );
            cad.append("</table>\n" );
            cad.append("<p>&nbsp;</p>\n" );
            cad.append("</body>\n" );
            cad.append("</html>\n" );

            return cad.toString();
	}
        
    public String generaPagareEY(String porNomina, String porLiquidacion, int idParticipante, int numeroDePagos) throws SQLException, NamingException, RemoteException {

                    StringBuffer cad = new StringBuffer();
        try{
        
            NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
            DecimalFormat df = (DecimalFormat) nf;
            
            double porNominaD = Double.parseDouble(porNomina);
            double porLiquidacionD = Double.parseDouble(porLiquidacion);
            double totalPrestamo = porNominaD + porLiquidacionD;
    
            df.applyPattern("$###,###,###,##0.00");
    
            String parteEntera =  String.valueOf((int)totalPrestamo);
            String parteDecimal = df.format(totalPrestamo);
            int punto = parteDecimal.indexOf(".") + 1;
            String centavos = parteDecimal.substring(punto, punto + 2);
            String montoLetra = sis.neg.HerramientasFormato.Convierte(parteEntera, HerramientasFormato.Pronombre);   
            
            ObjParticipante objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(idParticipante);
            cad.append("<!DOCTYPE html>\n");
            cad.append("<html>\n" );
            cad.append("    <head>\n" );
            cad.append("<meta http-equiv=\"Content-Type\" content=\"text/html; charset=iso-8859-1\" />\n" );
            cad.append("        <title>Pagaré</title>\n" );
            cad.append("    </head>\n" );
            cad.append("    <body>\n" );
            cad.append("		<table width=\"595px%\" align=\"center\" >\n" );
            cad.append("		\n" );
            cad.append("	<tr><td>&nbsp;</td></tr>\n" );
            cad.append("	<tr><td>&nbsp;</td></tr>\n" );
            cad.append("        <tr><td align=\"center\"><b>SOLICITUD DE PRESTAMOS AL FONDO DE AHORRO</b></td></tr>\n" );
            cad.append("		<tr><td align=\"center\"><b>Mancera S.C.</b></td></tr>\n" );
            cad.append("		<tr><td align=\"center\">&nbsp;</td></tr>\n" );
            cad.append("                <tr><td align=\"left\">Fecha de Solicitud: " );
            cad.append(sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date()));
            cad.append("</td></tr>\n" );
            cad.append("		<tr><td align=\"center\">&nbsp;</td></tr>\n" );
            cad.append("		<tr><td align=\"left\">Administración del Fondo de Ahorro de los Empleados de:</td></tr>\n" );
            cad.append("        <tr><td align=\"center\">&nbsp;</td></tr>\n" );
            cad.append("		<tr><td align=\"center\">&nbsp;</td></tr>\n" );
            cad.append("		<tr><td align=\"center\">MANCERA S.C.</td></tr>\n" );
            cad.append("		<tr><td><hr></td></tr>\n" );
            cad.append("		<tr><td align=\"justify\">\n" );
            cad.append("        <p>Estando de acuerdo con lo establecido en los estatutos y reglamento para el manejo del<br />\n" );
            cad.append("        Fondo de Ahorro y en mi calidad de empleado de Mancera S.C., solicito un préstamo<br />\n" );
            cad.append("        por la cantidad de: ");
            cad.append(sis.neg.HerramientasFormato.formatoNumero(totalPrestamo));
            cad.append("(");
            cad.append(montoLetra);
            cad.append(" pesos ");
            cad.append(centavos);
            cad.append("/100 MN) cuya<br />\n" );
            cad.append("        autorización y condiciones estarán sujetas a lo señalado en dichos estatutos y<br />\n" );
            cad.append("        reglamento.</p>\n" );
            cad.append("		</td></tr>\n" );
            cad.append("		<tr><td align=\"justify\">\n" );
            cad.append("        <p>De ser autorizado el préstamo, me comprometo y obligo a liquidarlo íntegramente,<br />\n" );
            cad.append("        para lo cual doy mi plena autorización para que a través de la nómina respectiva, los<br />\n" );
            cad.append("        importes señalados en la tabla de amortización anexa, sean deducidos de mi sueldo.<br />\n" );
            cad.append("        El préstamo deberá quedar cubierto a más tardar el día 30 de Noviembre del año<br />\n" );
            cad.append("        correspondiente, fecha de liquidación del Fondo.</p>\n" );
            cad.append("        </td></tr>\n" );
            cad.append("		<tr><td align=\"justify\">\n" );
            cad.append("        <p>Si llegare a terminar la relación de trabajo con Mancera, S.C. por cualquier causa o<br />\n" );
            cad.append("        circunstancia, autorizo a la misma a realizar el descuento correspondiente en una sola<br />\n" );
            cad.append("        exhibición, del pago que por concepto de finiquito me corresponda.</p>\n" );
            cad.append("        </td></tr>\n" );
            cad.append("		<tr><td><hr></td></tr>\n" );
            cad.append("                <tr><td align=\"left\">Forma de Pago: ");
            cad.append(sis.neg.HerramientasFormato.formatoNumero(porNominaD));
            cad.append(" en ");
            cad.append(numeroDePagos);
            cad.append(" quincenas.</td></tr>\n" );
            cad.append("		<tr><td align=\"left\">Contra Liquidación: ");
            cad.append(sis.neg.HerramientasFormato.formatoNumero(porLiquidacionD));
            cad.append("</td></tr>\n" );
            cad.append("		<tr><td width=\"100%\"><hr></td></tr>\n" );
            cad.append("		<tr><td align=\"left\"><b>DATOS PERSONALES</b></td></tr>\n" );
            cad.append("		<tr>\n" );
            cad.append("			<td>\n" );
            cad.append("				<table width = \"100%\">\n" );
            cad.append("					<tr>\n" );
            cad.append("						<td align=\"left\">Número de empleado</td><td width=\"430px\" style=\"border-bottom:1px solid #000000\">");
            cad.append(objParticipante.getClave());
            cad.append("</td>\n" );
            cad.append("					</tr>\n" );
            cad.append("				</table>\n" );
            cad.append("			</td>\n" );
            cad.append("		</tr>\n" );
            cad.append("		<tr>\n" );
            cad.append("			<td>\n" );
            cad.append("				<table width = \"100%\">\n" );
            cad.append("					<tr>\n" );
            cad.append("						<td align=\"left\">Nombre</td><td width=\"530px\" style=\"border-bottom:1px solid #000000\">");
            cad.append(objParticipante.getNombre());
            cad.append("</td>\n" );
            cad.append("					</tr>\n" );
            cad.append("				</table>\n" );
            cad.append("			</td>\n" );
            cad.append("		</tr>\n" );
            cad.append("		<tr>\n" );
            cad.append("			<td>\n" );
            cad.append("				<table width = \"100%\">\n" );
            cad.append("					<tr>\n" );
            cad.append("						<td align=\"left\">Dirección</td>\n" );
            cad.append("						<td width=\"400px\" style=\"border-bottom:1px solid #000000\"></td>\n" );
            cad.append("						<td align=\"left\">Tel.</td>\n" );
            cad.append("						<td width=\"120px\" style=\"border-bottom:1px solid #000000\"></td>\n" );
            cad.append("					</tr>\n" );
            cad.append("				</table>\n" );
            cad.append("			</td>\n" );
            cad.append("		</tr>\n" );
            cad.append("		<tr>\n" );
            cad.append("			<td>\n" );
            cad.append("				<table width = \"100%\">\n" );
            cad.append("					<tr>\n" );
            cad.append("						<td align=\"left\">Población</td><td width=\"530px\" style=\"border-bottom:1px solid #000000\"></td>\n" );
            cad.append("					</tr>\n" );
            cad.append("				</table>\n" );
            cad.append("			</td>\n" );
            cad.append("		</tr>\n" );
            cad.append("		<tr><td>&nbsp;</td></tr>\n" );
            cad.append("		<tr><td>&nbsp;</td></tr>\n" );
            cad.append("		<tr>\n" );
            cad.append("			<td>\n" );
            cad.append("				<table width = \"100%\">\n" );
            cad.append("					<tr>\n" );
            cad.append("						<td align=\"left\" width=\"40px\"><b>Firma</b></td>\n" );
            cad.append("						<td align=\"left\" width=\"200px\" style=\"border-bottom:1px solid #000000\"></td>\n" );
            cad.append("						<td align=\"left\" width=\"200px\"></td>\n" );
            cad.append("					</tr>\n" );
            cad.append("				</table>\n" );
            cad.append("			</td>\n" );
            cad.append("		</tr>\n" );
            cad.append("		<tr><td>&nbsp;</td></tr>\n" );
            cad.append("		<tr><td>&nbsp;</td></tr>\n" );
            cad.append("		</table>\n" );
            cad.append("    </body>\n" );
            cad.append("</html>\n" );
            

            
        }catch(Exception e){
            Logger.getLogger(NegClasificacion.class).error("idParticipante: " + idParticipante + " - porNomina: " + porNomina + " - porLiquidacion: " + porLiquidacion + " - numeroDePagos: " + numeroDePagos + " :: " + e.getCause().getMessage());
            Logger.getLogger(NegClasificacion.class).error("idParticipante: " + idParticipante + " - porNomina: " + porNomina + " - porLiquidacion: " + porLiquidacion + " - numeroDePagos: " + numeroDePagos + " :: " + e.getMessage());
        }    
                        return cad.toString();
    }
           
    
    public String generaCronogramaEY(String porNominaVal, String porLiquidacionVal, int idParticipante, int numeroDePagos,int numeroPagosQuincenales, String fechaAplicacion, String fechaSolicitud, ObjFechasMancera objFechasMancera) throws RemoteException, SQLException, NamingException {

        StringBuffer cad = new StringBuffer();
        
        try{
        
        sis.ejb.EjbParticipantesRemote epr  = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
        sis.ejb.EjbParametrosRemote eparamr = new sis.ejb.AccesoEJB().inicializaEjbParametros();
        sis.ejb.EjbInteresesRemote eInteres = new sis.ejb.AccesoEJB().inicializaEjbIntereses();
        sis.ejb.EjbGruposRemote eGrupos     = new sis.ejb.AccesoEJB().inicializaEjbGrupos();

        Hashtable nombresImagenes       = eparamr.obtenerNombresImagenes();
        ResourceBundle t2               = ResourceBundle.getBundle("sis.pro.rutas");
        String dirWeb                   = t2.getString("dirInterno");
    
        String periodicidad = "";

        long fecha                      = new java.util.Date().getTime();
                
        if(fechaSolicitud != null){
            fecha = sis.neg.HerramientasFecha.convierteCadenaCortaALong(fechaSolicitud) ;
        }
        
        if(fechaAplicacion != null){
            fecha = Long.parseLong(fechaAplicacion);
        }
        
        //ACTUALIZAR CALENDARIO EY
        //Un dia antes primera quincena de enero
        if((fecha < objFechasMancera.getFechaInicialManceraInicioDia())){// EY 2018
            if(numeroPagosQuincenales > 21){
                numeroPagosQuincenales = 21;
            }
        }
        
        double porNomina                = 0;
        double porLiquidacion           = 0;
        double comision                 = 0;
        double tot2 = 0, tot3 = 0, tot4 = 0;
    
        if(porNominaVal.equals("undefined")){
            porNomina = 0;
        }else{
            porNomina = Double.parseDouble(porNominaVal);
        }
    
        if(porLiquidacionVal.equals("undefined")){
            porLiquidacion = 0;
        }else{
            porLiquidacion = Double.parseDouble(porLiquidacionVal);
        }
    
        double monto                    = porNomina + porLiquidacion;

        ObjParticipante objParticipante = epr.buscaParticipante(idParticipante);
        int idGrupo                     = objParticipante.getIdGrupo();
        ObjGrupo objGrupo = eGrupos.buscaGrupo(idGrupo);

        Hashtable parametros            = eparamr.obtenerParametrosDeGrupo(idGrupo);

        double tasaParaAplicar = 0;
        int diasPorAnio = Integer.parseInt((String)parametros.get("181"));
        tasaParaAplicar = Double.parseDouble((String)parametros.get("8"));
    
        periodicidad = (String)parametros.get("69");
        String periodicidadAportacion = (String)parametros.get("5");   
        
        int numeroDias = eInteres.numeroDias(periodicidadAportacion,diasPorAnio);

        double tasaDiaria = eInteres.obtenerTasaDiaria(periodicidad,tasaParaAplicar,Double.parseDouble((String)parametros.get("181")));

        double tasaAnual = tasaDiaria*diasPorAnio*100;
        int diferenciaDias = 0;
        


        Hashtable cronograma = new sis.neg.NegCronograma().obtenerTotalInteresesDePrestamoSegmentado(porLiquidacion,numeroDePagos,porNomina,numeroPagosQuincenales,tasaDiaria,diasPorAnio,numeroDias,diferenciaDias);
        Vector periodosCrono = (Vector)cronograma.get("periodosCrono");

        
        Double totalIntereses = (Double)cronograma.get("totalIntereses");
        double pagoFijo = Double.parseDouble((String)cronograma.get("pagoFijo"));
        
        int totalDias = 0;
        cad.append("<style type=\"text/css\"> \n" );
        cad.append("\n" );
        cad.append(".Nota {\n" );
        cad.append("	font-family: 'Trebuchet MS', Arial, Helvetica, sans-serif;\n" );
        cad.append("	font-size: 12px;\n" );
        cad.append("	font-weight: normal;\n" );
        cad.append("	color: #000000;\n" );
        cad.append("	padding: 5px;\n" );
        cad.append("	background-color: #F8F7D8;\n" );
        cad.append("\n" );
        cad.append("}\n" );
        cad.append("\n" );
        cad.append(".texto {\n" );
        cad.append("	font-size : 10px;\n" );
        cad.append("	font-family: 'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;\n" );
        cad.append("	color: 000000;\n" );
        cad.append("	padding: 3px;\n" );
        cad.append("}\n" );
        cad.append("    \n" );
        cad.append(".lista {\n" );
        cad.append("	font-size : 10px;\n" );
        cad.append("	font-family: 'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;\n" );
        cad.append("	color: #1369A2;\n" );
        cad.append("	padding: 3px;\n" );
        cad.append("}\n" );
        cad.append("    \n" );
        cad.append("</style>");
        cad.append("<BR>\n" );
        cad.append("<head>\n" );
        cad.append("<meta http-equiv=\"Content-Type\" content=\"text/html; charset=iso-8859-1\" />\n" );
        cad.append("</head>\n" );
        cad.append("<CENTER>\n" );
        cad.append("<table width=\"710px\" height=\"1\">\n" );
        
        /*
        cad.append("    <TR>\n" );
        cad.append("        <TD width=\"33%\"><IMG src=\"");
        cad.append(dirWeb+"logoPluri.gif\"");
        cad.append(" alt=\"\"></TD>\n" );
        cad.append("	<TD class=\"Forma\" width=\"33%\">&nbsp;</TD>\n" );
        cad.append("	<TD width=\"33%\"><IMG src=\"");
        cad.append(dirWeb+nombresImagenes.get(""+idGrupo)+"\"");
        cad.append(" alt=\"\"></TD>\n" );
        cad.append("    </TR>\n" );
        */
        
        cad.append("    <tr>\n" );
        cad.append("        <td width=\"100%\" height=\"1\" colspan=\"3\" align=\"center\">\n" );
        cad.append("            <p align=\"center\"><b><font face=\"'Trebuchet MS', Arial, Helvetica, sans-serif\" size=\"3\">Tabla de Amortización</font></b></p>\n" );
        cad.append("            <font face=\"'Trebuchet MS', Arial, Helvetica, sans-serif\" size=\"3\"><b>");
        cad.append(objGrupo.getNombre());
        cad.append("</b></font>\n" );
        cad.append("            <p></p>\n" );
        cad.append("	</td>\n" );
        cad.append("    </tr>\n" );
        cad.append("</table>\n" );
        cad.append("<font face=\"'Trebuchet MS', Arial, Helvetica, sans-serif\" size=\"1\">\n" );
        cad.append("<table width=\"700px\">\n" );
        cad.append("    <tr>\n" );
        cad.append("        <td width=\"70%\" valign=\"top\">\n" );
        cad.append("        <table border=\"1\" cellpadding=\"0\" cellspacing=\"0\" style=\"border-collapse: collapse\" bordercolor=\"#111111\" width=\"100%\" id=\"AutoNumber2\">\n" );
        cad.append("          <tr>\n" );
        cad.append("          <td width=\"100%\">\n" );
        cad.append("        <table border=\"0\" cellpadding=\"0\" cellspacing=\"0\" style=\"border-collapse: collapse\" bordercolor=\"#111111\" width=\"100%\" id=\"AutoNumber1\">\n" );
        cad.append("          <tr>\n" );
        cad.append("            <td width=\"20%\" CLASS=\"texto\" BGCOLOR=\"#0089CF\">Fecha:</td>\n" );
        cad.append("            <td width=\"25%\" CLASS=\"lista\">");
        cad.append(sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date(fecha)));
        cad.append("</td>\n" );
        cad.append("            <td width=\"10%\">&nbsp;</td>\n" );
        cad.append("            <td width=\"20%\" CLASS=\"texto\" BGCOLOR=\"#0089CF\">Tasa anual:</td>\n" );
        cad.append("            <td width=\"25%\" CLASS=\"lista\" align=\"right\">");
        cad.append(sis.neg.HerramientasFormato.formatoNumeroS$(tasaAnual));
        cad.append("%</td>\n" );
        cad.append("          </tr>\n" );
        cad.append("          <tr>\n" );
        cad.append("            <td width=\"20%\" CLASS=\"texto\" BGCOLOR=\"#0089CF\">Id Participante:</td>\n" );
        cad.append("            <td width=\"25%\" CLASS=\"lista\">");
        cad.append(objParticipante.getClave());
        cad.append("</td>\n" );
        cad.append("            <td width=\"10%\">&nbsp;</td>\n" );
        cad.append("            <td width=\"20%\" CLASS=\"texto\" BGCOLOR=\"#0089CF\">Capital:</td>\n" );
        cad.append("            <td width=\"25%\" CLASS=\"lista\" align=\"right\">");
        cad.append(sis.neg.HerramientasFormato.formatoNumero(monto));
        cad.append("</td>\n" );
        cad.append("          </tr>\n" );
        cad.append("          <tr>\n" );
        cad.append("            <td width=\"20%\" CLASS=\"texto\" BGCOLOR=\"#0089CF\">Nombre Participante:</td>\n" );
        cad.append("            <td width=\"25%\" CLASS=\"lista\">");
        cad.append(objParticipante.getNombre());
        cad.append("</td>\n" );
        cad.append("            <td width=\"10%\">&nbsp;</td>\n" );
        cad.append("            <td width=\"20%\" CLASS=\"texto\" BGCOLOR=\"#0089CF\">Intereses:</td>\n" );
        cad.append("            <td width=\"25%\" CLASS=\"lista\" align=\"right\">");
        cad.append(sis.neg.HerramientasFormato.formatoNumero(totalIntereses.doubleValue()));
        cad.append("</td>\n" );
        cad.append("          </tr>\n" );
        cad.append("          <tr>\n" );
        cad.append("            <td width=\"20%\" CLASS=\"texto\" BGCOLOR=\"#0089CF\">Monto Solicitado:</td>\n" );
        cad.append("            <td width=\"25%\" CLASS=\"lista\">");
        cad.append(sis.neg.HerramientasFormato.formatoNumero(monto));
        cad.append("</td>\n" );
        cad.append("            <td width=\"10%\">&nbsp;</td>\n" );
        cad.append("            <td width=\"20%\" CLASS=\"texto\" BGCOLOR=\"#0089CF\">Comisión:</td>\n" );
        cad.append("            <td width=\"25%\" CLASS=\"lista\" align=\"right\">");
        cad.append(sis.neg.HerramientasFormato.formatoNumero(comision));
        cad.append("</td>\n" );
        cad.append("          </tr>\n" );
        cad.append("          <tr>\n" );
        cad.append("            <td width=\"20%\" CLASS=\"texto\" BGCOLOR=\"#0089CF\">Cubrir por nómina:</td>\n" );
        cad.append("                <td width=\"25%\" CLASS=\"lista\">");
        cad.append(sis.neg.HerramientasFormato.formatoNumero(porNomina));
        cad.append("</td>\n" );
        cad.append("            <td width=\"10%\">&nbsp;</td>\n" );
        cad.append("            <td width=\"20%\" CLASS=\"texto\" BGCOLOR=\"#0089CF\">Adeudo Total:</td>\n" );
        cad.append("            <td width=\"25%\" CLASS=\"lista\" align=\"right\">");
        cad.append(sis.neg.HerramientasFormato.formatoNumero(monto+totalIntereses.doubleValue()+comision));
        cad.append("</td>\n" );
        cad.append("          </tr>\n" );
        cad.append("          <tr>\n" );
        cad.append("            <td width=\"20%\" CLASS=\"texto\" BGCOLOR=\"#0089CF\">Cubrir por liquidación:</td>\n" );
        cad.append("                <td width=\"25%\" CLASS=\"lista\">");
        cad.append(sis.neg.HerramientasFormato.formatoNumero(porLiquidacion));
        cad.append("</td>\n" );
        cad.append("            <td width=\"10%\">&nbsp;</td>\n" );
        cad.append("            <td width=\"20%\" CLASS=\"texto\" BGCOLOR=\"#0089CF\"></td>\n" );
        cad.append("            <td width=\"25%\" CLASS=\"lista\" align=\"right\"></td>\n" );
        cad.append("          </tr>\n" );
        cad.append("          <tr>\n" );
        cad.append("            <td width=\"20%\" CLASS=\"Subseccion\" BGCOLOR=\"#0089CF\"></td>\n" );
        cad.append("                <td width=\"25%\" CLASS=\"lista\"></td>\n" );
        cad.append("            <td width=\"10%\">&nbsp;</td>\n" );
        cad.append("            <td width=\"20%\" CLASS=\"Subseccion\" BGCOLOR=\"#0089CF\"></td>\n" );
        cad.append("            <td width=\"25%\" CLASS=\"lista\" align=\"right\"></td>\n" );
        cad.append("          </tr>\n" );
        cad.append("        </table>\n" );
        cad.append("          </td>\n" );
        cad.append("          </tr>\n" );
        cad.append("        </table>\n" );
        cad.append("\n" );
        cad.append("        </td>\n" );
        cad.append("    </tr>\n" );
        cad.append("</table>\n" );
        cad.append("\n" );
        cad.append("<BR><BR>\n" );
        cad.append("<TABLE width=\"700px\" BGCOLOR=\"#0089CF\">\n" );
        cad.append("    <TR><TD CLASS=\"texto\">&nbsp;&nbsp;<B>PRESTAMOS</B></TD></TR>\n" );
        cad.append("    <TR>\n" );
        cad.append("        <TD BGCOLOR=\"#FFFFFF\">\n" );
        cad.append("            <BR>\n" );
        cad.append("            <CENTER>\n" );
        cad.append("            <TABLE CELLSPACING=\"2\" CELLPADDING=\"1\" BORDER=\"0\" WIDTH=\"700px\">\n" );
        cad.append("                <TR>\n" );
        cad.append("                    <TD BGCOLOR=\"#1369A2\" CLASS=\"texto\" align=\"center\">No. Pago</TD>\n" );
        cad.append("                    <TD BGCOLOR=\"#1369A2\" CLASS=\"texto\" align=\"center\">Fecha</TD>\n" );
        cad.append("                    <TD BGCOLOR=\"#1369A2\" CLASS=\"texto\" align=\"center\">Capital préstamo único</TD>\n" );
        cad.append("                    <TD BGCOLOR=\"#1369A2\" CLASS=\"texto\" align=\"center\">Pago a Capital</TD>\n" );
        cad.append("                    <TD BGCOLOR=\"#1369A2\" CLASS=\"texto\" align=\"center\">Saldo insoluto</TD>\n" );
        cad.append("                    <TD BGCOLOR=\"#1369A2\" CLASS=\"texto\" align=\"center\">Inter&eacute;s del Periodo</TD>                    \n" );
        cad.append("                    <TD BGCOLOR=\"#1369A2\" CLASS=\"texto\" align=\"center\">Pago Variable</TD>\n" );
        cad.append("                    <TD BGCOLOR=\"#1369A2\" CLASS=\"texto\" align=\"center\">D&iacute;as Calculados</TD>                    \n" );
        cad.append("		</TR>\n" );
                
        int indicePago = new sis.neg.NegPrestamosConLog().indiceInicialPrestamoTabla(fecha,objFechasMancera);
        //System.out.println("indicePago : " + indicePago);
        
        for(int i=0; i<periodosCrono.size(); i++){
            ObjCronograma objCronograma = (ObjCronograma)periodosCrono.get(i);
            tot2 = objCronograma.getPagoACapital();
            tot3 = objCronograma.getInteresesDelPeriodo();
            tot4 = objCronograma.getSaldoInsoluto();
        
            //Date fechaSiguiente = sis.neg.HerramientasFecha.obtenSiguienteFechaCronograma(fechaBase, periodicidadAportacion, (String)parametros.get("47") );

            //fechaBase = fechaSiguiente;

            if(objCronograma.getPagoCapital()>0){
            
            cad.append("    		<TR>\n" );
            cad.append("                    <TD BGCOLOR=\"#C9E0ED\" CLASS=\"lista\" align=\"center\">");
            cad.append((i+1));
            cad.append("</TD>\n" );
            cad.append("                    <TD BGCOLOR=\"#C9E0ED\" CLASS=\"lista\" align=\"center\">");
                            cad.append(objFechasMancera.getFechasStringManceraActual()[indicePago]);

            indicePago ++ ;
            cad.append("</TD>\n" );
            cad.append("                    <TD BGCOLOR=\"#C9E0ED\" CLASS=\"lista\" align=\"right\">");
            cad.append(sis.neg.HerramientasFormato.formatoNumero(objCronograma.getPagoCapital()));
            cad.append("</TD>\n" );
            cad.append("                    <TD BGCOLOR=\"#C9E0ED\" CLASS=\"lista\" align=\"right\">");
            cad.append(sis.neg.HerramientasFormato.formatoNumero(objCronograma.getPagoACapital()));
            cad.append("</TD>\n" );
            cad.append("                    <TD BGCOLOR=\"#C9E0ED\" CLASS=\"lista\" align=\"right\">");
            cad.append(sis.neg.HerramientasFormato.formatoNumero(objCronograma.getSaldoInsoluto()));
            cad.append("</TD>\n" );
            cad.append("                    <TD BGCOLOR=\"#C9E0ED\" CLASS=\"lista\" align=\"right\">");
            cad.append(sis.neg.HerramientasFormato.formatoNumero(objCronograma.getInteresesDelPeriodo()));
            cad.append("</TD>\n" );
            cad.append("                    <TD BGCOLOR=\"#C9E0ED\" CLASS=\"lista\" align=\"right\">");
            cad.append(sis.neg.HerramientasFormato.formatoNumero(objCronograma.getPagoACapital()+objCronograma.getInteresesDelPeriodo()));
            cad.append("</TD>\n" );
            /*
            cad.append("                    <TD BGCOLOR=\"#C9E0ED\" CLASS=\"lista\" align=\"right\">");
            
            if(i<numeroPagosQuincenales){
                cad.append(sis.neg.HerramientasFormato.formatoNumero(pagoFijo/numeroPagosQuincenales));
            }else{
                cad.append(sis.neg.HerramientasFormato.formatoNumero(objCronograma.getPagoFijo()));
            }
            
            cad.append("</TD>\n" );
            */
            if(i==0 && diferenciaDias>0){
                totalDias += diferenciaDias;
                cad.append("                    <TD BGCOLOR=\"#C9E0ED\" CLASS=\"lista\" align=\"center\">");
                cad.append(diferenciaDias);
                cad.append("</TD>                    \n" );
            }else{
                totalDias += numeroDias;
                cad.append("                    <TD BGCOLOR=\"#C9E0ED\" CLASS=\"lista\" align=\"center\">");
                cad.append(numeroDias);
                cad.append("</TD>                    \n" );
            }
        
            cad.append("		</TR>\n" );
        }}
        cad.append("                <TR>\n" );
        cad.append("                    <TD></TD>\n" );
        cad.append("                    <TD></TD>\n" );
        cad.append("                    <TD></TD>\n" );
        cad.append("                    <TD BGCOLOR=\"#1369A2\" CLASS=\"texto\" align=\"right\">");
        cad.append(sis.neg.HerramientasFormato.formatoNumero(porNomina));
        cad.append("</TD>\n" );
        cad.append("                    <TD></TD>\n" );
        cad.append("                    <TD BGCOLOR=\"#1369A2\" CLASS=\"texto\" align=\"right\">");
        cad.append(sis.neg.HerramientasFormato.formatoNumero(totalIntereses.doubleValue()));
        cad.append("</TD>\n" );
        cad.append("                    <TD BGCOLOR=\"#1369A2\" CLASS=\"texto\" align=\"right\">");
        cad.append(sis.neg.HerramientasFormato.formatoNumero(porNomina+totalIntereses.doubleValue()));
        cad.append("</TD>\n" );
        /*
        cad.append("                    <TD BGCOLOR=\"#1369A2\" CLASS=\"texto\" align=\"right\">");
        cad.append(sis.neg.HerramientasFormato.formatoNumero(porNomina+totalIntereses.doubleValue()));
        cad.append("</TD>\n" );
        */
        cad.append("                    <TD BGCOLOR=\"#1369A2\" CLASS=\"texto\" align=\"center\">");
        cad.append(totalDias);
        cad.append("</TD>\n" );
        cad.append("                    <TD></TD>\n" );
        cad.append("		</TR>\n" );
        
        if(porLiquidacion>0){
            cad.append("                <TR>\n" );
            cad.append("                    <TD colspan=\"5\" CLASS=\"texto\"><b>Pago a descontar de la Liquidacion: ");
            cad.append(sis.neg.HerramientasFormato.formatoNumero(porLiquidacion));
            cad.append("                    </b></TD>\n" );
            cad.append("		</TR>\n" );
        }
        
        cad.append("            </TABLE>\n" );
        cad.append("            </CENTER>\n" );
        cad.append("            <BR>\n" );
        cad.append("	</TD>\n" );
        cad.append("    </TR>\n" );
        cad.append("    <TR>\n" );
        cad.append("      <TD bgcolor=\"#C9E0ED\" colspan=\"6\" class=\"Nota\"><FONT color=\"#90A38A\"><strong>NOTA:</strong></FONT>\n" );
        cad.append("      La presente tabla de amortización es una herramienta de consulta para efectuar un estimado de las mensualidades.\n" );
        cad.append("      Lo anterior, en el entendido que los resultados que se arrojen con motivo de su utilización son una mera\n" );
        cad.append("      aproximación y no podrán tomarse como definitivos.</TD>\n" );
        cad.append("    </TR>\n" );
        cad.append("</TABLE>\n" );
        cad.append("</CENTER>\n" );
        cad.append("</font>");
        
        
        }catch(Exception e){
            Logger.getLogger(NegClasificacion.class).error("idParticipante: " + idParticipante + " - porNomina: " + porNominaVal + " - porLiquidacion: " + porLiquidacionVal + " - numeroDePagos: " + numeroDePagos + " - numeroPagosQuincenales: " + numeroPagosQuincenales + " - fecha: " + fechaSolicitud + " :: " +   e.getCause().getMessage());
            Logger.getLogger(NegClasificacion.class).error("idParticipante: " + idParticipante + " - porNomina: " + porNominaVal + " - porLiquidacion: " + porLiquidacionVal + " - numeroDePagos: " + numeroDePagos + " - numeroPagosQuincenales: " + numeroPagosQuincenales + " - fecha: " + fechaSolicitud + " :: " +   e.getMessage());
        }

        return cad.toString();
    }
            
	public String completaInformacionMailDispersiones(String empresa, String Folio, String contrasenia, String numParticipantes, double monto, Hashtable parametros) {

		NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
		DecimalFormat df = (DecimalFormat) nf;
		df.applyPattern("$###,###,###,##0.00");

        String contrato = (String)parametros.get("7");
        double totalComision = 0;

        if(((String)parametros.get("146")).equals("Si")){
            totalComision = Integer.parseInt(numParticipantes) * Double.parseDouble((String)parametros.get("147")) ;
        }

		String cad = "" +
			"<!DOCTYPE HTML PUBLIC \"-//W3C//DTD HTML 4.0 Transitional//EN\">" +
			"" +
			"<HTML><HEAD><TITLE>Dispersiones Monex</TITLE>" +
			"<META http-equiv=Content-Type content=\"text/html charset=iso-8859-1\"><LINK" +
			"<META content=\"Microsoft FrontPage 4.0\" name=GENERATOR></HEAD>" +
			"" +
			"<BODY bgColor=#FFFFFF>" +
			"<TABLE cellSpacing=0 cellPadding=0 width=\"100%\" border=0>" +
			"" +
			"<body topmargin=0 leftmargin=0 bgcolor=\"#1369A2\" >" +
			"<TBODY>" +
			"<TR>" +
			"	<TD align=middle>" +
			"    <TABLE cellSpacing=0 cellPadding=0 width=\"100%\" border=0>" +
			"    <TBODY>" +
			"      <TR>" +
			"			<TD>" +
			"				<TABLE cellSpacing=0 cellPadding=0 width=\"80%\" border=0>" +
			"					<TBODY>" +
			"					<TR>" +
			"					  <TD width=\"18%\"></TD>" +
			"					  <TD class=Forma width=\"69%\">" +
			"						<DIV class=PrestamosMonex align=center><font size=\"4\">SOLICITUD DE DISPERSIONES - SISTEMA FONDOS</font></DIV></TD>" +
			"					  <TD width=\"13%\">" +
			"						<DIV align=center></DIV></TD></TR>" +
			"                  <TR>" +
			"					  <TD class=fondo colSpan=3 height=27>&nbsp;</TD></TR></TBODY></TABLE></TD></TR>" +
			"        <TR>" +
			"      <TD vAlign=top width=\"100%\">" +
			"        <TABLE height=353 cellSpacing=1 cellPadding=0 width=\"80%\" border=0><TBODY>" +
			"          <TR>" +
			"            <TD width=\"300%\" height=351>" +
			"              <TABLE cellSpacing=0 borderColorDark=1369A2 cellPadding=0 " +
			"              width=\"100%\" borderColorLight=#1369A2 border=1>" +
			"                <TBODY>" +
			"                <TR>" +
			"                  <TD class=Titulos width=\"100%\">&nbsp;</TD></TR>" +
			"                <TR bgColor=C9E0ED>" +
			"                  <TD class=Titulos bgColor=0089CF>" +
			"                    <DIV align=center><font size=\"3\" color=\"#FFFFFF\">Informacion de la dispersi&oacute;n solicitada:</font></DIV></TD></TR>" +
			"                  <TD class=Titulos height=30>&nbsp;" +
			"                    <P>&nbsp;</P>" +
			"                    <TABLE cellSpacing=0 cellPadding=0 width=\"100%\" border=0>" +
			"" +
			"                      <TBODY>" +

            "                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Contrato</font></b></TD>" +
			"                        <TD width=\"45%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + contrato + "</font></b></TD>" +
			"                        <TD width=\"5%\"></TD></TR>" +

            "                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Empresa</font></b></TD>" +
			"                        <TD width=\"45%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + empresa + "</font></b></TD>" +
			"                        <TD width=\"5%\"></TD></TR>" +

			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Folio</font></b></TD>" +
			"                        <TD width=\"45%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + Folio + "</font></b></TD>" +
			"                        <TD width=\"5%\"></TD></TR>" +

			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Contrase&ntilde;a</font></b></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + contrasenia + "</font></b></TD>" +
			"                       <TD width=\"25%\"></TD></TR>" +

			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">N&uacute;mero de participantes</font></b></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + numParticipantes + "</font></b></TD>" +
			"                        <TD width=\"25%\"></TD></TR>" +

			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Monto a dispersar</font></b></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + sis.neg.HerramientasFormato.formatoNumero(monto) + "</font></b></TD>" +
			"                        <TD width=\"25%\"></TD></TR>" +

            "                        <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#295D94\">Comisi&oacute;n por dispersi&oacute;n</font></b></TD>" +
			"                        <TD width=\"25%\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + sis.neg.HerramientasFormato.formatoNumero(totalComision) + "</font></b></TD>" +
			"                        <TD width=\"25%\"></TD></TR>" +

			"                      <TR>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"></TD>" +
			"                        <TD width=\"25%\"></TD></TR></TBODY></TABLE>" +
			"                    <P align=center>&nbsp;</P>" +
			"                    <P>&nbsp;</P></TD></TR></TBODY></TABLE></TD></TR></TBODY></TABLE></TD></TR></TBODY></TABLE></TD></TR></TBODY></TABLE></BODY></HTML>";
		return cad;
	}

    public Hashtable completaInformacionMailTraspasos(String empresa, String lista[], String montoPrestamo[],String tipo,String comision) throws SQLException, NamingException, RemoteException {

        NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
        DecimalFormat df = (DecimalFormat) nf;
        df.applyPattern("$###,###,###,##0.00");
        sis.ejb.EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
        StringBuffer cadCorreo = new StringBuffer();
        StringBuffer cad = new StringBuffer("<!DOCTYPE HTML PUBLIC \"-//W3C//DTD HTML 4.0 Transitional//EN\">");
        cad.append("<!DOCTYPE HTML PUBLIC \"-//W3C//DTD HTML 4.0 Transitional//EN\">");
        cad.append("<HTML><HEAD><TITLE>Traspasos Monex</TITLE>");
        cad.append("<META http-equiv=Content-Type content=\"text/html charset=iso-8859-1\"><LINK");
        cad.append("<META content=\"Microsoft FrontPage 4.0\" name=GENERATOR></HEAD>");
        cad.append("<BODY bgColor=#FFFFFF>");
        cad.append("<TABLE cellSpacing=0 cellPadding=0 width=\"100%\" border=0>");
        cad.append("<body topmargin=0 leftmargin=0 bgcolor=\"#1369A2\" >");
        cad.append("<TBODY><TR><TD align=middle>");
        cad.append("    <TABLE cellSpacing=0 cellPadding=0 width=\"100%\" border=0>");
        cad.append("    <TBODY>");
        cad.append("      <TR>");
        cad.append("			<TD>");
        cad.append("				<TABLE cellSpacing=0 cellPadding=0 width=\"80%\" border=0>");
        cad.append("					<TBODY>");
        cad.append("					<TR>");
        cad.append("					  <TD width=\"18%\"></TD>");
        cad.append("					  <TD class=Forma width=\"69%\">");
        cad.append("						<DIV class=PrestamosMonex align=center><font size=\"4\">SOLICITUD DE TRASPASOS A CUENTA DE LA EMPRESA - SISTEMA FONDOS</font></DIV></TD>");
        cad.append("					  <TD width=\"13%\">");
        cad.append("						<DIV align=center></DIV></TD></TR>");
        cad.append("                  <TR>");
        cad.append("					  <TD class=fondo colSpan=3 height=27>&nbsp;</TD></TR></TBODY></TABLE></TD></TR>");
        cad.append("        <TR>");
        cad.append("      <TD vAlign=top width=\"100%\">");
        cad.append("        <TABLE height=353 cellSpacing=1 cellPadding=0 width=\"80%\" border=0><TBODY>");
        cad.append("          <TR>");
        cad.append("            <TD width=\"300%\" height=351>");
        cad.append("              <TABLE cellSpacing=0 borderColorDark=1369A2 cellPadding=0 ");
        cad.append("              width=\"100%\" borderColorLight=#1369A2 border=1>");
        cad.append("                <TBODY>");
        cad.append("                <TR>");
        cad.append("                  <TD class=Titulos width=\"100%\">&nbsp;</TD></TR>");
        cad.append("                <TR bgColor=C9E0ED>");
        cad.append("                  <TD class=Titulos bgColor=0089CF>");
        cad.append("                    <DIV align=center><font size=\"3\" color=\"#FFFFFF\">Informacion del traspaso solicitado(" + tipo + "):</font></DIV></TD></TR>");
        cad.append("                <TR><TD class=Titulos height=30>&nbsp;");
        cad.append("                    <P>&nbsp;</P>");
        cad.append("                    <TABLE cellSpacing=0 cellPadding=0 width=\"100%\" border=0>");
        cad.append("                      <TBODY>");

        /*Publicando los montos por participante*/
        cad.append("                        <TR><TH width=\"10%\"></TH>");
        cad.append("                        <TH bgColor=C9E0ED width=\"15%\">Clave</TH>");
        cad.append("                        <TH bgColor=C9E0ED width=\"50%\">Nombre</TH>");
        cad.append("                        <TH bgColor=C9E0ED width=\"15%\">Monto</TH>");
        cad.append("                        <TH width=\"10%\"></TH></TR>");

        if (lista != null) {
            int id = 0;
            for (int i = 0; i < montoPrestamo.length; i++) {
                id++;
                int idParticipante = Integer.parseInt(lista[id]);
                ObjParticipante objParticipante = epr.buscaParticipante(idParticipante);
                double monto = 0;

                if(tipo.equals("Liquidación")){
                    monto = Double.parseDouble(montoPrestamo[i]);
                }else{
                    monto = Double.parseDouble(montoPrestamo[i]);
                }

                cad.append("                        <TR><TD></TD>");
                cad.append("                        <TD><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + objParticipante.getClave() + "</font></b></TD>");
                cad.append("                        <TD><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + objParticipante.getNombre() + "</font></b></TD>");
                cad.append("                        <TD align=\"right\"><b><font face=\"Arial\" size=\"3\" color=\"#000000\">" + df.format(monto) + "</font></b></TD>");
                cad.append("                        <TD></TD></TR>");
                cadCorreo.append(objParticipante.getClave());
                cadCorreo.append(",");
                cadCorreo.append(objParticipante.getNombre());
                cadCorreo.append(",");
                cadCorreo.append(df.format(monto));
                cadCorreo.append("<BR>");
            }
        }

        cad.append("                    </TBODY></TABLE>");
        cad.append("                    <P align=center>&nbsp;</P>");
        cad.append("                    <P>&nbsp;</P></TD></TR></TBODY></TABLE></TD></TR></TBODY></TABLE></TD></TR></TBODY></TABLE></TD></TR></TBODY></TABLE></BODY></HTML>");

        Hashtable resultado = new Hashtable();
        resultado.put("cadCorreo", cad.toString());
        resultado.put("cadBitacora", cadCorreo.toString());
        return resultado;
    }
}
