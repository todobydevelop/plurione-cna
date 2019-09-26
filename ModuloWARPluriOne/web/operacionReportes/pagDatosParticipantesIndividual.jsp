<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.ejb.*,sis.dat.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>

<%
    ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
        
    if(objUsuario != null){
		ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
                if(request.getParameter("idGrupo")!=null){
                    objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")) );
                }

        Vector clientesA = new Vector();
        if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION ){
                clientesA =  new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuariosParaGrupo(sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION,objGrupo.getIdGrupo());
            }else{
              clientesA =  new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuariosParaGrupo(3,objGrupo.getIdGrupo());
        }

        String plan ="";
        if((String)session.getAttribute("plan") != null){
            plan=(String)session.getAttribute("plan");
        }else{
            plan=(String)request.getParameter("plan");
        }


		int idGrupo = objGrupo.getIdGrupo();
                Vector listaParticipantes = new Vector();
                if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION){
                    listaParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerParticipantesActDeUnGrupoSeg(idGrupo, plan,(String)session.getAttribute("PatronClasificacion"));
                }else{
                    listaParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerParticipantesActDeUnGrupo(idGrupo, plan);
		}
                ResourceBundle texto 	= ResourceBundle.getBundle("sis.pro.rutas");
		String dirWeb 			= texto.getString("dirWeb");
		String dirInterno 			= texto.getString("dirInterno");

        StringBuffer url = request.getRequestURL();
        url.delete(url.lastIndexOf("/"),url.length());
        url.delete(url.lastIndexOf("/"),url.length());
        String imagenesurl = url + "/imagenes/";
        imagenesurl = imagenesurl.replaceAll("fondosDeAhorroMonex","sistemaFondos");

        Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
        
        EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
        String parametroEmpresaJabil = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objGrupo.getIdGrupo(), 212);

        String etiquetaPatrimonial = "Patrimonial";
        String etiquetaOrdinaria = "Ordinaria";
        String etiquetaUniversitaria = "Universitaria";
        String etiquetaExtraordinaria = "Extraordinaria";

        if((parametroEmpresaJabil.equals("Si"))){ //Empresa tipo Jabil
            Hashtable parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());

            if((parametrosEtiquetas.get("1001"))!=null){
                etiquetaPatrimonial = (String)parametrosEtiquetas.get("1001");
            }
            if((parametrosEtiquetas.get("1002"))!=null){
                etiquetaOrdinaria = (String)parametrosEtiquetas.get("1002");
            }
            if((parametrosEtiquetas.get("1003"))!=null){
                etiquetaUniversitaria = (String)parametrosEtiquetas.get("1003");
            }
            if((parametrosEtiquetas.get("1026"))!=null){
                etiquetaExtraordinaria = (String)parametrosEtiquetas.get("1026");
            }
        }

    if("xls".equals(request.getParameter("descarga"))){
        response.setContentType("application/vnd.ms-excel");
	response.setHeader("Content-Disposition","attachment; filename=\"loginYPassword.xls\"");
    }else{
	response.setContentType("text/html");
    }

%>

