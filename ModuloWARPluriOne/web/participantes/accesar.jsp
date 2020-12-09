<%@page import="sis.neg.HerramientasStrings"%>
<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.mbd.*,java.util.*,sis.dat.*" session="true" %>
<%
    String usr = request.getParameter("usr");
    String psw = request.getParameter("psw");
    String idGrupoEspecificado = request.getParameter("idGrupoEspecificado");
  
    String tipo = null;
    String datos = "";
   
    if(psw!= null & usr!=null){
  
        sis.ejb.EjbParticipantesRemote ejbParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
        usr = sis.neg.HerramientasStrings.eliminaCaracteresInseguros(usr);
        psw = sis.neg.HerramientasStrings.eliminaCaracteresInseguros(psw);
  
        ObjParticipante objParticipante = null;
        objParticipante = ejbParticipantes.buscaParticipante(usr,psw);
  
        if(objParticipante != null){

		
        //Se verifica si la contraseÃ±a actual es su fecha de nacimiento
        DatInformacionParticipante datInformacionParticipante = ejbParticipantes.traeInformacionParticipante(objParticipante.getIdParticipante());
        if(HerramientasStrings.eliminaCaracteresFecha(datInformacionParticipante.getFechaDeNacimiento()).equals(objParticipante.getPassword())){
                //Solicitar cambio de contraseÃ±a
%>
<jsp:forward page="cambioContasenia.jsp">
    <jsp:param name="idParticipante" value="<%=objParticipante.getIdParticipante()%>" />
    <jsp:param name="usr" value="<%=usr%>" />
</jsp:forward>
<%          
        }            

            session.setAttribute("idGrupoEspecificadoSession", idGrupoEspecificado);
            Hashtable permisosPlan = new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerPlanesDeParticipante(objParticipante.getClave(),objParticipante.getIdGrupo(),objParticipante.getNombre() );
		
            if(permisosPlan.isEmpty()){
                permisosPlan = new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerPlanesDeParticipante(objParticipante.getIdParticipante() );
            }
            if (permisosPlan.get("3") != null) {
                session.setAttribute("planSeleccionado", "3");
            }else if (permisosPlan.get("1") != null) {
                session.setAttribute("planSeleccionado", "1");
            }else if (permisosPlan.get("2") != null) {
                session.setAttribute("planSeleccionado", "2");
            }
            session.setAttribute("ObjParticipante", objParticipante);
            session.setAttribute("permisosPlan", permisosPlan);
		
            String sitioEnMantenimiento = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objParticipante.getIdGrupo(),169);


            String plan = request.getParameter("plan");
            System.out.println("plan::"+plan);
            if(sitioEnMantenimiento.equals("Si")){
            %>
<jsp:forward page="sitioMantenimiento.jsp"></jsp:forward>
<%}else{%>
<jsp:forward page="entrada.jsp"></jsp:forward>
<%}%>
<%}else{%>
<jsp:forward page="index.jsp">
    <jsp:param name="mensaje" value="error" />
</jsp:forward>
<%}}else{
    response.sendRedirect("../participantes/index.jsp");
}
%>
