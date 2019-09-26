<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
int tipoOrigen = Integer.parseInt(request.getParameter("tipoOrigen")) * 10;//Para que se facilite el identificar la combinación origen-destino que se usa
int tipoDestino = Integer.parseInt(request.getParameter("tipoDestino"));

int origen = Integer.parseInt(request.getParameter("origen"));
int destino = Integer.parseInt(request.getParameter("destino"));

int movimientoOrigen = Integer.parseInt(request.getParameter("movimientoOrigen"));
int movimientoDestino = Integer.parseInt(request.getParameter("movimientoDestino"));

boolean incluirOrigen = request.getParameter("incluirOrigen")!=null;
boolean incluirDestino = request.getParameter("incluirDestino")!=null;

long fecha = HerramientasFecha.convierteCadenaADate(request.getParameter("fechaTransferencia")).getTime();

double monto = Double.parseDouble(request.getParameter("monto"));

String mensaje = "";

long hi= new Date().getTime();

long inicioDia = HerramientasFecha.obtenInicioDia(new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(),plan));

String mensajePeligro = inicioDia==fecha?"":" OPERACION PELIGROSA ";

switch (tipoOrigen + tipoDestino)
{
	case 0://De participante a participante
		mensaje = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().transfiereDeParticipanteAParticipante(plan, origen, destino,movimientoOrigen,movimientoDestino, monto, fecha);
		break;

	case 1://De participante a todos los participantes
		mensaje = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().transfiereDeParticipanteATodosLosParticipantesActivos(destino, plan, origen,movimientoOrigen, movimientoDestino, monto, fecha, incluirOrigen);
		break;

	case 2://De participante a cuenta empresa
		mensaje = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().transfiereDeParticipanteACuentaEmpresa(destino,plan, origen, movimientoOrigen, movimientoDestino, monto,fecha, "");
		break;

	case 10://De todos los participantes a participante
		mensaje = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().transfiereDeTodosLosParticipantesAUnParticipante(origen, plan,destino, movimientoOrigen, movimientoDestino, monto, fecha, incluirDestino);
		break;

	case 11://De todos los participantes a todos los participantes
		mensaje = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().transfiereDeTodosLosParticipantesATodosLosParticipantes(origen,plan,movimientoOrigen, movimientoDestino, monto, fecha);
		break;

	case 12://De todos los participantes a cuenta empresa
		mensaje = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().transfiereDeTodosLosParticipantesACuentaEmpresa(origen, plan, movimientoOrigen, movimientoDestino, monto, fecha,"");
		break;

	case 20://De cuenta empresa a participante
		mensaje = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().transfiereDeCuentaEmpresaAParticipante(origen, plan, destino, movimientoOrigen,movimientoDestino, monto, "",fecha);
		break;

	case 21://De cuenta empresa a todos los participantes
		mensaje = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().transfiereDeCuentaEmpresaATodosLosParticipantes(origen,plan, movimientoOrigen, movimientoDestino, monto, fecha, "");
		break;

	case 22://De cuenta empresa a cuenta empresa
		mensaje = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().transfiereDeCuentaEmpresaACuentaEmpresa(origen,plan,movimientoOrigen,movimientoDestino, monto, "",fecha);
		break;
	}

	long hf= new Date().getTime();

	sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),100,1,objGrupo.getIdGrupo(),hf,monto,"[Transferencia"+mensajePeligro+"] " + monto,fecha,hi,plan); //Tipo mov. 100 Operacion. Transferencia de Movimientos


%>
<BR><BR>
<CENTER>
<FORM name="form1" method="post" action="../operacionTransferencias/seleccionaTiposMovimientos.jsp">
	<input type="hidden" name="tipoOrigen" value="<%= tipoOrigen %>"/>
	<input type="hidden" name="tipoDestino" value="<%= tipoDestino %>"/>
	<TABLE width="60%" BGCOLOR="#0089CF">
		<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>ORIGEN / DESTINO DE LA TRANSFERENCIA</B></TD></TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
					<CENTER>
						<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
							<tr>
								<td BGCOLOR="#0089CF" CLASS="Subseccion" align="center">
									<%= mensaje.equals("")?"La transferencia se ha realizado.":mensaje %>
								</td>
							</tr>
						</TABLE>

						<A HREF="menuTransferencias.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
						<CENTER>
							<BR>
</TD>
		</TR>
	</TABLE>
</FORM>
						</CENTER>
<%@ include file="../operacion/base.jsp" %>