<%if(request.getParameter("descarga") == null){%>
<link rel="stylesheet" href="../general.css">
<%}%>
<script src="../popcalendar.js" ></script>
<title>Reporte de Login y Password</title>
<%if(request.getParameter("descarga") == null){%>
<table width="100%" height="1">
    
<tr>
    <td>
        <IMG src="../imagenes/logos/plecaSuperior.gif" width="770" height="38" >
    </td>
</tr>
<TR>
    <TD width="18%"><IMG src="<%=imagenesurl+"logoPluri.gif"%>"  alt=""></TD>
</TR>
</table>
<%}%>
<CENTER>
    <TABLE width="80%" BGCOLOR="#0089CF">
        <tr>
                        <%if(request.getParameter("descarga") == null){%>
                        <TD rowspan="<%=clientesA.size()*4%>" BGCOLOR="#FFFFFF" CLASS="lista" align="center"><IMG SRC="<%=dirInterno + nombresImagenes.get(""+objGrupo.getIdGrupo())%>" WIDTH="80" HEIGHT="40" BORDER=0 ALT=""></TD>
			<%}else{%>
                        <TD rowspan="<%=clientesA.size()*4%>" BGCOLOR="#FFFFFF" CLASS="lista" align="center"></TD>
                        <%}%>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">EMPRESA</TD>
			<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objGrupo.getNombre()%></TD>
		</tr>
        <%for (int i = 0; i < clientesA.size(); i++){
    		ObjUsuario objUsuarioAux = (ObjUsuario)clientesA.elementAt(i);
                DatInformacionUsuario dif = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerInformacionUsuario(objUsuarioAux.getIdUsuario());
		if(!(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION)){
                %>

		<tr>
    		<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="left">Login:</TD>
			<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objUsuarioAux.getLogin()%></TD>
		</tr>
		<tr>
        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="left">Password:</TD>
            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objUsuarioAux.getPassword()%></TD>
		</tr>
                
        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="left">Password Operacion:</TD>
            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=dif.getClaveOperacion()%></TD>
		</tr>
                <%}%>
        <%}%>
    </TABLE>
