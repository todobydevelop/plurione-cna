<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@include file="../operacion/menu.jsp"%>
<%
ObjAportacionesBeneficiario oab = new ObjAportacionesBeneficiario();
oab.nombre = request.getParameter("nombre");
oab.patrimonial = Double.parseDouble(request.getParameter("patrimonial"));
oab.ordinaria = Double.parseDouble(request.getParameter("ordinaria"));
oab.universitaria = Double.parseDouble(request.getParameter("universitaria"));
oab.extraordinaria = Double.parseDouble(request.getParameter("extraordinaria"));
oab.descripcion = request.getParameter("parentesco");

int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));

  	Hashtable parametros 			=	new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
    Hashtable parametrosEtiquetas = null;
    if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
        parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());
    }
%>
<script src="../popcalendar.js" type="" ></script>
<CENTER>
	<BR>
	<BR>
	<form action="modificarBeneficiariosAportacionesConfirmado.jsp" name="modificarBeneficiariosAportaciones">
	<TABLE width="80%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">				&nbsp;&nbsp;
				<B>BENEFICIARIOS POR TIPO DE APORTACION</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<CENTER>
				<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
					<TR BGCOLOR="#0089CF" CLASS="Subseccion">
						<TH rowspan="2">NOMBRE</TH>
						<TH colspan="4">APORTACION </TH>
						<TH rowspan="2">PARENTESCO</TH>
					</TR>
					<TR BGCOLOR="#0089CF" CLASS="Subseccion">
						<TH><%=(String)(parametrosEtiquetas.get("1001"))%></TH>
						<TH><%=(String)(parametrosEtiquetas.get("1002"))%></TH>
						<TH><%=(String)(parametrosEtiquetas.get("1003"))%></TH>
						<TH><%=(String)(parametrosEtiquetas.get("1026"))%></TH>
					</TR>
					<TR BGCOLOR="#EAF4FF" class="lista">
					<input type="hidden" name="idParticipante" value="<%=idParticipante%>">
					<input type="hidden" name="nombreAnterior" value="<%=oab.nombre%>"/>
						<TH><input type="text" name="nombre" value="<%=oab.nombre%>"/></TH>
						<TH><input type="text" name="patrimonial" value="<%=oab.patrimonial%>"/>%</TH>
						<TH><input type="text" name="ordinaria" value="<%=oab.ordinaria%>"/>%</TH>
						<TH><input type="text" name="universitaria" value="<%=oab.universitaria%>"/>%</TH>
						<TH><input type="text" name="extraordinaria" value="<%=oab.extraordinaria%>"/>%</TH>
						<TH><input type="text" name="parentesco" value="<%=oab.descripcion%>"/></TH>
					</TR>
					<TR>
					<TH colspan="6" align="center">
					<A HREF="javascript:document.modificarBeneficiariosAportaciones.submit();"><img src="../imagenes/botonModificar.gif" border="0" alt=""/></A>
					&nbsp;&nbsp;&nbsp;&nbsp;
					<A HREF="listaBeneficiariosAportaciones.jsp?idParticipante=<%= idParticipante %>"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
					</TH>
					</TR>
				</TABLE>
				</CENTER>
				<BR>
			</TD>
		</TR>
	</TABLE>
	</form>
</CENTER>
<%@include file="../operacion/base.jsp"%>
