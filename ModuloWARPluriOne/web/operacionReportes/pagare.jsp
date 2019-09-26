<%@page import="sis.ejb.EjbPrestamosRemote,sis.obj.*"%>
<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true" errorPage="error.jsp" %>
<%
    String folio = (String)request.getParameter("folio");
    String idPrestamo = (String)request.getParameter("idPrestamo");
    String tuSalarioMensual = (String)request.getParameter("tuSalarioMensual");
    String monto = (String)request.getParameter("monto");
    String montoFinal = (String)request.getParameter("montoFinal");
    String meses = (String)request.getParameter("numeroPagos");
    
    
    ObjParticipante objParticipantePrestamo = (ObjParticipante)session.getAttribute("ObjParticipante");
    String nombre = objParticipantePrestamo.getNombre();
    String claveParticipante = objParticipantePrestamo.getClave();
    
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />

<title>Pagar&eacute;</title>
<style type="text/css">
<!--
.Estilo1 {
	color: #000000;
	font-weight: bold;
}

#borde1 { 
padding: 0; 
margin: 0; 
background-color:#FFFFFF; 
border: solid 2px #000000; 
} 
-->
</style>
</head>

<body>
<table width="800">

  <tr bordercolor="#000000" bgcolor="#F0F0F0">
    <td colspan="5" bgcolor="#FFFFFF"><div align="center"><strong>SOLICITUD DE PRESTAMO CAJA DE AHORRO</strong></div></td>
  </tr>

  <tr bordercolor="#000000" bgcolor="#F0F0F0">
    <td colspan="5" bgcolor="#FFFFFF">&nbsp;</td>
  </tr>
  <tr bordercolor="#000000" bgcolor="#F0F0F0">
      <td bgcolor="#FFFFFF" width="106"><div align="left">Fecha: </div></td>
	<td bgcolor="#FFFFFF" width="374" style="border-bottom:1px solid #000000"><div align="left"><%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date())%></div></td>
	<td bgcolor="#FFFFFF" colspan="2"><div align="left">Solicitud no. </div></td>
	<td bgcolor="#FFFFFF" width="158" style="border-bottom:1px solid #000000"><div align="left"><%=idPrestamo%></div></td>
  </tr>
  
  <tr bordercolor="#000000" bgcolor="#F0F0F0">
    <td colspan="5" bgcolor="#FFFFFF" id="borde1"><div align="center" class="Estilo1">PARA USO EXCLUSIVO DEL SOLICITANTE </div></td>
  </tr>
  
  <tr>
  <td colspan="5">
  <table width="100%" id="borde1">
  
  <tr>
    <td width="152"><strong>Nombre:</strong></td>
    <td colspan="4" style="border-bottom:1px solid #000000"><%=nombre%></td>
  </tr>
  <tr>
    <td><strong>No de empleado: </strong></td>
    <td width="190" style="border-bottom:1px solid #000000"><%=claveParticipante%></td>
    <td width="205"><strong>Sindicalizado:</strong></td>
    <td width="124"><div align="center"><strong>(SI)</strong></div></td>
    <td width="114"><div align="center"><strong>(NO)</strong></div></td>
  </tr>
  <tr>
    <td><strong>Sueldo:</strong></td>
    <td style="border-bottom:1px solid #000000"><%=tuSalarioMensual%></td>
    <td><strong>Socio:</strong></td>
    <td><div align="center"><strong>(SI)</strong></div></td>
    <td><div align="center"><strong>(NO)</strong></div></td>
  </tr>
  <tr>
    <td><strong>Pr&eacute;stamo solicitado :</strong></td>
    <td style="border-bottom:1px solid #000000"><%=monto%></td>
    <td><strong>Plazo del pr&eacute;stamo: </strong></td>
    <td style="border-bottom:1px solid #000000"><%=meses%></td>
    <td><strong>Meses</strong></td>
  </tr>
  <tr>
    <td colspan="2">&nbsp;</td>
    <td><strong>Fecha del 1o descuento : </strong></td>
    <td colspan="2" style="border-bottom:1px solid #000000">&nbsp;</td>
  </tr>
  <tr>
    <td colspan="3">&nbsp;</td>
    <td colspan="2"><div align="left"><strong>&nbsp;&nbsp;&nbsp;DIA&nbsp;&nbsp;&nbsp;MES&nbsp;&nbsp;&nbsp;A&Ntilde;O </strong></div></td>
  </tr>
  </table>  </td>
  </tr>
  
  <tr>
  <td colspan="5">
  <table width="100%" id="borde1">
  
  
  <tr>
    <td colspan="5"><div align="center"><b>OBSERVACIONES</b></div></td>
  </tr>
  <tr>
    <td colspan="5" style="border-bottom:1px solid #000000">&nbsp;</td>
  </tr>
  <tr>
    <td colspan="5" style="border-bottom:1px solid #000000">&nbsp;</td>
  </tr>
  <tr>
    <td colspan="5" style="border-bottom:1px solid #000000">&nbsp;</td>
  </tr>
  <tr>
    <td colspan="5">Otorgo mi conformidad para que este pr&eacute;stamo me sea descontado de mis percepciones que devengo en esta compa&ntilde;&iacute;a: </td>
  </tr>
  <tr>
    <td colspan="5">&nbsp;</td>
  </tr>
  <tr>
    <td colspan="2"><div align="left" style="border-bottom:1px solid #000000"></div></td>
    <td colspan="3">&nbsp;</td>
  </tr>
  <tr>
    <td colspan="5"><b>FIRMA DEL EMPLEADO</b></td>
  </tr>
  </table>  </td>
  </tr>
  
  <tr>
    <td colspan="5">&nbsp;</td>
  </tr>
  <tr>
    <td colspan="5"><b><h3>PAGARE</h3></b></td>
  </tr>
  <tr>
    <td width="106">PAGARE No : </td>
    <td width="374" bordercolor="#000000" bgcolor="#FFFFFF" id="borde1" align="center"><%=folio%></td>
    <td width="140"><div align="center">BUENO POR </div></td>
    <td colspan="2" id="borde1"><%=montoFinal%></td>
  </tr>
  <tr>
    <td colspan="5">&nbsp;</td>
  </tr>
  <tr>
    <td colspan="5"><div align="left">
      <p align="justify">Por el presente pagar&eacute; recon_____ deber&nbsp; y _____ oblig______ a pagar en esta ciudad o  en cualquier otra en que se _____ requiera de pago a __________ o a su orden el  d&iacute;a ______________ la cantidad de: __________</p>
      <p align="justify">Valor recibido en ________________ a _____ entera  satisfacci&oacute;n. La cantidad que ampara este pagar&eacute; es parte de cantidad mayor,  por la cual se otorgan otros pagar&eacute;s con vencimientos posteriores y queda  expresamente convenido que si no es pagado este documento precisamente a su  vencimiento, se dar&aacute;n por vencidos anticipadamente los dem&aacute;s pagar&eacute;s a que se  refiere esta cl&aacute;usula.</p>
      <p align="justify">Este pagar&eacute; es mercantil y est&aacute; regido por la Ley  General de T&iacute;tulos y Operaciones de Cr&eacute;dito en su Articulo 173 parte final y  art&iacute;culos correlativos&nbsp; por no ser pagar&eacute;  domiciliado.<br />
        De no verificarse el pago de la cantidad que este  pagar&eacute; expresa el d&iacute;a de su vencimiento abonar&eacute;, __________ el r&eacute;dito de  __________ por ciento mensual por todo el tiempo que est&eacute; insoluto, sin  perjuicio al cobro m&aacute;s los gastos que por ello se originen.&nbsp; </p>
    </div></td>
  </tr>
  <tr>
    <td colspan="5">&nbsp;</td>
  </tr>
  <tr>
    <td>Otorgante: </td>
    <td style="border-bottom:1px solid #000000">&nbsp;</td>
	<td width="50"></td>
        <td width="200" style="border-bottom:1px solid #000000" colspan="2"><div align="center" ><%=sis.neg.HerramientasFecha.convierteFechaEspanolReducida(new java.util.Date())%> del <%=sis.neg.HerramientasFecha.obtenAnio(new java.util.Date().getTime())%></div></td>
  </tr>
  <tr>
    <td colspan="5">&nbsp;</td>
  </tr>
  <tr>
    <td>Domicilio: </td>
    <td style="border-bottom:1px solid #000000">&nbsp;</td>
	<td width="50"></td>
    <td><div align="right">Firma:</div></td>
    <td style="border-bottom:1px solid #000000" width="250"><div align="center">&nbsp;</div></td>
  </tr>
  <tr>
    <td colspan="5">&nbsp;</td>
  </tr>
  <tr>
    <td colspan="5">&nbsp;</td>
  </tr>
</table>
<p>&nbsp;</p>
</body>
</html>
