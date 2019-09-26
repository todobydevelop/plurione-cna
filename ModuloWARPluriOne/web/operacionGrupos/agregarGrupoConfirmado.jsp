<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*,com.oreilly.servlet.*" session="true" %>
<%@ include file="../operacion/menu.jsp" %>
<%
    ResourceBundle texto = ResourceBundle.getBundle("sis.pro.rutas");
    String dirWeb 		= texto.getString("dirWeb");
    String dirInterno 		= texto.getString("dirInterno");

    String nombre			= request.getParameter("nombre");
    String banco			= request.getParameter("banco");
    String cuenta			= request.getParameter("cuenta");
    String seValidaraContrato	= request.getParameter("seValidaraContrato");
    String nombreImagen		= request.getParameter("nombreImagen");
    String idUsuarioFA		= request.getParameter("idUsuarioFA");
    String idUsuarioPP		= request.getParameter("idUsuarioPP");
    int anioVigencia        = Integer.parseInt(request.getParameter("anioVigencia"));

    if(idUsuarioFA.equals("null")) idUsuarioFA="0";
    if(idUsuarioPP.equals("null")) idUsuarioPP="0";

    if(idUsuarioFA.equals("")) idUsuarioFA="0";
    if(idUsuarioPP.equals("")) idUsuarioPP="0";

    if(idUsuarioFA == null) idUsuarioFA="0";
    if(idUsuarioPP == null) idUsuarioPP="0";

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
    
    Vector vectorGrupos = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(nombre, anioVigencia);
    ObjGrupo objGrupoAgregado = null;
    int idGrupoAgregado = 0;
    if(vectorGrupos.size()>0){
        objGrupoAgregado = (ObjGrupo) vectorGrupos.elementAt(0);
        idGrupoAgregado = objGrupoAgregado.getIdGrupo();
    }

    String mensaje = new NegGrupos().altaGrupo(nombre,nombreImagen,banco,cuenta,anioVigencia, Integer.parseInt(idUsuarioFA),Integer.parseInt(idUsuarioPP),plan,seValidaraContrato);
    sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 2,1,idGrupoAgregado, new Date().getTime(),-999,"nombre:"+nombre+",idUsuarioFA:"+idUsuarioFA+",idUsuarioPP:"+idUsuarioPP+",nombreImagen:"+nombreImagen+",banco:"+banco+",cuenta:"+cuenta,-999,-999,plan); //Tipo mov. 2 Agregar una empresa
    if (mensaje != null){
    %><jsp:forward page="errorAltaEmpresa.jsp"/><%
    }
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>EMPRESA AGREGADA</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
	<CENTER>
	<TABLE cellpadding="0" cellspacing="0" WIDTH="80%">
            <TR>
                <TD CLASS="campo">ID EMPRESA:</TD>
		<TD CLASS="texto"><%=idGrupoAgregado%></TD>
            </TR>
            <TR>
                <TD CLASS="campo">nombre:</TD>
		<TD CLASS="texto"><%=nombre%></TD>
            </TR>
            <TR>
                <TD CLASS="campo">Ejecutivo de Cuenta:</TD>
		<%if(plan.equals("1")||plan.equals("3")||plan.equals("4")){%>
		<TD CLASS="texto"><%=nombreEjecutivoFA%></TD>
		<%} else {%>
		<TD CLASS="texto"><%=nombreEjecutivoPP%></TD>
		<%}%>
            </TR>
            <TR>
                <TD CLASS="campo">Institución Financiera para recibir depósitos:</TD>
		<TD CLASS="texto"><%=banco%></TD>
            </TR>
            <TR>
                <TD CLASS="campo">Se validará contrato</TD>
		<TD CLASS="campo"><%=seValidaraContrato%></TD>
            </TR>
            <TR>
                <TD CLASS="campo">Contrato para recibir depósitos:</TD>
		<TD CLASS="texto"><%=cuenta%></TD>
            </TR>
            <TR>
                <TD CLASS="campo">imagen: </TD>
		<TD><img WIDTH="120" HEIGHT="60" src="<%=dirInterno + nombreImagen%>"/></TD>
            </TR>
            <BR>
            <BR>
            <TR>
                <td colspan="4" align="right"><a href="../operacionGrupos/listaGrupos.jsp"><img src="../imagenes/botonAceptar.gif" border="0" /></a></td>
            </TR>
	</TABLE>
	</CENTER>
	<BR>
    </TD>
</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>