<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.dat.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
        if("xls".equals(request.getParameter("descarga"))){
            response.setContentType("application/vnd.ms-excel");
            response.setHeader("Content-Disposition","attachment; filename=\"reporteMaximoAPrestar.xls\"");
	}else if("doc".equals(request.getParameter("descarga"))){
            response.setContentType("application/word");
            response.setHeader("Content-Disposition","attachment; filename=\"reporteMaximoAPrestar.doc\"");
	}else{
            response.setContentType("text/html");
	}

        sis.ejb.EjbParticipantesRemote ejbParti = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
        sis.ejb.EjbParametrosRemote ejbParam    = new sis.ejb.AccesoEJB().inicializaEjbParametros();

        int idGrupo = Integer.parseInt(request.getParameter("idGrupo"));

        ObjGrupo objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(idGrupo);
	String plan = "";

        if(session.getAttribute("plan") != null){
            plan = (String)session.getAttribute("plan");
        }else{
            plan = (String)request.getParameter("plan");
        }

        Hashtable parametros = (Hashtable)ejbParam.obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
        Vector participantes = (Vector)ejbParti.traerTodosLosParticipantesDeUnGrupoEstatus(objGrupo.getIdGrupo(), plan, "1");

        String color,borderColor;

if(!"xls".equals(request.getParameter("descarga"))){
%>
<link rel="stylesheet" href="../general.css">
<%}%>
<BR>
<BR>
<CENTER>
<TABLE width="80%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion" align="center">&nbsp;&nbsp;<B>DATOS DE PARTICIPANTES - Información Calculadora Universal</B></TD></TR>
    <TR>
	<TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">#</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Clave</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Periodicidad</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><%=(String)parametros.get("192")%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><%=(String)parametros.get("193")%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><%=(String)parametros.get("194")%></TD>
                </TR>
                <%
                int i = 0;
                String periodicidad = (String)parametros.get("5");


                for(int j=0; j<participantes.size(); j++){

                    double monto1 = 0, monto2 = 0, monto3 = 0;

                    ObjParticipante op = (ObjParticipante)participantes.elementAt(i);
                    DatValCalculadoraUniversal datValCalculadoraUniversal = ejbParti.obtenerValoresCalculadoraUniversal(op.getIdParticipante());

                    if(i%2==0){
                        color="bgcolor=\"#C9E0ED\"";
                        borderColor = "#C9E0ED";
                    }else{
                        color="bgcolor=\"#dddddd\"";
                        borderColor = "#dddddd";
                    }
                    i++;
                    if(datValCalculadoraUniversal != null){
                    if(datValCalculadoraUniversal.getPeriodicidad() == null){
                        datValCalculadoraUniversal.setPeriodicidad("No definido");
                    }else{
                        periodicidad = datValCalculadoraUniversal.getPeriodicidad();
                    }
                    monto1 = datValCalculadoraUniversal.getTopeMaximoPrestar();
                    monto2 = datValCalculadoraUniversal.getAguinaldo();
                    monto3 = datValCalculadoraUniversal.getFondoDeAhorro();

                    }


                %>
                <TR>
                    <TD <%=color%> bordercolor="<%=borderColor%>" CLASS="texto" align="center"><%=j+1%></TD>
                    <TD <%=color%> bordercolor="<%=borderColor%>" CLASS="texto" align="center"><%=op.getClave()%></TD>
                    <TD <%=color%> bordercolor="<%=borderColor%>" CLASS="texto" align="left"><%=op.getNombre()%></TD>
                    <TD <%=color%> bordercolor="<%=borderColor%>" CLASS="texto" align="center"><%=periodicidad%></TD>
                    <TD <%=color%> bordercolor="<%=borderColor%>" CLASS="texto" align="center"><%=sis.neg.HerramientasFormato.formatoNumero(monto1)%></TD>
                    <TD <%=color%> bordercolor="<%=borderColor%>" CLASS="texto" align="center"><%=sis.neg.HerramientasFormato.formatoNumero(monto2)%></TD>
                    <TD <%=color%> bordercolor="<%=borderColor%>" CLASS="texto" align="center"><%=sis.neg.HerramientasFormato.formatoNumero(monto3)%></TD>
                </TR>
                <%
                }
                %>
            </TABLE>
            </CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</CENTER>