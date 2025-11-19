<%@ page language="java" contentType="application/json" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
    response.setContentType("application/json");
    response.setHeader("Content-Disposition", "inline");

    String usr = request.getParameter("u");
    String psw = request.getParameter("p");

    if (psw != null && usr != null) {

        usr = sis.neg.HerramientasStrings.eliminaCaracteresInseguros(usr);
        psw = sis.neg.HerramientasStrings.eliminaCaracteresInseguros(psw);

        ObjParticipante objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(usr, psw);
        if (objParticipante != null) {
            long ttlMillis = System.currentTimeMillis();
            String token = NegJWT.createJWT(psw, "Vitalis", usr, ttlMillis);
            Hashtable permisosPlan = new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerPlanesDeParticipante(objParticipante.getIdParticipante());
            Enumeration<String> e = permisosPlan.keys();
            String cadPermisos = "";
while(e.hasMoreElements()){
    cadPermisos = (String) e.nextElement()+",";
}
%>
{
"token":"<%=token%>", 
"nombre":"<%=objParticipante.getNombre()%>", 
"numero_empleado":"<%=objParticipante.getClave()%>",
"permisos":"<%=cadPermisos%>",
"hora_actual":"<%=System.currentTimeMillis()%>"
}
<%} else {%>
{
"respuesta":"sin aceso"
}
<%}
} else {%>
{
"respuesta":"faltan datos"
}
<%}%>