<%@ page contentType="text/html; charset=iso-8859-1" language="java" import="java.sql.*" errorPage="" %>
<%@page import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../operacion/validaSession.jsp" %>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>Unificar Participante</title>
<link href="../general.css" rel="stylesheet" type="text/css">
<script>
function Habilita(){
document.all.div1.style.visibility="visible";
document.all.div2.style.visibility="visible";
document.all.letra.style.visibility="visible";
document.all.letra2.style.visibility="visible";
document.all.botonRvisar.style.visibility="visible";
}

</script>
</head>
<body>
<%
	Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
	ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
	String dirWeb 			  = texto.getString("dirWeb");
	String dirInterno 			= texto.getString("dirInterno");
	String plan=(String) session.getAttribute("plan");
	ArrayList arrayLetras=new ArrayList();
	arrayLetras.add(0,"A");
	arrayLetras.add(1,"A");
	session.setAttribute("arrayLetras",arrayLetras);
	String letra=request.getParameter("letra");
	String letra2=request.getParameter("letra2");
	ObjGrupo objGrupo = (ObjGrupo) session.getAttribute("ObjGrupo");
	Vector participantes=new Vector();
	Vector participantes2=new Vector();
	String combo=request.getParameter("buscar");
	int num_Participantes_lista1=0;
	int num_Participantes_lista2=0;
	String habilita=request.getParameter("habilta");
if(combo!=null){
	if(combo.equals("1")){//si es por nombre
	if(letra==null){
		participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesActivosDeUnGrupoPorLetra(objGrupo.getIdGrupo(), plan,"A");
	}else{
		participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesActivosDeUnGrupoPorLetra(objGrupo.getIdGrupo(), plan,letra.trim().toUpperCase());
		arrayLetras.add(0,letra);
	}
	if(letra2==null){
		participantes2 = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesActivosDeUnGrupoPorLetra(objGrupo.getIdGrupo(), plan,"A");
	}else{
		participantes2 = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesActivosDeUnGrupoPorLetra(objGrupo.getIdGrupo(), plan,letra2.trim().toUpperCase());
		arrayLetras.add(1,letra2);
	}
	session.setAttribute("arrayLetras",arrayLetras);
   }else if(combo.equals("2")){//si es por clave
	if(letra==null){
		participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesActivosDeUnGrupoPorClave(objGrupo.getIdGrupo(), plan,"A");
	}else{
		participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesActivosDeUnGrupoPorClave(objGrupo.getIdGrupo(), plan,letra.trim().toUpperCase());
		arrayLetras.add(0,letra);
	}
	if(letra2==null){
		participantes2 = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesActivosDeUnGrupoPorClave(objGrupo.getIdGrupo(), plan,"A");
	}else{
		participantes2 = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesActivosDeUnGrupoPorClave(objGrupo.getIdGrupo(), plan,letra2.trim().toUpperCase());
		arrayLetras.add(1,letra2);
	}
	session.setAttribute("arrayLetras",arrayLetras);
   }
}

String validacionID = "false";
if(null != request.getParameter("validacionID")){
    validacionID = request.getParameter("validacionID");
}
%>
<div align="center">
<table width="100%" height="1">
<tr>
<td>
<IMG src="../imagenes/logos/plecaSuperior.gif" width="770" height="38" >
</td>
</tr>
<TR>
		<TD width="18%"><IMG src="<%=dirWeb+"logoPluri.gif"%>"  alt=""></TD>
		<TD class="Forma" width="25%">&nbsp;</TD>
		<TD width="13%">&nbsp;</TD>
</TR>
</table>

<table  border="0" width="1000">
  <tr>
  <td colspan="4" align="center"><strong><font size="3" face="Arial">Unificar Participante</font></strong></td>
  </tr>
   <tr>
    <td align="center" colspan="4">&nbsp;</td>
   </tr>
      <%
    if(validacionID.equals("true")){
    %>
    <tr>
        <td colspan="4" align="center" class="Nota">No se puede seleccionar al mismo participante - Verificar</td>
    </tr>
    <tr>
    <td align="center" colspan="4">&nbsp;</td>
   </tr>
    <%}%>
