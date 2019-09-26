<%@page contentType="text/html" import="sis.ejb.*,java.io.*,java.util.*,sis.obj.*" session="true" %>
<html>
<head>
<title>Ver Descripcion Traspado</title>
</head>
<body bgcolor="#ffffff">
<%
//Permite leer el blob o clob
int idBitacora = 0;

if(request.getParameter("idBitacora") != null){
	idBitacora = Integer.parseInt(request.getParameter("idBitacora"));
    int idGrupo = Integer.parseInt(request.getParameter("idGrupo"));

    ObjBitacoraDescripcion objDescripcion = new sis.ejb.AccesoEJB().inicializaEjbBitacoraDescripcion().traerInformacion(idBitacora,idGrupo,88);
    String descripcion = objDescripcion.getDescripcion();

%>
<table>
    <tr><td><%=descripcion%></td></tr>
</table>
<%}%>
</body>
</html>