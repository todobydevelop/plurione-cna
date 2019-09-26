<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
String tasa = request.getParameter("tasa");
String fechaFin = request.getParameter("fechaFin");
String solicitante = request.getParameter("solicitante");
ObjGrupo grupo = null;
int idGrupo = 0;
String plan=(String) session.getAttribute("plan");
String empresa="";
if((session.getAttribute("ObjGrupo"))!=null){
  grupo = (ObjGrupo) session.getAttribute("ObjGrupo");
}else{
  idGrupo = Integer.parseInt((String)request.getParameter("idGrupo"));
  grupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(idGrupo);
}
if((session.getAttribute("plan"))!=null){
  plan = (String) session.getAttribute("plan");
}else{
  plan = request.getParameter("plan");
}
//System.out.print(grupo.getNombre());
//System.out.print(plan);
%>

<html xmlns="http://www.w3.org/1999/xhtml" xml:lang="es" lang="es">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>calculadoraDePrestamos</title>
</head>
<body bgcolor="#ffffff">
<!--URL utilizadas en la película-->
<!--Texto utilizado en la película-->
<!--
<p align="right"></p>
<p align="right"></p>
<p align="right"></p>
<p align="right"></p>
<p align="right"></p>
<p align="right"></p>
<p align="center"></p>
<p align="center"></p>
<p align="center"></p>
<p align="center"></p>
<p align="center"></p>
<p align="center"></p>
<p align="center"></p>
<p align="center"></p>
<p align="center"></p>
<p align="left"><font face="Trebuchet MS" size="11" color="#000000" letterSpacing="0.000000" kerning="0"><b>Semanas</b></font></p>
<p align="center"><font face="Trebuchet MS" size="11" color="#000000" letterSpacing="0.000000" kerning="0"><b>Saldo</b></font></p>
-->
<!-- saved from url=(0013)about:internet -->

<object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=8,0,0,0" width="800" height="2880" id="calculadoraDePrestamos" align="top" border="0">
<param name="allowScriptAccess" value="sameDomain" />
<param name="movie" value="calculadoraDePrestamosGeneral.swf?tasa=<%=tasa+"&fechaFin="+fechaFin+"&solicitante="+solicitante+"&empresa="+grupo.getNombre()+"&plan="+plan%>" /><param name="quality" value="high" /><param name="salign" value="t" /><param name="bgcolor" value="#ffffff" /><embed src="calculadoraDePrestamosGeneral.swf?tasa=<%=tasa+"&fechaFin="+fechaFin+"&empresa="+grupo.getNombre()%>" quality="high" bgcolor="#ffffff" width="800" height="2880" name="calculadoraDePrestamos" align="top" allowScriptAccess="sameDomain" type="application/x-shockwave-flash" pluginspage="http://www.macromedia.com/go/getflashplayer"/>
</object>
</body>
</html>
