<%@page contentType="text/html; charset=iso-8859-1" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%

    long fechaAjuste = sis.neg.HerramientasFecha.convierteCadenaCortaALong((String)request.getParameter("fechaAjuste"));
    String fecha = request.getParameter("fecha");
    String idParticipante = request.getParameter("idParticipante");
    String tipo = request.getParameter("tipo");
    String monto = request.getParameter("monto");
    //Pasar los movimientos de intereses de Préstamo y el prepago a estadoDeRegistro = 4 para tener el historico

    //System.out.println("idParticipante: " + Integer.parseInt(idParticipante));
    //System.out.println("tipo: " + Integer.parseInt(tipo));
    //System.out.println("monto: " + Double.parseDouble(monto));
    //System.out.println("fecha: " + fecha);

    Vector resultadoFechas = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().guardarHistoricoAjusteRetroactivos(Integer.parseInt(idParticipante),Integer.parseInt(tipo),Double.parseDouble(monto),Long.parseLong(fecha),fechaAjuste, objGrupo.getIdGrupo());

    //System.out.println("resultadoFechas: " + resultadoFechas.size());
    //Recalcular los intereses de préstamo en las fechas correspondientes
    new sis.ejb.AccesoEJB().inicializaEjbIntereses().recalcularInteresesParticipante(Integer.parseInt(idParticipante),objGrupo.getIdGrupo(),resultadoFechas,(String) session.getAttribute("plan"));
    new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo,1, plan, objUsuario, session);
%>
<script language="javascript">
<!--
var error=0;

function LP_data(){
    var key=window.event.keyCode;//codigo de tecla.
    if (key < 46 || key > 57){//si no es numero
        window.event.keyCode=0;//anula la entrada de texto.
    }
}

function validaEnvio(){
    documet.listaParticipantes.submit();
}
-->
</script>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>INTERESES RETROACTIVOS</B></TD></TR>
    <TR>
    <TD BGCOLOR="#FFFFFF" align="center">
        <BR>
            <p>Se modificaron correctamente los intereses</p>
	<BR>
    </TD>
    </TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>