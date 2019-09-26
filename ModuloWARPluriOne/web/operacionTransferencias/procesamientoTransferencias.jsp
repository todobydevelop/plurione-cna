<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*, java.text.*" session="true" %>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

    Hashtable parametrosEtiquetas = null;
    if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
        parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());
    }

    NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");
	long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(),plan);
	Hashtable ht= new sis.ejb.AccesoEJB().inicializaEjbTipoMovimientos().obtenTiposMovimiento((String) session.getAttribute("plan"));
	HerramientasFecha herramientasFecha = new HerramientasFecha();
	String lista[] = request.getParameterValues("lista");
	double totalSaldo = 0.0, totalSaldoSinIntereses = 0.0;

	Vector v = new sis.ejb.AccesoEJB().inicializaEjbTipoMovimientos().obtenTiposMovimientos((String) session.getAttribute("plan"));

	if(lista==null){
%>
<jsp:forward page="../operacionTransferencias/listaPerticipantesTransferencias.jsp"></jsp:forward>
<%}else{
ObjParticipante objParticipante = new ObjParticipante();
objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(Integer.parseInt(lista[0]));
int idCuenta=-1;
idCuenta=new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(objParticipante.getIdParticipante(),plan);
ObjSaldosMovimientosFA ofa = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenTotalesParticipante(idCuenta);

                String tipoArchivoAportacion = (String)parametros.get("59");
                if(((String) session.getAttribute("plan")).equals("3") & tipoArchivoAportacion.equals("3")){

//1001 Aportación de la Empresa (Patrimoniales)
//1002 Aportación del Empleado (Ordinarias)
//1003 Aportación Voluntaria (Universitarias)
//1026 Aportacion ExtraOrdinaria
//1004 Interés de la Aportación de la Empresa (Patrimoniales)
//1005 Interés de la Aportación del Empleado (Ordinarias)
//1006 Interés de la Aportación Voluntaria (Universitarias)
//1027 Interes Aportacion Extraordinaria
%>
<script src="../popcalendar.js"></script>
<BR><BR>
<CENTER>
<form name="listaTransferencias" method="post" action="../operacionTransferencias/confirmaListaParticipantesTransferencias.jsp">
<input type="hidden" name="idCuenta" value="<%=idCuenta%>">
<input type="hidden" name="idParticipante" value="<%=Integer.parseInt(lista[0])%>">
<input type="hidden" name="nombreParticipante" value="<%=objParticipante.getNombre()%>">
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Transferencias de <%=objParticipante.getNombre()%> (cta. <%= idCuenta%>)</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR>
					<TD CLASS="campo" BGCOLOR="#FFFFFF">Fecha Liquidacion:</TD>
				</TR>
				<TR>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha</TD>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo Transferencia</TD>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo Movimiento Origen</TD>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo Movimiento Destino</TD>
				</TR>
				<TR>
					<TD BGCOLOR="#C9E0ED">
						<INPUT size="20" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaUltimoCalculoLong))%>" name="fecha">
						<SCRIPT> <!--
						if (!document.layers) {
						  document.write("	<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, listaTransferencias.fecha,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}//-->
						</SCRIPT>
					</TD>
					<TD BGCOLOR="#C9E0ED" CLASS="Subseccion" align="center">
					<select name="tipoTransferencia">
						<option value="1" selected>Trasladar el historico del tipo de movimiento</option>
						<option value="2">Trasladar el acumulado del tipo de movimiento a la fecha seleccionada</option>
					</select></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="Subseccion" align="center">
					<select name="tipoMovimientoOrigen">
					<%
					if(!(((String) session.getAttribute("plan")).equals("3") & ((String)parametros.get("59")).equals("3"))){

						for(int i=0;i<v.size();i++){
							ObjTipoMovimiento otm=(ObjTipoMovimiento)(ht.get((String)(v.elementAt(i))));%>
							<option value="<%=otm.getIdTipoMovimiento()%>" selected><%=otm.getTipoMovimiento()%></option>
							<%}
						} else {%>
							<option value="1001" selected>Aportación <%=(String)parametrosEtiquetas.get("1001")%></option>
							<option value="1002">Aportación <%=(String)parametrosEtiquetas.get("1002")%></option>
							<option value="1003">Aportación <%=(String)parametrosEtiquetas.get("1003")%></option>
							<option value="1026">Aportación <%=(String)parametrosEtiquetas.get("1026")%></option>
							<option value="1004">Interés de Aportación <%=(String)parametrosEtiquetas.get("1001")%></option>
							<option value="1005">Interés de Aportación <%=(String)parametrosEtiquetas.get("1002")%></option>
							<option value="1006">Interés de Aportación <%=(String)parametrosEtiquetas.get("1003")%></option>
							<option value="1027">Interés de Aportación <%=(String)parametrosEtiquetas.get("1026")%></option>
						<%}%>
					</select>
					</TD>
					<TD BGCOLOR="#C9E0ED" CLASS="Subseccion" align="center">
					<select name="tipoMovimientoDestino">
					<%
					if(!(((String) session.getAttribute("plan")).equals("3") & ((String)parametros.get("59")).equals("3"))){
						for(int i=0;i<v.size();i++){
							ObjTipoMovimiento otm=(ObjTipoMovimiento)(ht.get((String)(v.elementAt(i))));%>
							<option value="<%=otm.getIdTipoMovimiento()%>" selected><%=otm.getTipoMovimiento()%></option>
							<%}
						} else {%>
							<option value="1001" selected>Aportación <%=(String)parametrosEtiquetas.get("1001")%></option>
							<option value="1002">Aportación <%=(String)parametrosEtiquetas.get("1002")%></option>
							<option value="1003">Aportación <%=(String)parametrosEtiquetas.get("1003")%></option>
							<option value="1026">Aportación <%=(String)parametrosEtiquetas.get("1026")%></option>
							<option value="1004">Interés de Aportación <%=(String)parametrosEtiquetas.get("1001")%></option>
							<option value="1005">Interés de Aportación <%=(String)parametrosEtiquetas.get("1002")%></option>
							<option value="1006">Interés de Aportación <%=(String)parametrosEtiquetas.get("1003")%></option>
							<option value="1027">Interés de Aportación <%=(String)parametrosEtiquetas.get("1026")%></option>
						<%}%>
					</select>
					</TD>
				</TR>
			</TABLE>
			<a href="#" onClick="submit()"><img src="../imagenes/botonAplicar.gif" border="0" alt=""/></a>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>
<%}}%>
<%@ include file="../operacion/base.jsp" %>
