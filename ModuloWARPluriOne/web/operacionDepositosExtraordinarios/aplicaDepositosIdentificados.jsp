<%@ page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp"%>
<%

long hi=new Date().getTime();
double monto = 0.0;
int idCuenta = 0;
int numeroDeTransacciones = Integer.parseInt(request.getParameter("numeroDeTransacciones"));
int cuenta = 0;
Vector aplicaDeposito = new Vector();

Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

long fechaAportacion = (HerramientasFecha.convierteCadenaADate(request.getParameter("fechaAportacion"))).getTime();
int contadorRegistros = 0, cont2 = 0;
for(int i=0;i<numeroDeTransacciones;i++){
	String valida = (String)request.getParameter("lista"+i);
	if(valida!=null){
		contadorRegistros++;
	}
}

long [] faho_aportacion_extr = new long [contadorRegistros];
int registros=0;

for(int i=0;i<numeroDeTransacciones;i++){
	String valida = (String)request.getParameter("lista"+i);
	if(valida!=null){
		registros++;
		ObjMovimiento objMovimiento = new ObjMovimiento();
		objMovimiento.setFecha(fechaAportacion);
		objMovimiento.setTipo(1026);
		objMovimiento.setIdCuenta(Integer.parseInt(request.getParameter("idCuenta"+i)));
		objMovimiento.setMonto(Double.parseDouble(request.getParameter("monto"+i)));
		aplicaDeposito.addElement(objMovimiento);

		faho_aportacion_extr[cont2] = Long.parseLong(request.getParameter("transaccion"+i));
		cont2++;
	}
}

	new sis.ejb.AccesoEJB().inicializaEjbAportacion().insertaAportacionesExtraordinarias(aplicaDeposito,parametros);
	new sis.ejb.AccesoEJB().inicializaEjbFahoAportacionExtr().actualizaEstadoAportacionesExtraordinarias(faho_aportacion_extr,fechaAportacion,parametros);

if (registros!=0) {
%>

<BR><BR>
	<CENTER>
		<TABLE width="73%">
			<TR BGCOLOR="#0089CF"><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DEPOSITOS REFERENCIADOS IDENTIFICADOS</B></TD></TR>
			<TR>
				<TD class="Titulos" align="center">Los movimientos se ingresaron correctamente.</TD>
			</TR>
		</TABLE>
	</CENTER><%}else{%>
<jsp:forward page="../operacionDepositosExtraordinarios/listaDepositosIdentificados.jsp?idTipoCuenta=2"></jsp:forward>}
<%}%>
<%@ include file="../operacion/base.jsp" %>
