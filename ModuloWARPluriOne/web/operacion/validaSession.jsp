<% response.setHeader("Cache-control", "no-cache");
if(session.getAttribute("ObjUsuario")==null){
response.sendRedirect("../operacion/entradaUsuario.jsp");
return;
}
%>