<form action="unificaParticipante.jsp" method="post" name="formabusqueda">
   <tr>
    <td align="left" class="lista">BUSCAR POR:
	<select name="buscar" onChange="Habilita()">
								<%
								    if(combo!=null){
										if(combo.equals("1")||combo.equals("0")){
											out.print("<option value='1'>Nombre</option>");
											out.print("<option value='2'>Clave</option>");
										}else if(combo.equals("2")){
											out.print("<option value='2'>Clave</option>");
											out.print("<option value='1'>Nombre</option>");
										}

									}else{
									out.print("<option value='0'>Seleccione una opción</option>");
									out.print("<option value='1'>Nombre</option>");
									out.print("<option value='2'>Clave</option>");
									}
								%>
	</select>	</td>
    <td align="center">&nbsp;</td>
    <td align="center">&nbsp;</td>
  </tr>
   <tr>
    <td align="center" colspan="4">&nbsp;</td>
   </tr>
   <tr>
    <td class="TitulosGris"><div id="div1" <%if(habilita==null){%>style="visibility:hidden" <%}%> >Datos participante #1</div></td>
	<td>&nbsp;</td>
    <td class="TitulosGris"><div id="div2" <%if(habilita==null){%>style="visibility:hidden" <%}%>>Datos participante #2</div></td>
   </tr>
  <tr><%
  			String paralbra1=(String)((ArrayList)session.getAttribute("arrayLetras")).get(0);
			String paralbra2=(String)((ArrayList)session.getAttribute("arrayLetras")).get(1);
  		%>
    <td><input type="text" name="letra"  size="78"  <%if(habilita==null){%>style="visibility:hidden" <%}%> value="<%if(!paralbra1.equals("A"))out.print(paralbra1);%>"/></td>
    <td width="37">&nbsp;</td>
    <td>
	<input type="text" name="letra2" size="60" <%if(habilita==null){%>style="visibility:hidden" <%}%> value="<%if(!paralbra2.equals("A"))out.print(paralbra2);%>"/>
	<input  type="image"  name="botonRvisar" <%if(habilita==null){%>style="visibility:hidden" <%}%> onClick="submit()"  src="../imagenes/botonRevisar.gif" />	</td>
 	<input  type="hidden" name="habilta" value="1"/>
  </tr>
</form>
  <tr>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
  </tr>
