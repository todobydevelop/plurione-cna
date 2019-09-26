</center><BR></TD></TR></TABLE></TD></TR><BR><TR>
	<TD HEIGHT="10" BGCOLOR="#FFFFFF" CLASS="Titulos" COLSPAN="3">
		<object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=7,0,0,0" width="1024" height="32" id="menuAbajo" align="middle">
			<param name="allowScriptAccess" value="sameDomain"/>
			<param name="movie" value="../operacion/menuAbajo.swf"/>
			<param name="quality" value="high"/>
			<param name="salign" value="l"/>
			<param name="bgcolor" value="#<%=colorFondoMenuAbajo%>"/>
			<embed
				src="../clientes/menuAbajo.swf"
				quality="high"
				salign="l"
				bgcolor="#<%=colorFondoMenuAbajo%>"
				width="1024"
				height="32"
				name="menuArriba"
				align="middle"
				allowScriptAccess="sameDomain"
				type="application/x-shockwave-flash"
				pluginspage="http://www.macromedia.com/go/getflashplayer"/>
		</object>
	</TD>
</TR>
</TABLE></body></html><%
} else {
//	session.setMaxInactiveInterval(10);
	response.sendRedirect("../clientes/entradaUsuario.jsp");
	%>
<%}%>
