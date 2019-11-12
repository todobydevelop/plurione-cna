<%@page import="sis.ejb.AccesoEJB"%>
<%@page import="sis.ejb.EjbUsuariosRemote"%>
<%@page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*,sis.dat.*" session="true"%>
<%
    if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
    if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
String claveA = (request.getParameter("claveA")!=null)?request.getParameter("claveA"):"";

//password de los Corporativos
String passwordCorporativo = "";

if(session.getAttribute("passwordCorporativoSess") != null){
    passwordCorporativo = (String)session.getAttribute("passwordCorporativoSess");
}
        


String form = (request.getParameter("form")!=null)?request.getParameter("form"):"";
EjbUsuariosRemote ejbU = new AccesoEJB().inicializaEjbUsuarios();
if( request.getParameter("sinClaveA")!=null || claveA!=null&&claveA.length()>0&&(claveA.equals(passwordCorporativo) || ejbU.getContrasValidacionAP().contains(claveA) || form.equals("2"))) { // No hubo repetidos o La contraseña es válida o Viene del proceso del formulario de este mismo jsp
//el parametro sinClaveA se envia cuando la clave de Autorizacion no es requerida

    String problemas = (request.getParameter("problemas")!=null)?request.getParameter("problemas"):"";
    
    String tipo = request.getParameter("tipo");
    String operacion = request.getParameter("operacion");
    String tipoLiq = request.getParameter("tipoLiq");

    String comision = request.getParameter("comision");
    String tipoCarta = request.getParameter("tipoCarta");
    String mensaje = "";

    String montoPrestamo[] = request.getParameterValues("montoPrestamo");
    if(session.getAttribute("montoPrestamo")==null) session.setAttribute("montoPrestamo", montoPrestamo);

    String monto[] = request.getParameterValues("montos");
    if(session.getAttribute("montos")==null) session.setAttribute("montos", monto);

    String listaNombre[] = request.getParameterValues("nombre");
    if(session.getAttribute("listaNombre")==null) session.setAttribute("listaNombre", listaNombre);

    String listaPromotor[] = request.getParameterValues("promotor");
    if(session.getAttribute("listaPromotor")==null) session.setAttribute("listaPromotor", listaPromotor);

    
    //if(session.getAttribute("passwordCorporativoSess") != null){
        
  //if(null != request.getParameter("confirmacion")){
   // if(request.getParameter("confirmacion").equals(passwordCorporativo)){
 
        session.setAttribute("comision",comision);
        session.setAttribute("tipo",tipo);
        session.setAttribute("tipoLiq",tipoLiq);
        session.setAttribute("operacion",operacion);
        session.setAttribute("plan",request.getParameter("plan"));
        session.setAttribute("tipoCarta",tipoCarta);
        session.setAttribute("problemas",problemas);
        session.setAttribute("claveA",claveA);
        response.sendRedirect("aplicarProcesoDispersion.jsp");
      /*  }else{
         mensaje = "La contraseña es incorrecta";
    }
    }
        
        
    }else{
    
    if(null != request.getParameter("confirmacion")){
    if(request.getParameter("confirmacion").equals(((DatInformacionUsuario)ejbU.traerInformacionUsuario(objUsuario.getIdUsuario())).getClaveOperacion()) ){
        session.setAttribute("comision",comision);
        session.setAttribute("tipo",tipo);
        session.setAttribute("tipoLiq",tipoLiq);
        session.setAttribute("operacion",operacion);
        session.setAttribute("plan",request.getParameter("plan"));
        session.setAttribute("tipoCarta",tipoCarta);
        session.setAttribute("problemas",problemas);
        session.setAttribute("claveA",claveA);
        response.sendRedirect("aplicarProcesoDispersion.jsp");
    }else{
        mensaje = "La contraseña es incorrecta";
    }
    }
    
    }
    



    %>


    <BR><BR>
    <CENTER>
    <TABLE width="60%" BGCOLOR="#0089CF">
            <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CONFIRMACION - Proceso Dispersi&oacute;n</B></TD></TR>
            <TR>
                    <TD BGCOLOR="#FFFFFF">
                            <BR>
                            <CENTER>
                <form action="confirmaProcesoDispersion.jsp" method="POST" name="confirmaProcesoDispersion">
                <input type="hidden" name="comision" value="<%=comision%>">
                <input type="hidden" name="tipo" value="<%=tipo%>">
                <input type="hidden" name="tipoLiq" value="<%=tipoLiq%>">
                <input type="hidden" name="operacion" value="<%=operacion%>">
                <input type="hidden" name="plan" value="<%=request.getParameter("plan")%>">
                <input type="hidden" name="tipoCarta" value="<%=tipoCarta%>">
                <input type="hidden" name="problemas" value="<%=problemas%>">
                <input type="hidden" name="claveA" value="<%=claveA%>">
                <input type="hidden" name="form" value="2">
                <input type="hidden" name="form" value="2">
                            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <%if(null != mensaje){%>
                                    <TR>
                                            <TD CLASS="instruccion" ALIGN="center"><%=mensaje%></TD>
                                    </TR>
                    <%}%>
                                    <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED" ALIGN="center">Ingrese su contraseña de Operación</TD></TR>
                    <TR><TD align="center"><input type="password" size="12" maxlength="15" name="confirmacion"></TD></TR>
                                    <TR><TD align="center"><input type="image" src="../imagenes/botonContinuar.gif" onclick="submit()"> </TD></TR>
                            </TABLE>
                </form>
                            </CENTER>
                    </TD>
            </TR>
    </TABLE>
    </CENTER>
<%*/} else {%>

<BR><BR>
<CENTER>
    <TABLE width="60%" BGCOLOR="#0089CF"> 
        <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Clave de Aprobación Para Participantes Repetidos</B></TD></TR>
        <TR>
            <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED" ALIGN="center">La contraseña no es válida</TD></TR>
                    <TR><TD align="center">
                            <script language="javascript">
                                var nAgt = navigator.userAgent;
                                var fullVersion  = ''+parseFloat(navigator.appVersion); 
                                var majorVersion = parseInt(navigator.appVersion,10);
                                var verOffset,ix;

                                if ((verOffset=nAgt.indexOf("MSIE"))!=-1) {
                                    fullVersion = nAgt.substring(verOffset+5);
                                }
                                // trim the fullVersion string at semicolon/space if present
                                if ((ix=fullVersion.indexOf(";"))!=-1)
                                    fullVersion=fullVersion.substring(0,ix);
                                if ((ix=fullVersion.indexOf(" "))!=-1)
                                    fullVersion=fullVersion.substring(0,ix);

                                majorVersion = parseInt(''+fullVersion,10);
                                if (isNaN(majorVersion)) {
                                    fullVersion  = ''+parseFloat(navigator.appVersion); 
                                    majorVersion = parseInt(navigator.appVersion,10);
                                }
                                /*
                                if (navigator.userAgent.toLowerCase().indexOf('chrome') > -1){
                                    document.write("<a href='javascript:window.location.reload();javascript:history.back(1);'>");
                                } else if (navigator.userAgent.toLowerCase().indexOf('msie') > -1){
                                    if(majorVersion!=10) {
                                        document.write("<a href='javascript:history.back(1);javascript:window.location.reload();'>");
                                    } else {
                                        document.write("<a href='javascript:history.back(1);'>");
                                    }
                                }
                                */
                            </script>
                            <a href="javascript:window.history.back();"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a></TD></TR>
                </TABLE>
            </CENTER>
            </TD>
        </TR>
    </TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>