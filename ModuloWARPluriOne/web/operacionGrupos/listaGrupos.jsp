<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*, sis.ejb.*" session="true" %>
<%@ include file="../operacion/validaSession.jsp" %>
<%@include file="../operacion/menu.jsp" %>
<%

    String strAnioVigencia = request.getParameter("anioVigencia");
    int anioVigencia = 0;
    EjbGruposRemote ejbGrupos = new sis.ejb.AccesoEJB().inicializaEjbGrupos();

    if(strAnioVigencia == null)
    {
        anioVigencia = HerramientasFecha.obtenAnio(new Date().getTime());
    }
    else
    {
        anioVigencia = Integer.parseInt(strAnioVigencia);
    }

	Vector grupos = null;

    if (anioVigencia >= 0)
    {
        grupos = ejbGrupos.traerTodosLosGruposParaUsuario(objUsuario, plan, anioVigencia);
    }
    else
    {
        grupos = ejbGrupos.traerTodosLosGruposParaUsuario(objUsuario, plan);
    }

    int[] extremos = ejbGrupos.traerExtremosAniosVigentes(objUsuario, plan);


	Vector grupos2 = new Vector();
	session.setAttribute("tipoUsuario",""+objUsuario.getTipo());

	if (objUsuario.getTipo() == CALLCENTER||objUsuario.getTipo() == CONTRALORIA)
	{
		for (int i = 0; i < grupos.size(); i++)
		{
			ObjGrupo objGrupoActual = (ObjGrupo)grupos.elementAt(i);
			boolean existe = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenExistenciaMovimientoGrupoPorTipo(objGrupoActual.getIdGrupo(),plan, 1026);
			if (existe)
			{
				grupos2.addElement(objGrupoActual);
			}
		}
	}else{
		grupos2 = grupos;
	}

	/*grupos2 = grupos;  // Esta linea se comento cuando se agrego callcenter y contraloria*/
        sis.ejb.EjbParametrosRemote ejbParametros = new sis.ejb.AccesoEJB().inicializaEjbParametros();
        
	Hashtable nombresImagenes = ejbParametros.obtenerNombresImagenes();
	String dirWeb = ResourceBundle.getBundle("sis.pro.rutas").getString("dirWeb");
	String dirInterno 	= ResourceBundle.getBundle("sis.pro.rutas").getString("dirInterno");
	Vector ejecutivosCuenta = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuarios(2);
        
        Hashtable empresasActivasHash = ejbParametros.obtenEmpresasActivasPorParametro();
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>EMPRESAS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<CENTER>
			<table border="0" cellpadding="0" cellspacing="2" width="90%">
				<tr>
					<td colspan="4">&nbsp;</td>
				</tr>
				<tr>
				<%if(grupos2.size()>0){%>
					<td CLASS="instruccion" colspan="4"><center>SELECCIONE UNA EMPRESA</center></td>
				<%}else{%>
					<td CLASS="instruccion" colspan="4"><center>No se han creado empresas aún...</center></td>
				<%}%>
				</tr>
				<tr>
					<td colspan="4">&nbsp;</td>
				</tr>
				<tr>
				    <td>&nbsp;</td>
				    <td>&nbsp;</td>
					<td CLASS="instruccion"><center>
					<%if(ejecutivosCuenta.size()>0){
					if(!(objUsuario.getTipo()==5)){
					%>
					<a href="agregarGrupo.jsp"><img src="../imagenes/botonAgregar.gif" border="0" alt="Agregar Empresa"/></a>
					<%}}else{%>
					<a href="../operacionUsuarios/agregarUsuario2.jsp">Agregar Ejecutivo de Cuenta</a></center></td>
					<%}%>
				    <td>&nbsp;</td>
				</tr>
                <tr>
                    <td colspan="4">&nbsp;</td>
                </tr>
				<tr>
                    <form action="listaGrupos.jsp?ran=<%= Math.random() %>">
                        <td CLASS="instruccion">AÑO DE VIGENCIA</td>
                        <td>
                            <select name="anioVigencia" id="anioVigencia">
                                <option value="-1">Todos los Años</option>
                                <%
                                    for(int i = extremos[0]; i <= extremos[1]; i++)
                                    {
                                %>
                                <option value="<%= i %>" <% if(i == anioVigencia)out.print("selected=\"selected\""); %> ><%= i %></option>
                                <%
                                    }
                                %>
                            </select>
                            <%-- <input type="text" name="anioVigencia" id="anioVigencia" value="<%= anioVigencia %>" /> --%>
                        </td>
                        <td>
                            <a href="javascript:document.forms[0].submit()">
                                <img src="../imagenes/botonActualizar.gif" border="0" alt="Actualizar año"/>
                            </a>
                        </td>
                        <td>&nbsp;</td>
                    </form>
				</tr>
                <tr>
                    <td colspan="4">&nbsp;</td>
                </tr>
				<%for(int i=0;i<grupos2.size();i++)
                {
					ObjGrupo objGrupoAux = (ObjGrupo)grupos2.elementAt(i);
				%>
				<tr>
					<td><a href="seleccionGrupo.jsp?idGrupo=<%=objGrupoAux.getIdGrupo()%>"><IMG SRC="<%=dirInterno + nombresImagenes.get(""+objGrupoAux.getIdGrupo())%>" WIDTH="80" HEIGHT="40" BORDER=0 ALT=""></a></td>
                                        <td class="texto"><%if(null!=empresasActivasHash.get(""+objGrupoAux.getIdGrupo())){%>[Activa]<%}else{%>[Liquidada]<%}%></td>
                                        <td><a href="seleccionGrupo.jsp?idGrupo=<%=objGrupoAux.getIdGrupo()%>"><%=objGrupoAux.getNombre()%></a></td>
					<%if(!(objUsuario.getTipo()==5)||!(objUsuario.getTipo()==6))
                    {%>
					<td><div align="center"><a href="modificarGrupo.jsp?idGrupo=<%=objGrupoAux.getIdGrupo()%>"><IMG SRC="../imagenes/botonModificar.gif" BORDER="0" ALT=""></a></div></td>
                    <td><div align="center"><a href="borrarGrupo.jsp?idGrupo=<%=objGrupoAux.getIdGrupo()%>"><IMG SRC="../imagenes/botonEliminar.gif" BORDER="0" ALT=""></a></div></td>
                    <%}%>
				</tr>
				<%}%>
			</table>
			</CENTER>

			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
