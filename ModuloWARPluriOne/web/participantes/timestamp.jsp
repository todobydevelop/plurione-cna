<%@page language="java" contentType="application/json" import="sis.obj.*, sis.neg.*" session="true" %>
<%
    response.setContentType("application/json");
    response.setHeader("Content-Disposition", "inline");
%>
{
"hora_actual":"<%=System.currentTimeMillis()%>"
}