<%@page language="java" import="sis.obj.*,sis.neg.*,sis.ejb.*, java.util.*,java.text.*" session="true"%>
<%
    String planSeleccionado = request.getParameter("plan");
    EjbResumenDeEmpresasRemote ejbResumenEmpresas = new sis.ejb.AccesoEJB().inicializaEjbResumenDeEmpresas();
    int plan = 0;


    if(planSeleccionado.equals("1")){
        plan = 1;
    }else if(planSeleccionado.equals("3")){
        plan = 3;
    }
    ejbResumenEmpresas.obtieneInformacionGruposFA(plan);
%>
<script language="JavaScript">
    function cerrar(){
        window.close();
    }
</script>
<html>
    <body onload="cerrar()"></body>
</html>