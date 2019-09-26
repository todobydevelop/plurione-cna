<%-- 
    Archivo   : clasifAjax
    Creado el : 12/10/2012, 10:10:09 AM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@page import="sis.obj.ObjClasificacion"%>
<%@page import="java.util.Vector"%>
<%@page import="sis.obj.ObjGrupo"%>
<%@page import="java.util.List"%>
<%
    out.println("<label for='selectClasificacion2'>Sucursal:</label><br>");
    out.println("<select name='selectClasificacion2' id='selectClasificacion2'>");
    out.println("<option value='0'>-- Sin filtro --</option>");
    if (request.getParameter("Id") != "" && request.getParameter("Id") != "0") {
        int idC1 = Integer.parseInt((String)request.getParameter("Id"));
        int idC2 = Integer.parseInt((String)request.getParameter("idC2"));
        int idEmpresa = Integer.parseInt((String) request.getParameter("idEmpresa"));
        String parametro = ((String)request.getParameter("parametro"));
        
        Vector nivelDos = new sis.ejb.AccesoEJB().inicializaEjbGrupos().traerNivelesClasificacion(idEmpresa, idC2, idC1);
        if(parametro.equals("Si")) {
            for (int i2 = 0; i2 < nivelDos.size(); i2++) {
                ObjClasificacion objClasificacion2 = (ObjClasificacion)(nivelDos.elementAt(i2));
                out.println("<option value='" + objClasificacion2.getCodigo() + "'>" + objClasificacion2.getDescripcion() + "</option>");
            }
        } else {
            for (int i2 = 0; i2 < nivelDos.size(); i2++) {
                ObjClasificacion objClasificacion2 = (ObjClasificacion)(nivelDos.elementAt(i2));
                out.println("<option value='" + objClasificacion2.getCodigo() + "'>" + objClasificacion2.getCodigo() + "</option>");
            }
        }
    }
%>
