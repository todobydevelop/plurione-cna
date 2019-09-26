<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.Vector" session="true" %>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "menuOperativosFA.swf");}
%>
<%@include file="../operacion/menu.jsp"%>
<%
	String tipoPlan = request.getParameter("tipoPlan");
	String idUsuario = request.getParameter("idUsuario");
if(tipoPlan==null){
  tipoPlan="1";
}if(idUsuario==null){
  idUsuario="0";
}
	String url = "traeDatos.jsp?plan_usuario="+tipoPlan+"_"+idUsuario;
Vector usuarios = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuarios(2);

%>
<BR><BR>
<CENTER>
  <table>
	  <tr>
		  <td>
				<font face="Arial,Verdana" size="3"><b>Estado Parametrizacion Monex</b></font>
		  </td>
	  </tr>
  </table>
  <table width="100%" border="0" cellspacing="0" cellpadding="2">
    <tr>
      <td>
        <div align="center">
			<object classid="clsid:D27CDB6E-AE6D-11cf-96B8-444553540000" codebase="http://download.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=6,0,0,0" width="700" height="500" align="middle">
            <param name=movie value="Pie3D.swf?IsLocal=1&dataURL=<%=url%>">
            <param name=quality value=high>
            <param name=bgcolor value=#FFFFFF>
            <embed src="Pie3D.swf?IsLocal=1&dataURL=<%=url%>" quality=high bgcolor=#FFFFFF width="700" height="500" align="middle" type="application/x-shockwave-flash" pluginspage="http://www.macromedia.com/go/getflashplayer">
            </embed>
          </object></div>
      </td><td><form action="muestraGrafica.jsp"><label>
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
</label>
  <label>
  <input name="Graficar" type="submit" id="Graficar" value="Graficar">
  </label></form>
  </td>
    </tr>
  </table>
</CENTER>
<%@include file="../operacion/base.jsp"%>
