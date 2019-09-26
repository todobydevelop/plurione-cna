<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true"%>


<%
  if((ObjGrupo)session.getAttribute("ObjGrupo")!=null)
  {

  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4") )
             {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2"))
              {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
  }  else
  request.setAttribute("swf","../operacion/centroVacio.swf");

%>
<%String txtEnc="";
if(((String) session.getAttribute("plan")).equals("1")) txtEnc="FONDO DE AHORRO";
else if(((String) session.getAttribute("plan")).equals("3")) txtEnc="CAJA DE AHORRO";
%>
<%@include file="../operacion/menu.jsp"%>

<%if (objGrupo == null) {%>
<BR>
<BR>
<CENTER>
	<TABLE width="60%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">				&nbsp;&nbsp;
				<B>OPERACION <%=txtEnc%></B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<CENTER>
					<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
						<!--
						  <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionAportaciones/aportacionFA.jsp">Aportar</A></TD></TR>
						  <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionIntereses/menuIntereses.jsp">Calcular Intereses</A></TD></TR>
						  <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionPrestamos/menuPrestamos.jsp">Pr&eacute;stamos</A></TD></TR>
						  <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionPrepagos/menuPrepagos.jsp">Prepagos</A></TD></TR>
						  <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionLiquidaciones/liquidacion.jsp">Liquidación de Participantes</A></TD></TR>
						  <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionLiquidaciones/liquidacionesEnTransito.jsp">Movimientos en Tránsito</A></TD></TR>
						  <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionCambios/listaParticipantesDatosPersonales.jsp">Datos de Participantes</A></TD></TR>
						  <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionCambios/listaParticipantesCambioEnCorporativo.jsp">Cambios entre Empresas</A></TD></TR>
						-->
						<TR>
							<TD CLASS="instruccion" BGCOLOR="#C9E0ED">No ha escogido un cliente</TD>
						</TR>
					</TABLE>
				</CENTER>
			<%}			%>
				<BR>
			</TD>
		</TR>
	</TABLE>
</CENTER>
<%@include file="../operacion/base.jsp"%>
