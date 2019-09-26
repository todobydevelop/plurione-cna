<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,sis.neg.*,java.util.*,java.io.*,com.oreilly.servlet.*" session="true" %>
<%@ include file="../operacion/menu.jsp" %>
<%
    ResourceBundle texto = ResourceBundle.getBundle("sis.pro.rutas");
    String dirInterno 	= texto.getString("dirInterno");
    String dirInternoSub 	= texto.getString("dirInternoSub");
    String dirWeb 		= texto.getString("dirWeb");

    MultipartRequest multi              = new MultipartRequest(request,dirInternoSub,10 * 1024 * 1024, "ISO-8859-1",null);
    String idGrupo 			= multi.getParameter("idGrupo");
    String nombre			= multi.getParameter("nombre");
    String banco			= multi.getParameter("banco");
    String cuenta			= multi.getParameter("cuenta");
    String nombreImagenAnt              = multi.getParameter("nombreImagenAnt");
    String idUsuarioFA                  = multi.getParameter("idUsuarioFA");
    String idUsuarioPP                  = multi.getParameter("idUsuarioPP");
    int anioVigencia                    = Integer.parseInt(multi.getParameter("anioVigencia"));
    String validarContrato		= multi.getParameter("validarContrato");

    if(idUsuarioFA==null) idUsuarioFA="0";
    if(idUsuarioPP==null) idUsuarioPP="0";

    String nombreEjecutivoFA = "no asignado";
    String nombreEjecutivoPP = "no asignado";

    if(idUsuarioFA != null && !idUsuarioFA.equals("0")){
        ObjUsuario objUsuarioFA = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(Integer.parseInt(idUsuarioFA));
	nombreEjecutivoFA = objUsuarioFA.getNombre();
    }

    if(idUsuarioPP != null && !idUsuarioPP.equals("0")){
        ObjUsuario objUsuarioPP = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(Integer.parseInt(idUsuarioPP));
	nombreEjecutivoPP = objUsuarioPP.getNombre();
    }


    String nombreImagen = "";
    if (multi.getFilesystemName("nombreImagen")!=null){
        File archivoImagen = multi.getFile("nombreImagen");
	nombreImagen = new String(archivoImagen.getName().getBytes("ISO-8859-1"));
    }else{
        nombreImagen = nombreImagenAnt;
    }

    Vector gruposExistentes = new NegGrupos().buscaGrupo(nombre, anioVigencia);

    String mensaje = null;

    if(validarContrato.equals("Si")){
        mensaje = new sis.neg.NegGrupos().verificaGrupoLigadoAContrato(cuenta, nombre);
    }

    if(gruposExistentes.size() > 0){
        if(((ObjGrupo)gruposExistentes.get(0)).getIdGrupo() != Integer.parseInt(idGrupo)){
            mensaje = "Ya existe un grupo con el nombre y año de vigencia seleccionados";
        }
    }

    if(mensaje == null){
        mensaje = new NegGrupos().modificaGrupo(Integer.parseInt(idGrupo),objUsuario.getIdUsuario(),Integer.parseInt(idUsuarioFA),Integer.parseInt(idUsuarioPP),nombre,nombreImagen,banco, anioVigencia, cuenta,plan,validarContrato);
        ObjUsuario objUsuarioFA = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(Integer.parseInt(idUsuarioFA));
        ObjUsuario objUsuarioPP = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(Integer.parseInt(idUsuarioPP));
    }
    
    if (mensaje != null){
    %>
    <jsp:forward page="errorAltaEmpresa.jsp">
        <jsp:param name="error" value="<%= mensaje %>" />
        <jsp:param name="idGrupo" value="<%= idGrupo %>" />
    </jsp:forward>
    <%
	}
%>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>EMPRESA MODIFICADA</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">

			<BR><BR>
			<CENTER>
			<TABLE cellpadding="0" cellspacing="0" WIDTH="80%">
				<TR>
					<TD CLASS="campo">Nombre:</TD>
					<TD CLASS="texto"><%=nombre%></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Institución Financiera para recibir depósitos:</TD>
					<TD CLASS="texto"><%=banco%></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Contrato para recibir depósitos:</TD>
					<TD CLASS="texto"><%=cuenta%></TD>
				</TR>
               <tr>
                    <td class="campo">Año de Vigencia: </td>
                    <td class="texto"><%= anioVigencia %></td>
                </tr>
				<TR>
					<TD CLASS="campo">imagen: </TD>
					<TD><img WIDTH="120" HEIGHT="60" BORDER="1" src="<%=dirInterno + nombreImagen%>" alt=""/></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Ejecutivo de Cuenta</TD>
                                  <%if(plan.equals("1")||plan.equals("3")||plan.equals("4")){%>
					<TD CLASS="campo"><%=nombreEjecutivoFA%></TD>
                                  <%} else {%>
					<TD CLASS="campo"><%=nombreEjecutivoPP%></TD>
                                  <%}%>
				</TR>
				<TR>
					<td colspan="4" align="right"><a href="../operacionGrupos/listaGrupos.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a></td>
				</TR>
			</TABLE>
			</CENTER>

			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
