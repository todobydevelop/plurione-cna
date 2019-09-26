<%@ page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp"%>
<%
long hi=new Date().getTime();
Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
int numeroDeTransacciones = Integer.parseInt((String)request.getParameter("numeroDeTransacciones"));
Vector participantesNoIdentificados = new Vector();//EGA

int contadorRegistros = 0, cont2 = 0;
for(int i=0;i<numeroDeTransacciones;i++){
	String valida = (String)request.getParameter("lista"+i);
	if(valida!=null){
		contadorRegistros++;
	}
}
long [] faho_aportacion_extr = new long [contadorRegistros];
for(int i=0;i<numeroDeTransacciones;i++) {


 //   System.out.println("A: " + (String)request.getParameter("monto"+i));

//    int transaccion = Integer.parseInt(request.getParameter("transaccion"+i));
	//faho_aportacion_extr[cont2] = Long.parseLong(request.getParameter("transaccion"+i));
    String valida = (String)request.getParameter("lista"+i);

	if(valida!=null) {
		int cuenta = Integer.parseInt((String)request.getParameter("participantes"+i));
		int cuentaVirutal = Integer.parseInt((String)request.getParameter("cuentaVirutal"+i));
		long fechaAportacion = (HerramientasFecha.convierteCadenaADate(request.getParameter("fechaAportacion"+i))).getTime();
		double monto = Double.parseDouble((String)request.getParameter("monto"+i));
		double intereses = Double.parseDouble((String)request.getParameter("intereses"+i));

        new sis.ejb.AccesoEJB().inicializaEjbMovimientos().traspasaCuentaVirtualCuentaParticipante(cuentaVirutal, cuenta, monto, intereses, fechaAportacion);
    }
}

//new sis.ejb.AccesoEJB().inicializaEjbAportacion().aportarParticipanteNoIdentificado(participantesNoIdentificados, objGrupo.getIdGrupo(), plan);
%>

<BR><BR>
<CENTER>
<TABLE width="73%" BGCOLOR="#0089CF">
  <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DEPOSITOS REFERENCIADOS NO IDENTIFICADOS</B></TD></TR>
  <TD BGCOLOR="#FFFFFF">
	<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
      <TR>
		<TD class="Titulos" align="center">Los movimientos se ingresaron correctamente.</TD>
      </TR>
    </TABLE>
</TABLE>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
