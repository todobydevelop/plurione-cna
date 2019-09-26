<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.ejb.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../operacion/menu.jsp"%>
<%
    int idGrupo = Integer.parseInt(session.getAttribute("idGrupo").toString());
    String mensaje = "";
    mensaje = new sis.ejb.AccesoEJB().inicializaEjbGrupos().clonarGrupoPLSQL(idGrupo);
    
    boolean resultadoClasificacion = false;
    if (mensaje.equals("Empresa Duplicada Exitosamente!")){ //Mensaje obtenido del metodo en 'PLSQL'
        EjbGruposRemote ejbGruposRemote = new sis.ejb.AccesoEJB().inicializaEjbGrupos();
        ObjGrupo objGrupoAnt = ejbGruposRemote.buscaGrupo(idGrupo);
        
        Vector grupos = ejbGruposRemote.traerTodosLosGruposDeUnPlan(plan);
        int maxIdGrupo = 0;
        for (int i=0; i<grupos.size(); i++) { //Cicla los Grupos para obtener el maxId de la Consulta
            ObjGrupo objGrupoTemp = (ObjGrupo)grupos.get(i);
            if (objGrupoTemp.getIdGrupo()>maxIdGrupo){
                maxIdGrupo = objGrupoTemp.getIdGrupo();
            }
        }
        ObjGrupo objGrupoN = ejbGruposRemote.buscaGrupo(maxIdGrupo);
        resultadoClasificacion = new sis.neg.NegGrupos().duplicarArbolClasificacion(objGrupoAnt.getIdGrupo(), objGrupoN, plan);
    }
%>
<form name="duplicarGrupo" method="post" action="duplicarGrupoConfirmado" enctype="multipart/form-data">
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR>
        <TD CLASS="Subseccion">&nbsp;&nbsp;<B>DUPLICAR EMPRESA</B>
	</TD>
    </TR>
    <TR>
    <TD BGCOLOR="#FFFFFF">
    <BR>
	<CENTER>
	<TABLE cellpadding="0" cellspacing="0" WIDTH="90%">
            <TR>
                <%if (mensaje.equals("Empresa Duplicada Exitosamente!") && resultadoClasificacion){%>
                    <TD CLASS="campo" align="center"><%=mensaje%></TD>
                <%}else{%>
                    <TD CLASS="campo" align="center" style="color: red">¡¡ERROR EN EL PROCESO 'DUPLICAR EMPRESA'. NOTIFICARLO AL AREA DE SISTEMAS!!</TD>
                <%}%>
            </TR>
	</TABLE>
	</CENTER>
    <BR>
    </TD>
    </TR>
</TABLE>
</CENTER>
</form>
<%session.removeAttribute("idGrupo");%>
<%@ include file="../operacion/base.jsp" %>