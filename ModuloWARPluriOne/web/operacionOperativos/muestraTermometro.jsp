<%@page contentType="text/html"  import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "menuOperativosFA.swf");}
%>
<%@include file="../operacion/menu.jsp"%>

<%

String tipoPlan = request.getParameter("tipoPlan");
String idUsuario = request.getParameter("idUsuario");
String mecanicaIntereses = request.getParameter("mecanicaIntereses");
if(tipoPlan==null){
  tipoPlan="1";
}if(idUsuario==null){
  idUsuario="0";
}if(mecanicaIntereses==null){
  mecanicaIntereses="t";
}

String [] datosMecanicaIntereses = new String []{"Tasa variable por anticipado", "Tasa fija por anticipado", "Tasa fija por préstamo por anticipado", "Monto por préstamo por anticipado", "Tasa variable sobre saldos insolutos", "Tasa fija sobre saldos insolutos", "Tasa fija por préstamo sobre saldos insolutos", "Tasa fija por anticipado sobre saldos insolutos", "No piden Prestamo"};

	String url = "traeDatosTermometro.jsp?plan_usuario="+tipoPlan+"_"+idUsuario+"!"+mecanicaIntereses;
    long diaActual = System.currentTimeMillis();
    HerramientasFecha herramientasFecha = new HerramientasFecha();
    Date fecha = new Date(diaActual);
    Date fechaDateAnterior = herramientasFecha.adicionaDiasAFecha(fecha,-30);
    String fechaActual = herramientasFecha.convierteFechaEspanol(fecha);
    String fechaAnterior = herramientasFecha.convierteFechaEspanol(fechaDateAnterior);
//    long diaAnterior = fechaDateAnterior

Vector usuarios = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuarios(2);

%>
<BR><BR>
<CENTER>
  <table>
	  <tr>
		  <td>
				<font face="Arial,Verdana" size="3"><b>Empresas con movimientos al dia: <%=fechaAnterior%></b></font>
		  </td>
	  </tr>
  </table>
<table><tr><td>
<object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=8,0,0,0" width="200" height="400" align="middle">
<param name="allowScriptAccess" value="sameDomain" />
<param name="movie" value="termometro.swf?url=<%=url%>" /><param name="quality" value="high" /><param name="bgcolor" value="#ffffff" /><embed src="termometro.swf?url=<%=url%>" quality="high" bgcolor="#ffffff" width="200" height="400" align="middle" allowScriptAccess="sameDomain" type="application/x-shockwave-flash" pluginspage="http://www.macromedia.com/go/getflashplayer"/>
</object></td><td><form action="muestraTermometro.jsp"><label>
<select name="tipoPlan" id="tipoPlan">
  <option value="1" <%if(tipoPlan.equals("1")){%>selected<%}%>>Fondo de Ahorro</option>
  <option value="2" <%if(tipoPlan.equals("2")){%>selected<%}%>>Plan de Pensiones</option>
  <option value="3" <%if(tipoPlan.equals("3")){%>selected<%}%>>Caja de Ahorro</option>
</select><br>
<select name="idUsuario" id="idUsuario">
  <option value="0" <%if(idUsuario.equals("0")){%>selected<%}%>>Todos los Ejecutivos de cuenta</option>
  <%for(int i=0; i<usuarios.size(); i++){
    ObjUsuario usuario = (ObjUsuario) usuarios.elementAt(i);%>
  <option value="<%=usuario.getIdUsuario()%>" <%if(idUsuario.equals(""+usuario.getIdUsuario())){%>selected<%}%>><%=usuario.getNombre()%></option>
  <%}%>
</select><br>
<select name="mecanicaIntereses" id="mecanicaIntereses">
  <option value="t" <%if(mecanicaIntereses.equals("t")){%>selected<%}%>>Todas las Mec&aacute;nicas de intereses</option>
  <%for(int i=0; i<datosMecanicaIntereses.length; i++){%>
  <option value="<%=i%>"
            <%if(mecanicaIntereses.equals(""+i))
              {%>selected<%}%>><%
			  out.print(datosMecanicaIntereses[i]);
			  %>
  </option>
  <%}%>
</select><br>
</label>
  <label>
  <input name="Graficar" type="submit" id="Graficar" value="Graficar">
  </label></form>
  </td></tr><tr><td></td></tr></table>
</CENTER>
<%@include file="../operacion/base.jsp"%>