<form name="formsCheck" action="confirmarUnificaParticipante.jsp" method="post"/>
  <tr>
    <td valign="top">
	<table width="500" border="0">
					<TR>
						<%
						if(combo!=null){
									if(combo.equals("1")){%>
						<td BGCOLOR="#0089CF" CLASS="Subseccion" align="center" >#</td>
						<td BGCOLOR="#0089CF" CLASS="Subseccion" >&nbsp;</td>
						<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Nombre Participante</TD>
						<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Clave</TD>
						<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Rfc</TD>
									<%}else if(combo.equals("2")){%>
						<td BGCOLOR="#0089CF" CLASS="Subseccion" align="center" >#</td>
						<td BGCOLOR="#0089CF" CLASS="Subseccion" >&nbsp;</td>
						<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Clave</TD>
						<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Nombre Participante</TD>
						<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Rfc</TD>

						<%}}%>
				   </TR>
					<%
					  for (int i = 0; i < participantes.size(); i++) {
					    ObjParticipante objParticipante = new ObjParticipante();
					    objParticipante = (ObjParticipante) (participantes.elementAt(i));
						num_Participantes_lista1=i+1;
					%>
						<TR >
							<td height="26" BGCOLOR="#EAF4FF" class="lista"><%=i+1%></td>
							<TD BGCOLOR="#EAF4FF">
								<input type=radio name='check1' value='<%=objParticipante.getIdParticipante()%>' <%if(i==0){%>
								checked="checked"
									<%}%> >							</TD>
							<%
								if(combo!=null){
										if(combo.equals("1")){%>
										<TD BGCOLOR="#EAF4FF" class="lista">
											<%=objParticipante.getNombre()%>										</TD>
										<TD BGCOLOR="#EAF4FF" class="lista">
											<%=objParticipante.getClave()%>										</TD>
										<TD BGCOLOR="#EAF4FF" class="lista" >
											<%=objParticipante.getRfc()%>										</TD>
								<%}else if(combo.equals("2")){%>
										<TD BGCOLOR="#EAF4FF" class="lista">
											<%=objParticipante.getClave()%>										</TD>
										<TD BGCOLOR="#EAF4FF" class="lista">
											<%=objParticipante.getNombre()%>										</TD>
										<TD BGCOLOR="#EAF4FF" class="lista" >
											<%=objParticipante.getRfc()%>										</TD>
								<%}}%>
						</TR>
					<%}%>
		</table>	</td>
    <td>&nbsp;</td>
    <td valign="top">
	<table width="500" border="0">
					<TR>
						<%
						if(combo!=null){
									if(combo.equals("1")){%>
						<td BGCOLOR="#0089CF" CLASS="Subseccion" align="center" >#</td>
						<td BGCOLOR="#0089CF" CLASS="Subseccion" >&nbsp;</td>
						<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Nombre Participante</TD>
						<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Clave</TD>
						<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Rfc</TD>
									<%}else if(combo.equals("2")){%>
						<td BGCOLOR="#0089CF" CLASS="Subseccion" align="center" >#</td>
						<td BGCOLOR="#0089CF" CLASS="Subseccion" >&nbsp;</td>
						<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Clave</TD>
						<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Nombre Participante</TD>
						<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Rfc</TD>

						<%}}%>
				   </TR>
				   <%
					  for (int i = 0; i < participantes2.size(); i++) {
					    ObjParticipante objParticipante = new ObjParticipante();
					    objParticipante = (ObjParticipante) (participantes2.elementAt(i));
						num_Participantes_lista2=i+1;
					%>
						<TR >
							<td height="26" BGCOLOR="#EAF4FF" class="lista"><%=i+1%></td>
							<TD BGCOLOR="#EAF4FF" class="lista">
								<input type=radio name='check2' value='<%=objParticipante.getIdParticipante()%>' <%if(i==0){%>
								checked="checked"
									<%}%>>							</TD>
							<%
								if(combo!=null){
										if(combo.equals("1")){%>
										<TD BGCOLOR="#EAF4FF" class="lista">
											<%=objParticipante.getNombre()%>										</TD>
										<TD BGCOLOR="#EAF4FF" class="lista">
											<%=objParticipante.getClave()%>										</TD>
										<TD BGCOLOR="#EAF4FF" class="lista" >
											<%=objParticipante.getRfc()%>										</TD>
								<%}else if(combo.equals("2")){%>
										<TD BGCOLOR="#EAF4FF" class="lista">
											<%=objParticipante.getClave()%>										</TD>
										<TD BGCOLOR="#EAF4FF" class="lista">
											<%=objParticipante.getNombre()%>										</TD>
										<TD BGCOLOR="#EAF4FF" class="lista" >
											<%=objParticipante.getRfc()%>										</TD>
								<%}}%>
						</TR>
					<%}%>
		</table>	</td>
  </tr>
  <tr>
  <td>&nbsp;</td>
  <td>
  <%if(combo!=null){
		  if(combo.equals("1")&&num_Participantes_lista1>0&&num_Participantes_lista2>0){ %>
  		<input  type="image" onClick="submit()"  src="../imagenes/botonAplicar.gif" />
	<%}else if(combo.equals("2")&&num_Participantes_lista1>0&&num_Participantes_lista2>0){%>
	    <input  type="image" onClick="submit()"  src="../imagenes/botonAplicar.gif" />
  <%}}%>  </td>
  <td>&nbsp;</td>
  </tr>
  </form>
</table>
</div>
</body>
</html>
