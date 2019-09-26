<% response.setHeader("Cache-control", "no-cache");
if(session.getAttribute("ObjUsuario")==null){
if(session.getAttribute("ObjParticipante")==null){
response.sendRedirect("../participantes/entradaParticipante.jsp");
return;
}}
%>
