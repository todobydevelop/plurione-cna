<%@ page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%@ include file="../operacion/validaSession.jsp" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp"%>
<%
long hi=new Date().getTime();
NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
DecimalFormat df = (DecimalFormat) nf;
df.applyPattern("$###,###,###,##0.00");
double sumaCantidadesDepositadas = 0;
DigitoVerificador digitoVerificador = new DigitoVerificador();
Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
String contrato = "0";
contrato += digitoVerificador.completaReferencia((String)parametros.get("7"));
Hashtable resultados = new sis.ejb.AccesoEJB().inicializaEjbFahoAportacionExtr().obtenerFahoAportacionExtrs(contrato,objGrupo.getIdGrupo(),parametros,(String) session.getAttribute("plan"));
Vector listaIdentificados = (Vector) resultados.get("listaIdentificados");
long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(),plan);
%>
<script src="../popcalendar.js" type="" ></script>
<BR><BR>
<CENTER>
<TABLE width="73%" BGCOLOR="#0089CF">
<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DEPOSITOS REFERENCIADOS IDENTIFICADOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<form name="listaDepositosIdentificados" action="aplicaDepositosIdentificados.jsp">
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
			<TR>
			<TD CLASS="campo" >Fecha Aportaci&oacute;n:</TD>
					<TD >
						<INPUT size="20" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaUltimoCalculoLong))%>" name="fechaAportacion">
						<SCRIPT type=""> <!--
						if (!document.layers) {
							document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, listaDepositosIdentificados.fechaAportacion,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}//-->
						</SCRIPT>
					</TD>
			</TR>
			<TR>
				<TD width="10%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Aplicar</TD>
				<TD width="10%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Fecha de Operacion</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Fecha de Liquidacion</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Nombre</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Contrato</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Clave Participante</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Importe Aportacion</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Folio Orden</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Id Referencia</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Nombre Caj&oacute;n</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Observaciones</TD>
				<input type="hidden" name="numeroDeTransacciones" value="<%=listaIdentificados.size()%>">
			</TR>
			<%for (int i=0; i<listaIdentificados.size(); i++){
					ObjFahoAportacionExtr objFahoAportacionExtr = new ObjFahoAportacionExtr();
					objFahoAportacionExtr = (ObjFahoAportacionExtr)listaIdentificados.elementAt(i);
					boolean v= new sis.ejb.AccesoEJB().inicializaEjbMovimientos().existenMovimientos(objFahoAportacionExtr.getCuenta(),1026);
					String color="#C9E0ED";
					String mensaje = "-";
					double salario=0;
					double minimoInicial=Double.parseDouble((String)parametros.get("113"));
					double maximopctj=salario*Double.parseDouble((String)parametros.get("114"))/100;
					double maximo=Double.parseDouble((String)parametros.get("115"));
					double minimopctj=salario*Double.parseDouble((String)parametros.get("116"))/100;
					double minimo=Double.parseDouble((String)parametros.get("117"));

					if(!v) {
						if(objFahoAportacionExtr.getImpAportacion()<minimoInicial){
							color="FF9933";
							mensaje = "Debe tener un monto inicial mayor de $"+minimoInicial;
						}
					}
					else {
						if(salario!=0){
							if(objFahoAportacionExtr.getImpAportacion()>maximopctj) {
								color="FF9933";
								mensaje = "Se excede el Máximo para Aportaciones Extraordinarias ("+parametros.get("114")+"% del Salario)";
							}
							if(objFahoAportacionExtr.getImpAportacion()<minimopctj) {
								color="FF9933";
								mensaje = "Se está bajo el Mínimo para Aportaciones Extraordinarias ("+parametros.get("116")+"% del Salario)";
							}
						}
						if(objFahoAportacionExtr.getImpAportacion()>maximo) {
							color="FF9933";
							mensaje = "Se excede el Máximo para Aportaciones Extraordinarias ($"+parametros.get("115")+" Monto)";
						}
						if(objFahoAportacionExtr.getImpAportacion()<minimo) {
							color="FF9933";
							mensaje = "Se está bajo el Mínimo para Aportaciones Extraordinarias ($"+parametros.get("117")+" Monto)";
						}
					}
			%>
			<TR>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><input type="checkbox" name="lista<%=i%>"></TD>
				<input type="hidden" name="monto<%=i%>" value="<%=objFahoAportacionExtr.getImpAportacion()%>">
				<input type="hidden" name="idCuenta<%=i%>" value="<%=objFahoAportacionExtr.getCuenta()%>">
				<input type="hidden" name="transaccion<%=i%>" value="<%=objFahoAportacionExtr.getIdTransaccion()%>">
				<TD BGCOLOR="<%=color%>" CLASS="lista" align="center"><%=objFahoAportacionExtr.getFOperacion()%></TD>
				<TD BGCOLOR="<%=color%>" CLASS="lista" align="center"><%=objFahoAportacionExtr.getFLiquidacion()%></TD>
				<TD BGCOLOR="<%=color%>" CLASS="lista" align="center"><%=objFahoAportacionExtr.getNombre()%></TD>
				<TD BGCOLOR="<%=color%>" CLASS="lista" align="center"><%=objFahoAportacionExtr.getTxReferencia1()%></TD>
				<TD BGCOLOR="<%=color%>" CLASS="lista" align="center"><%=objFahoAportacionExtr.getTxReferencia2()%></TD>
				<TD BGCOLOR="<%=color%>" CLASS="lista" align="center"><%=df.format(objFahoAportacionExtr.getImpAportacion())%></TD>
				<TD BGCOLOR="<%=color%>" CLASS="lista" align="center"><%=objFahoAportacionExtr.getFolioOrden()%></TD>
				<TD BGCOLOR="<%=color%>" CLASS="lista" align="center"><%=objFahoAportacionExtr.getIdReferencia()%></TD>
				<TD BGCOLOR="<%=color%>" CLASS="lista" align="center"><%=objFahoAportacionExtr.getNomCajon()%></TD>
				<TD BGCOLOR="<%=color%>" CLASS="lista" align="center"><%=mensaje%></TD>
			</TR>
			<%}%>
			</TABLE>
			<a href="#" onClick="submit()"><img src="../imagenes/botonAplicar.gif" border="0" alt=""/></a>
			&nbsp;&nbsp;
			<A HREF="listaTipoDepositos.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
			</form>
			<CENTER>
			<div align="center">
</TD>
	</TR>
</TABLE>
</CENTER>
<%
long hf=new Date().getTime();
//sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),47,1,-999, hf,sumaCantidadesDepositadas,"",hi,hi,plan);
%>
<%@ include file="../operacion/base.jsp" %>
