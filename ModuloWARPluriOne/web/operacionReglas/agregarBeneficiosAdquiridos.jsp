<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");
String antInicial = request.getParameter("AntInicial");
String antFinal = request.getParameter("AntFinal");
String porcentajeApEmpresa = request.getParameter("ApEmpresa");
String porcentajeIntEmpresa = request.getParameter("IntEmpresa");
String resultado = "";
int tipo = 0;
try{
 tipo = Integer.parseInt(request.getParameter("tipo"));
}catch(NumberFormatException e){
    resultado+=" Error al enviar los datos.\n";
}
ObjGrupo objGrupo = (ObjGrupo) session.getAttribute("ObjGrupo");
try{
    Vector BenAdqAnteriores = new NegGrupos().obtenBeneficiosAdquiridosPorTipo(objGrupo.getIdGrupo(),tipo);
    if(BenAdqAnteriores.isEmpty()){
        if(0 != Integer.parseInt(antInicial))resultado+=" El primer rango de año debe empezar en 0.\n";
    }else{
        ObjBeneficioAdquirido bad = ((ObjBeneficioAdquirido)BenAdqAnteriores.elementAt(0));
        if(bad.getFin() < 0 )resultado+=" Ya existe un rango que cubre todos los años restantes.\n";
        else if(bad.getFin() > Integer.parseInt(antInicial))resultado+=" Ya existe un rango que se cruza con el que quiere dar de alta.\n";
        else if(bad.getFin() != Integer.parseInt(antInicial))resultado+=" Es necesario estipular rangos consecutivos.\n";
    }
    
    if(antInicial == null || antInicial.equals(""))resultado+=" Debe proporcionar la antiguedad inicial.\n";
    if(porcentajeApEmpresa == null||porcentajeApEmpresa.equals(""))resultado+=" Debe proporcionar el porcentaje del capital que se asignar&aacute;.\n";
    if(porcentajeIntEmpresa == null||porcentajeIntEmpresa.equals(""))resultado+=" Debe proporcionar el porcentaje de los intereses que se asignar&aacute;n.\n";
    if("".equals(antFinal)) antFinal = "-1";
    if((Double.parseDouble(porcentajeApEmpresa)>100)||(Double.parseDouble(porcentajeIntEmpresa)>100)||(Double.parseDouble(porcentajeApEmpresa)<0)||(Double.parseDouble(porcentajeIntEmpresa)<0))resultado+=" Los porcentajes deben estar entre 0 y 100.\n";
    if(!("".equals(antFinal))&&Integer.parseInt(antFinal)>=0&&Integer.parseInt(antInicial)>Integer.parseInt(antFinal))resultado+=" La antigüedad inicial no puede ser mas grande que la final.\n";
}catch(NumberFormatException a){
    resultado+=" Solo debe ingresar n&uacute;meros.\n";
}
if(resultado.equals("")){
    Vector ba = new Vector();
    ObjBeneficioAdquirido a = new ObjBeneficioAdquirido();
    a.setIdGrupo(objGrupo.getIdGrupo());
    a.setInicio(Integer.parseInt(antInicial));
    a.setFin(Integer.parseInt(antFinal));
    a.setTipoMovimiento(tipo);
    a.setPorcentajeMonto(Double.parseDouble(porcentajeApEmpresa));
    a.setPorcentajeIntereses(Double.parseDouble(porcentajeIntEmpresa));
    ba.add(a);    
    new NegGrupos().agregarBeneficiosAdquiridos(ba);
    %>
    <jsp:forward page="beneficiosAdquiridos.jsp" >
<jsp:param name="resultado"
          value="<%=resultado.replaceAll(\"\n\", \"<br/>\") %>" />
</jsp:forward>
    <%
}else{
   %>
<jsp:forward page="beneficiosAdquiridos.jsp" >
<jsp:param name="resultado"
          value="<%=resultado.replaceAll(\"\n\", \"<br/>\") %>" />
</jsp:forward>
   <%
}
%>

<%}%>