<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*,sis.dat.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    int numeroParticipantes = Integer.valueOf(request.getParameter("numeroParticipantes")).intValue();
    sis.ejb.EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
    
    Vector participantes = new Vector();

    
    for(int i=0; i<numeroParticipantes; i++){
        DatInformacionParticipante datInformacionParticipante = new DatInformacionParticipante();

        datInformacionParticipante.setIdParticipante(Integer.parseInt(request.getParameter("idParticipante"+i)));
        datInformacionParticipante.setContrato(request.getParameter("contrato"+i));
        datInformacionParticipante.setUnidades(request.getParameter("unidades"+i));
        datInformacionParticipante.setMontoContratado(request.getParameter("montoContratado"+i));
        datInformacionParticipante.setAnioDeMaduracion(request.getParameter("anioMaduracion"+i));
        datInformacionParticipante.setBeneficiario(request.getParameter("beneficiario"+i));
        datInformacionParticipante.setTipoDePlan(request.getParameter("tipoDePlan"+i));
        datInformacionParticipante.setFechaDeNacimiento(request.getParameter("fechaDeNacimiento"+i));
        participantes.add(datInformacionParticipante);
    }
    
    new sis.ejb.AccesoEJB().inicializaEjbParticipantes().actualizaInfoAdicional(participantes);
            
%>
<BR><BR>
    <CENTER>
    <form name="verificaRetiros" method="post" action="../operacionPrestamos/">
    <TABLE width="80%" BGCOLOR="#0089CF">
        <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Información Adicional</B></TD></TR>
	<TR>
            <TD BGCOLOR="#FFFFFF">
            <CENTER>
            <BR>
                <TABLE border="0" cellpadding="0" cellspacing="0" width="60%">
                    <TR>
			<TD class="texto" align="center">Información registrada correctamente.</TD>
                    </TR>
		</TABLE>
                <BR>
            </CENTER>
            </TD>
        </TR>
    </TABLE>
    </form>
    </CENTER>
<BR><BR>
<%@ include file="../operacion/base.jsp" %>