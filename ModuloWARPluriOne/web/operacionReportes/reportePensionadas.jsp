<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.dat.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
    ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
    
    String plan = "";
    if(request.getParameter("plan")!=null)plan = request.getParameter("plan");
    else plan = (String)session.getAttribute("plan");
    
    if(objUsuario != null){
        ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
        if(request.getParameter("idGrupo")!=null){
            objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")) );
        }

       StringBuffer url = request.getRequestURL();
       url.delete(url.lastIndexOf("/"),url.length());
       url.delete(url.lastIndexOf("/"),url.length());
       String imagenesurl = url + "/imagenes/";
       imagenesurl = imagenesurl.replaceAll("fondosDeAhorroMonex","sistemaFondos");
       
        String color="";
        
        sis.ejb.EjbParametrosCuentasRemote ejbParamCuentas  = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas();
        sis.ejb.EjbBeneficiariosRemote ejbBeneficiarios     = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios();
        
        Vector resultados = ejbParamCuentas.participantesConBeneficiarios(objGrupo.getIdGrupo(), 5, 1);

    if("xls".equals(request.getParameter("descarga"))){
        response.setContentType("application/vnd.ms-excel");
	response.setHeader("Content-Disposition","attachment; filename=\"reportePensionadas.xls\"");
    }else{
	response.setContentType("text/html");
    }

%>
<%if(!"xls".equals(request.getParameter("descarga"))){%>
<link rel="stylesheet" href="../general.css">
<%}%>
<script src="../popcalendar.js" ></script>
<title>Reporte Descuentos</title>
<CENTER>
<BR>
<TABLE BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Información Pensionadas</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <CENTER>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" width="700" >
                    <TR>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Clave</TD>
			<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pensionada(s)</TD>
                    </TR>
                    <%                    
                    color="bgcolor=\"#C9E0ED\"";
                    
                    for(int i=0; i<resultados.size(); i++){
                        ObjParticipante op = (ObjParticipante)resultados.get(i);
                    %>
                    <TR>
                        <TD <%=color%> CLASS="lista" align="left"><%=op.getClave()%></TD>
			<TD <%=color%> CLASS="lista" align="left"><%=op.getNombre()%></TD>
                        <TD <%=color%> CLASS="lista" align="left">
                    <%
                        Vector listaObjPC = ejbParamCuentas.traerParametrosDeCuenta(op.getIdParticipante(), plan, "Pensionada");
                        for(int j=0; j<listaObjPC.size(); j++){
                            int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(j)).getValor());
                            ObjBeneficiario objBeneficiario = ejbBeneficiarios.traerBeneficiario(idBeneficiario);
                    %>
                        <%="(" + objBeneficiario.getDescripcion() + ") - " + objBeneficiario.getNombre() + " - " + objBeneficiario.getPorcentaje() + "%<BR />" %>
                         <%}%>
                         </TD>
                    </TR>
                    <%}%>
                </TABLE>
            </CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</CENTER>
<%}%>