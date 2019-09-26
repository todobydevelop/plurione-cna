<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*,com.oreilly.servlet.*,java.io.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    ResourceBundle texto = ResourceBundle.getBundle("sis.pro.rutas");
    String dirInterno 	= texto.getString("dirInterno");
    String dirInternoSub 	= texto.getString("dirInternoSub");
    String dirWeb 		= texto.getString("dirWeb");

    MultipartRequest multi = new MultipartRequest(request,dirInternoSub,10 * 1024 * 1024, "ISO-8859-1",null);

    String banco 					= multi.getParameter("banco");
    String imagenAnt 				= multi.getParameter("imagenAnt");

    String nombreImagen = imagenAnt;
    String mensajeParametros = "";

    File archivoImagen = null;
    if (multi.getFilesystemName("imagen")!=null){
        archivoImagen = multi.getFile("imagen");
	nombreImagen = new String(archivoImagen.getName().getBytes("ISO-8859-1"));
    }

    mensajeParametros = new NegParametros().modificaGrupo(objGrupo.getIdGrupo(),nombreImagen,banco);
%>
<%if(mensajeParametros == null){
    String descripcion = "dirInterno="+dirInterno+",dirWeb="+dirWeb+",banco="+multi.getParameter("banco")+
    ",imagenAnt="+multi.getParameter("imagenAnt")+
    ",prestamo="+multi.getParameter("prestamo")+",liquidacion="+multi.getParameter("liquidacion")+
    ",imagen="+multi.getParameter("imagen");
    sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 45,1, objGrupo.getIdGrupo(),new Date().getTime(),-999,descripcion,-999,-999,plan);
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PARAMETROS DE LA EMPRESA</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
	<BR>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Valores Modificados Correctamente</TD></TR>
		<TR><TD align="center"><a href="../operacionReglas/menuReglas.jsp">Regresar</a></TD></TR>
            </TABLE>
            </CENTER>
	<BR>
	</TD>
    </TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>