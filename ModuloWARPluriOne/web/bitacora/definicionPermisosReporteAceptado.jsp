<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>
<%
ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
if(objUsuario != null){
String descripcion="";

Map tipos = new sis.neg.NegBitacora().obtenerTiposMovimiento();
Set llavesTipo = tipos.keySet();
java.util.Iterator i = llavesTipo.iterator();
Vector permisos = new Vector();
while (i.hasNext()){
  Integer id = (Integer) i.next();
  if(request.getParameter("1"+id.intValue()) != null){
    String [] checks = new String[]{"1",""+id.intValue()};
    permisos.addElement(checks);
  }
  if(request.getParameter("2"+id.intValue()) != null){
    String [] checks = new String[]{"2",""+id.intValue()};
    permisos.addElement(checks);
  }
  if(request.getParameter("5"+id.intValue()) != null){
    String [] checks = new String[]{"5",""+id.intValue()};
    permisos.addElement(checks);
  }
}

	new sis.ejb.AccesoEJB().inicializaEjbPermisos().insertaPermisosGrupo(permisos);
	sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),26,1,-999, new Date().getTime(),-999,descripcion, new Date().getTime(), new Date().getTime(),"SP");
%>

<jsp:forward page="../bitacora/bitacora.jsp"></jsp:forward>

<%}else{%>
<jsp:forward page="../operacion/definicionPermisosReporte.jsp"></jsp:forward>
<%}%>