</CENTER>
<CENTER>
<TABLE width="90%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DATOS DE PARTICIPANTES - <%=objGrupo.getNombre() %></B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
		<CENTER>
                <% 
                    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
                    DigitoVerificador digitoVerificador = new DigitoVerificador();
                    
                %>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="95%">
                    <TR>
                            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">#</TD>
                            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">ID</TD>
                            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Clave</TD>
                            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre</TD>
                            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">RFC</TD>
                            <%if(parametros.get("59").equals("3")) {%>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Referencia 1</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Referencia 2</TD>
                            <%}%>
                            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Login</TD>
                            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Password</TD>
                            <%if(parametroEmpresaJabil.equals("Si")){%>
                            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><%=etiquetaPatrimonial%></TD>
                            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><%=etiquetaOrdinaria%></TD>
                            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><%=etiquetaUniversitaria%></TD>
                            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><%=etiquetaExtraordinaria%></TD>
                            <%}%>
                    </TR>
                    <%
                    if (parametros.get("185").equals("No")){ //Si NO se usa Clasificacion por Códigos
                        for(int i=0;i<listaParticipantes.size();i++){
                        ObjParticipante op = (ObjParticipante)listaParticipantes.elementAt(i);%>
			<tr>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=i+1 %></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getIdParticipante()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getClave() %></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getNombre() %></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getRfc() %></TD>
                                <%if(parametros.get("59").equals("3")) {
                                        String claveReferencia = "0" + digitoVerificador.completaReferencia((String)parametros.get("7")); 
                                        String claveReferencia2 = "";
                                        if(((String)parametros.get("75")).equals("idParticipante")) claveReferencia2 = digitoVerificador.obtenReferenciaConDigito(""+op.getIdParticipante());
                                        else if(((String)parametros.get("75")).equals("claveParticipante")) claveReferencia2 = digitoVerificador.obtenReferenciaConDigito(op.getClave());
                                        if(((String)parametros.get("77")).equals("1")) claveReferencia+=claveReferencia2;
                                %>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=claveReferencia%></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getSpei()%></TD>
                                <%}%>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getLogin() %></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getPassword() %></TD>
                                <%if(parametroEmpresaJabil.equals("Si")){%>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=epr.buscaInformacionDeParticipante(op.getClave(), objGrupo.getIdGrupo(), plan, 48)%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=epr.buscaInformacionDeParticipante(op.getClave(), objGrupo.getIdGrupo(), plan, 49)%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=epr.buscaInformacionDeParticipante(op.getClave(), objGrupo.getIdGrupo(), plan, 50)%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=epr.buscaInformacionDeParticipante(op.getClave(), objGrupo.getIdGrupo(), plan, 51)%></TD>
                                <%}%>
			</tr>
                        <%}
                    
                    }else if(parametros.get("185").equals("Si")){ //Si se usa la Clasificacion por Códigos
                        EjbGruposRemote ejbGruposRemote = new sis.ejb.AccesoEJB().inicializaEjbGrupos();
                        Hashtable htTipoClasificacion = ejbGruposRemote.traerTiposClasificacion();
                        ObjTipoClasificacion objTipoClasificacion1 = (ObjTipoClasificacion)htTipoClasificacion.get("1");
                        ObjTipoClasificacion objTipoClasificacion2 = (ObjTipoClasificacion)htTipoClasificacion.get("2");
                        ObjTipoClasificacion objTipoClasificacion3 = (ObjTipoClasificacion)htTipoClasificacion.get("3");
                        ObjTipoClasificacion objTipoClasificacion4 = (ObjTipoClasificacion)htTipoClasificacion.get("4");
                        ObjTipoClasificacion objTipoClasificacion5 = (ObjTipoClasificacion)htTipoClasificacion.get("5");
                        ObjTipoClasificacion objTipoClasificacion6 = (ObjTipoClasificacion)htTipoClasificacion.get("6");
                        Vector nivelUno = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion1.getId(), 0);
                        
                        String codigo1="", codigo2="", codigo3="", codigo4="", codigo5="", codigo6="";
                        
                        //System.out.println("nivelUno.size():"+nivelUno.size());
                        for(int i1=0;i1<nivelUno.size();i1++){
                            ObjClasificacion oc1 = new ObjClasificacion();
                            oc1 = (ObjClasificacion) (nivelUno.elementAt(i1));
                            codigo1 = oc1.getCodigo()+".0.0.0.0.0.";
                            %><tr><td colspan="7" style="font-size:x-small">>> Region: <%=oc1.getDescripcion()%></td></tr><%
                            Vector listaParticipantesNivel2 = new Vector();
                            for(int j1=0;j1<listaParticipantes.size();j1++){
                                ObjParticipante op = (ObjParticipante)listaParticipantes.elementAt(j1);
                                //System.out.println(codigo1+" - "+op.getPasswordOriginal());
                                if (codigo1.equals(op.getPasswordOriginal())){%>
                                    <tr>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"> - </TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getIdParticipante()%></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getClave() %></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getNombre() %></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getRfc() %></TD>
                                        <%if(parametros.get("59").equals("3")) {
                                            String claveReferencia = "0" + digitoVerificador.completaReferencia((String)parametros.get("7")); 
                                            String claveReferencia2 = "";
                                            if(((String)parametros.get("75")).equals("idParticipante")) claveReferencia2 = digitoVerificador.obtenReferenciaConDigito(""+op.getIdParticipante());
                                            else if(((String)parametros.get("75")).equals("claveParticipante")) claveReferencia2 = digitoVerificador.obtenReferenciaConDigito(op.getClave());
                                            if(((String)parametros.get("77")).equals("1")) claveReferencia+=claveReferencia2;
                                        %>
                                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=claveReferencia%></TD>
                                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getSpei()%></TD>
                                        <%}%>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getLogin() %></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getPassword() %></TD>
                                    </tr>
                                    <%
                                }else{
                                    listaParticipantesNivel2.add(op);
                                }
                            }
                            Vector nivelDos = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion2.getId(), oc1.getId());
                            if (nivelDos.size()>0){
                                //System.out.println("nivelDos.size():"+nivelDos.size());
                                for(int i2=0;i2<nivelDos.size();i2++){
                                    ObjClasificacion oc2 = new ObjClasificacion();
                                    oc2 = (ObjClasificacion) (nivelDos.elementAt(i2));
                                    codigo2 = oc1.getCodigo()+"."+oc2.getCodigo()+".0.0.0.0.";
                                    %><tr><td colspan="7" style="font-size:x-small">>> Region: <%=oc1.getDescripcion()%>>> Sucursal: <%=oc2.getDescripcion()%></td></tr><%
                                    Vector listaParticipantesNivel3 = new Vector();
                                    for(int j2=0;j2<listaParticipantesNivel2.size();j2++){
                                        ObjParticipante op = (ObjParticipante)listaParticipantesNivel2.elementAt(j2);
                                        //System.out.println(codigo2+" - "+op.getPasswordOriginal());
                                        if (codigo2.equals(op.getPasswordOriginal())){%>
                                            <tr>
                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"> - </TD>
                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getIdParticipante()%></TD>
                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getClave() %></TD>
                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getNombre() %></TD>
                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getRfc() %></TD>
                                                <%if(parametros.get("59").equals("3")) {
                                                    String claveReferencia = "0" + digitoVerificador.completaReferencia((String)parametros.get("7")); 
                                                    String claveReferencia2 = "";
                                                    if(((String)parametros.get("75")).equals("idParticipante")) claveReferencia2 = digitoVerificador.obtenReferenciaConDigito(""+op.getIdParticipante());
                                                    else if(((String)parametros.get("75")).equals("claveParticipante")) claveReferencia2 = digitoVerificador.obtenReferenciaConDigito(op.getClave());
                                                    if(((String)parametros.get("77")).equals("1")) claveReferencia+=claveReferencia2;
                                                %>
                                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=claveReferencia%></TD>
                                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getSpei()%></TD>
                                                <%}%>
                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getLogin() %></TD>
                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getPassword() %></TD>
                                            </tr>
                                            <%
                                        }else{
                                            listaParticipantesNivel3.add(op);
                                        }
                                    }
                                    Vector nivelTres = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion3.getId(), oc2.getId());
                                    if (nivelTres.size()>0){
                                        //System.out.println("nivelTres.size():"+nivelTres.size());
                                        for(int i3=0;i3<nivelTres.size();i3++){
                                            ObjClasificacion oc3 = new ObjClasificacion();
                                            oc3 = (ObjClasificacion) (nivelTres.elementAt(i3));
                                            codigo3 = oc1.getCodigo()+"."+oc2.getCodigo()+"."+oc3.getCodigo()+".0.0.0.";
                                            %><tr><td colspan="7" style="font-size:x-small">>> Region: <%=oc1.getDescripcion()%>>> Sucursal: <%=oc2.getDescripcion()%>>> Segmento <%=oc3.getIdTipoClasificacion()%>: <%=oc3.getDescripcion()%></td></tr><%
                                            Vector listaParticipantesNivel4 = new Vector();
                                            for(int j3=0;j3<listaParticipantesNivel3.size();j3++){
                                                ObjParticipante op = (ObjParticipante)listaParticipantesNivel3.elementAt(j3);
                                                //System.out.println(codigo3+" - "+op.getPasswordOriginal());
                                                if (codigo3.equals(op.getPasswordOriginal())){%>
                                                    <tr>
                                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"> - </TD>
                                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getIdParticipante()%></TD>
                                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getClave() %></TD>
                                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getNombre() %></TD>
                                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getRfc() %></TD>
                                                        <%if(parametros.get("59").equals("3")) {
                                                            String claveReferencia = "0" + digitoVerificador.completaReferencia((String)parametros.get("7")); 
                                                            String claveReferencia2 = "";
                                                            if(((String)parametros.get("75")).equals("idParticipante")) claveReferencia2 = digitoVerificador.obtenReferenciaConDigito(""+op.getIdParticipante());
                                                            else if(((String)parametros.get("75")).equals("claveParticipante")) claveReferencia2 = digitoVerificador.obtenReferenciaConDigito(op.getClave());
                                                            if(((String)parametros.get("77")).equals("1")) claveReferencia+=claveReferencia2;
                                                        %>
                                                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=claveReferencia%></TD>
                                                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getSpei()%></TD>
                                                        <%}%>
                                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getLogin() %></TD>
                                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getPassword() %></TD>
                                                    </tr>
                                                    <%
                                                }else{
                                                    listaParticipantesNivel4.add(op);
                                                }
                                            }
                                            Vector nivelCuatro = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion4.getId(), oc3.getId());
                                            if (nivelCuatro.size()>0){
                                                //System.out.println("nivelCuatro.size():"+nivelCuatro.size());
                                                for(int i4=0;i4<nivelCuatro.size();i4++){
                                                    ObjClasificacion oc4 = new ObjClasificacion();
                                                    oc4 = (ObjClasificacion) (nivelCuatro.elementAt(i4));
                                                    codigo4 = oc1.getCodigo()+"."+oc2.getCodigo()+"."+oc3.getCodigo()+"."+oc4.getCodigo()+".0.0.";
                                                    %><tr><td colspan="7" style="font-size:x-small">>> Region: <%=oc1.getDescripcion()%>>> Sucursal: <%=oc2.getDescripcion()%>>> Segmento <%=oc3.getIdTipoClasificacion()%>: <%=oc3.getDescripcion()%>>> Segmento <%=oc4.getIdTipoClasificacion()%>: <%=oc4.getDescripcion()%></td></tr><%
                                                    Vector listaParticipantesNivel5 = new Vector();
                                                    for(int j4=0;j4<listaParticipantesNivel4.size();j4++){
                                                        ObjParticipante op = (ObjParticipante)listaParticipantesNivel4.elementAt(j4);
                                                        //System.out.println(codigo4+" - "+op.getPasswordOriginal());
                                                        if (codigo4.equals(op.getPasswordOriginal())){%>
                                                            <tr>
                                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"> - </TD>
                                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getIdParticipante()%></TD>
                                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getClave() %></TD>
                                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getNombre() %></TD>
                                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getRfc() %></TD>
                                                                <%if(parametros.get("59").equals("3")) {
                                                                    String claveReferencia = "0" + digitoVerificador.completaReferencia((String)parametros.get("7")); 
                                                                    String claveReferencia2 = "";
                                                                    if(((String)parametros.get("75")).equals("idParticipante")) claveReferencia2 = digitoVerificador.obtenReferenciaConDigito(""+op.getIdParticipante());
                                                                    else if(((String)parametros.get("75")).equals("claveParticipante")) claveReferencia2 = digitoVerificador.obtenReferenciaConDigito(op.getClave());
                                                                    if(((String)parametros.get("77")).equals("1")) claveReferencia+=claveReferencia2;
                                                                %>
                                                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=claveReferencia%></TD>
                                                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getSpei()%></TD>
                                                                <%}%>
                                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getLogin() %></TD>
                                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getPassword() %></TD>
                                                            </tr>
                                                            <%
                                                        }else{
                                                            listaParticipantesNivel5.add(op);
                                                        }
                                                    }
                                                    Vector nivelCinco = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion5.getId(), oc4.getId());
                                                    if (nivelCinco.size()>0){
                                                        //System.out.println("nivelCinco.size():"+nivelCinco.size());
                                                        for(int i5=0;i5<nivelCinco.size();i5++){
                                                            ObjClasificacion oc5 = new ObjClasificacion();
                                                            oc5 = (ObjClasificacion) (nivelCinco.elementAt(i5));
                                                            codigo5 = oc1.getCodigo()+"."+oc2.getCodigo()+"."+oc3.getCodigo()+"."+oc4.getCodigo()+"."+oc5.getCodigo()+".0.";
                                                            %><tr><td colspan="7" style="font-size:x-small">>> Region: <%=oc1.getDescripcion()%>>> Sucursal: <%=oc2.getDescripcion()%>>> Segmento <%=oc3.getIdTipoClasificacion()%>: <%=oc3.getDescripcion()%>>> Segmento <%=oc4.getIdTipoClasificacion()%>: <%=oc4.getDescripcion()%>>> Segmento <%=oc5.getIdTipoClasificacion()%>: <%=oc5.getDescripcion()%></td></tr><%
                                                            Vector listaParticipantesNivel6 = new Vector();
                                                            for(int j5=0;j5<listaParticipantesNivel5.size();j5++){
                                                                ObjParticipante op = (ObjParticipante)listaParticipantesNivel5.elementAt(j5);
                                                                //System.out.println(codigo5+" - "+op.getPasswordOriginal());
                                                                if (codigo5.equals(op.getPasswordOriginal())){%>
                                                                    <tr>
                                                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"> - </TD>
                                                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getIdParticipante()%></TD>
                                                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getClave() %></TD>
                                                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getNombre() %></TD>
                                                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getRfc() %></TD>
                                                                        <%if(parametros.get("59").equals("3")) {
                                                                            String claveReferencia = "0" + digitoVerificador.completaReferencia((String)parametros.get("7")); 
                                                                            String claveReferencia2 = "";
                                                                            if(((String)parametros.get("75")).equals("idParticipante")) claveReferencia2 = digitoVerificador.obtenReferenciaConDigito(""+op.getIdParticipante());
                                                                            else if(((String)parametros.get("75")).equals("claveParticipante")) claveReferencia2 = digitoVerificador.obtenReferenciaConDigito(op.getClave());
                                                                            if(((String)parametros.get("77")).equals("1")) claveReferencia+=claveReferencia2;
                                                                        %>
                                                                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=claveReferencia%></TD>
                                                                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getSpei()%></TD>
                                                                        <%}%>
                                                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getLogin() %></TD>
                                                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getPassword() %></TD>
                                                                    </tr>
                                                                    <%
                                                                }else{
                                                                    listaParticipantesNivel6.add(op);
                                                                }
                                                            }
                                                            Vector nivelSeis = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion6.getId(), oc5.getId());
                                                            if (nivelSeis.size()>0){
                                                                //System.out.println("nivelSeis.size():"+nivelSeis.size());
                                                                for(int i6=0;i6<nivelSeis.size();i6++){
                                                                    ObjClasificacion oc6 = new ObjClasificacion();
                                                                    oc6 = (ObjClasificacion) (nivelSeis.elementAt(i6));
                                                                    codigo6 = oc1.getCodigo()+"."+oc2.getCodigo()+"."+oc3.getCodigo()+"."+oc4.getCodigo()+"."+oc5.getCodigo()+"."+oc6.getCodigo()+".";
                                                                    %><tr><td colspan="7" style="font-size:x-small">>> Region: <%=oc1.getDescripcion()%>>> Sucursal: <%=oc2.getDescripcion()%>>> Segmento <%=oc3.getIdTipoClasificacion()%>: <%=oc3.getDescripcion()%>>> Segmento <%=oc4.getIdTipoClasificacion()%>: <%=oc4.getDescripcion()%>>> Segmento <%=oc5.getIdTipoClasificacion()%>: <%=oc5.getDescripcion()%>>> Segmento <%=oc6.getIdTipoClasificacion()%>: <%=oc6.getDescripcion()%></td></tr><%
                                                                    for(int j6=0;j6<listaParticipantesNivel6.size();j6++){
                                                                        ObjParticipante op = (ObjParticipante)listaParticipantesNivel6.elementAt(j6);
                                                                        //System.out.println(codigo6+" - "+op.getPasswordOriginal());
                                                                        if (codigo6.equals(op.getPasswordOriginal())){%>
                                                                            <tr>
                                                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"> - </TD>
                                                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getIdParticipante()%></TD>
                                                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getClave() %></TD>
                                                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getNombre() %></TD>
                                                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getRfc() %></TD>
                                                                                <%if(parametros.get("59").equals("3")) {
                                                                                    String claveReferencia = "0" + digitoVerificador.completaReferencia((String)parametros.get("7")); 
                                                                                    String claveReferencia2 = "";
                                                                                    if(((String)parametros.get("75")).equals("idParticipante")) claveReferencia2 = digitoVerificador.obtenReferenciaConDigito(""+op.getIdParticipante());
                                                                                    else if(((String)parametros.get("75")).equals("claveParticipante")) claveReferencia2 = digitoVerificador.obtenReferenciaConDigito(op.getClave());
                                                                                    if(((String)parametros.get("77")).equals("1")) claveReferencia+=claveReferencia2;
                                                                                %>
                                                                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=claveReferencia%></TD>
                                                                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getSpei()%></TD>
                                                                                <%}%>
                                                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getLogin() %></TD>
                                                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getPassword() %></TD>
                                                                            </tr>
                                                                            <%
                                                                        }
                                                                    }
                                                                }
                                                            } //Termina nivelSeis
                                                        }
                                                    } //Termina nivelCinco
                                                }
                                            } //Termina nivelCuatro
                                        }
                                    } //Termina nivelTres
                                }
                            } //Termina nivelDos
                        } //Termina nivelUno
                        %>
                    <%}%>
                </TABLE>
		</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>