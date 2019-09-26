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
for(int i=0;i<numeroDeTransacciones;i++)
{
    long fechaAportacion = (HerramientasFecha.convierteCadenaADate(request.getParameter("fechaAportacion"+i))).getTime();
    int cuenta = Integer.parseInt((String)request.getParameter("participantes"+i));
	double monto = Double.parseDouble(request.getParameter("monto"+i));
    int transaccion = Integer.parseInt(request.getParameter("transaccion"+i));
	//faho_aportacion_extr[cont2] = Long.parseLong(request.getParameter("transaccion"+i));
    String valida = (String)request.getParameter("lista"+i);
	if(valida!=null) {
		faho_aportacion_extr[cont2] = Long.parseLong(request.getParameter("transaccion"+i));
		cont2++;
        if(cuenta==0){
          ObjParticipante objParticipante = new ObjParticipante();
          objParticipante.setNombre("No identificado");
          objParticipante.setRfc("No identificado");
          objParticipante.setFechaIngreso(fechaAportacion);
          objParticipante.setSalarioBruto(monto);//Es puente para pasar el monto, no es salario bruto
          participantesNoIdentificados.add(objParticipante);
        }else{
          new sis.ejb.AccesoEJB().inicializaEjbMovimientos().insertaMovimiento(fechaAportacion, cuenta, 1026, monto, 0);
        }
        new sis.ejb.AccesoEJB().inicializaEjbFahoAportacionExtr().actualizaEstadoAportacionesExtraordinarias(transaccion, fechaAportacion, parametros);
    }
}
new sis.ejb.AccesoEJB().inicializaEjbAportacion().aportarParticipanteNoIdentificado(participantesNoIdentificados, objGrupo.getIdGrupo(), plan);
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
