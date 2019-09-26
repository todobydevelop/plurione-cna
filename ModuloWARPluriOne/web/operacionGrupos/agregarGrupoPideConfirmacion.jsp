<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,sis.neg.*,java.util.*,java.io.*,com.oreilly.servlet.*" session="true" %>
<%@ include file="../operacion/menu.jsp" %>
<%
    ResourceBundle texto = ResourceBundle.getBundle("sis.pro.rutas");
    String dirInterno 	= texto.getString("dirInterno");
    String dirWeb 		= texto.getString("dirWeb");
    String dirInternoSub 	= texto.getString("dirInternoSub");

    MultipartRequest multi = null;

    try{
        multi = new MultipartRequest(request,dirInternoSub,10 * 1024 * 1024, "ISO-8859-1");
    }catch(Exception e){
        }

    String nombre		= "";
    String banco		= "";
    String cuenta		= "";
    String seValidaraContrato   = "";
    String idUsuarioFA		= "";
    String idUsuarioPP		= "";
    int anioVigencia            = 0;

    try{
        nombre			= multi.getParameter("nombre");
        banco			= multi.getParameter("banco");
        cuenta			= multi.getParameter("elContrato");
        seValidaraContrato      = multi.getParameter("seValidaraContrato");
        idUsuarioFA             = multi.getParameter("idUsuarioFA");
        idUsuarioPP             = multi.getParameter("idUsuarioPP");
        anioVigencia            = Integer.parseInt(multi.getParameter("anioVigencia"));
    }catch(Exception e){
        }

    String nombreEjecutivoFA = "no asignado";
    String nombreEjecutivoPP = "no asignado";

    try{
    if(idUsuarioFA != null && !idUsuarioFA.equals("0")){
        ObjUsuario objUsuarioFA = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(Integer.parseInt(idUsuarioFA));
	nombreEjecutivoFA = objUsuarioFA.getNombre();
    }

    if(idUsuarioPP != null && !idUsuarioPP.equals("0")){
        ObjUsuario objUsuarioPP = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(Integer.parseInt(idUsuarioPP));
	nombreEjecutivoPP = objUsuarioPP.getNombre();
    }
    }catch(Exception e){
        }

    String nombreImagen = "";
    if(multi != null){
    if(multi.getFile("nombreImagen")!=null){
        File archivoImagen = multi.getFile("nombreImagen");
	nombreImagen = new String(archivoImagen.getName().getBytes("ISO-8859-1"));
        
    }}
    Vector gruposExistentes = new NegGrupos().buscaGrupoVec(nombre, (String)session.getAttribute("plan"));
    String mensaje = null;

    if(seValidaraContrato.equals("Si")){
        mensaje = new sis.neg.NegGrupos().verificaGrupoLigadoAContrato(cuenta, nombre);
    }

    if(gruposExistentes.size()>0 | nombre.equals("") | mensaje != null){
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>AGREGAR EMPRESA</B></TD></TR>
    <TR>
	<TD BGCOLOR="#FFFFFF">
            <CENTER>
            <TABLE cellpadding="0" cellspacing="0" WIDTH="80%">
                <TR>
                    <TD CLASS="textoError">NOTA: Ese nombre ya se encuentra registrado para el año de vigencia <%= anioVigencia %> o es inválido.</TD>
		</TR>
		<%for(int i=0; i<gruposExistentes.size();i++){
                    ObjGrupo objGrupoExistente = (ObjGrupo)gruposExistentes.elementAt(i);%>
		<TR>
                    <TD CLASS="campo">Id Grupo:</TD>
                    <TD CLASS="texto"><%=objGrupoExistente.getIdGrupo()%></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Nombre:</TD>
                    <TD CLASS="texto"><%=objGrupoExistente.getNombre()%></TD>
		</TR>
		<%}%>
		<TR>
                    <TD CLASS="campo">¿Desea agregar otro grupo?</TD>
                </TR>
		<BR>
		<BR>
		<TR>
                    <td colspan="2" align="center"><a href="../operacionGrupos/agregarGrupo.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a></td>
		</TR>
	</TABLE>
	</CENTER>
	<BR>
        </TD>
    </TR>
</TABLE>
</CENTER>
<%}else{%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>AGREGAR EMPRESA</B></TD></TR>
    <TR>
	<TD BGCOLOR="#FFFFFF">
	<CENTER>
            <FORM name="agregarGrupoPideConfirmacion" action="agregarGrupoConfirmado.jsp" method="POST">
	<input type="hidden" name="nombre" value="<%=nombre%>"/>
	<input type="hidden" name="banco" value="<%=banco%>"/>
	<input type="hidden" name="cuenta" value="<%=cuenta%>"/>
	<input type="hidden" name="nombreImagen" value="<%=nombreImagen%>"/>
	<input type="hidden" name="idUsuarioFA" value="<%=idUsuarioFA%>"/>
	<input type="hidden" name="idUsuarioPP" value="<%=idUsuarioPP%>"/>
        <input type="hidden" name="seValidaraContrato" value="<%=seValidaraContrato%>"/>
        <input type="hidden" name="anioVigencia" value="<%= anioVigencia %>"/>
	<BR>
	<BR>
	<TABLE cellpadding="0" cellspacing="0" WIDTH="90%">
            <TR>
                <TD CLASS="campo" colspan="2">Esta seguro?</TD>
            </TR>
            <TR>
                <TD CLASS="campo">Nombre</TD>
		<TD CLASS="campo"><%=nombre%></TD>
            </TR>
            <TR>
                <TD CLASS="campo">Instituci&oacute;n Financiera para recibir dep&oacute;sitos</TD>
		<TD CLASS="campo"><%=banco%></TD>
            </TR>
            <TR>
                <TD CLASS="campo">Se validará contrato</TD>
		<TD CLASS="campo"><%=seValidaraContrato%></TD>
            </TR>
            <TR>
                <TD CLASS="campo">Contrato para recibir dep&oacute;sitos</TD>
		<TD CLASS="campo"><%=cuenta%></TD>
            </TR>
            <TR>
                <TD CLASS="campo">Año de Vigencia</TD>
		<TD CLASS="campo"><%= anioVigencia %></TD>
            </TR>
            <TR>
                <TD CLASS="campo">imagen: </TD>
		<TD><img WIDTH="120" HEIGHT="60" BORDER="1" SRC="<%=dirInterno + nombreImagen%>" alt=""/></TD>
            </TR>
            <TR>
                <TD CLASS="campo">Ejecutivo de Cuenta</TD>
                <%if(plan.equals("1")||plan.equals("3")||plan.equals("4")){%>
		<TD CLASS="campo"><%=nombreEjecutivoFA%></TD>
                <%} else {%>
		<TD CLASS="campo"><%=nombreEjecutivoPP%></TD>
                <%}%>
            <TR>
		<TD>&nbsp;</TD>
		<TD>&nbsp;</TD>
            </TR>
            <TR>
		<TD ALIGN="center" COLSPAN="2"><input type="image" src="../imagenes/botonEnviar.gif" VALUE="Enviar" name="B1"> <a href="../operacionGrupos/listaGrupos.jsp"><img src="../imagenes/botonRegresar.gif" border="0" /></a></TD>
            </TR>
	</TABLE>
	</FORM>
	</CENTER>
	<BR>
    </TD>
</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>