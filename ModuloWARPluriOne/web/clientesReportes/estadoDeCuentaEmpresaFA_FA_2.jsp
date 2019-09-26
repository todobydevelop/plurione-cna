<%@page language="java" import="sis.obj.*,sis.neg.*,sis.ejb.*, java.util.*,java.text.*"%>

<%
            int colSpanApo = Integer.parseInt((String)request.getParameter("colSpanApo"));
            int colSpanInt = Integer.parseInt((String)request.getParameter("colSpanInt"));
            boolean isSolectron = (Boolean.valueOf((String)request.getParameter("isSolectron"))).booleanValue();
            int colSpanTotalRecibido = Integer.parseInt((String)request.getParameter("colSpanTotalRecibido"));
            int colSpanPre = Integer.parseInt((String)request.getParameter("colSpanPre"));
            int colSpanComisiones = Integer.parseInt((String)request.getParameter("colSpanComisiones"));
            int colSpanPrimas = Integer.parseInt((String)request.getParameter("colSpanPrimas"));
            int colSpanRet = Integer.parseInt((String)request.getParameter("colSpanRet"));
            int idGrupo = Integer.parseInt((String)request.getParameter("idGrupo"));
            int colSpanMovs = Integer.parseInt((String)request.getParameter("colSpanMovs"));
            int valorColspan = Integer.parseInt((String)request.getParameter("valorColspan"));
            long fechaSeleccionada = Long.parseLong((String)request.getParameter("fechaSeleccionada"));
            long fechaFinFondo = Long.parseLong((String)request.getParameter("fechaFinFondo"));
            String plan = (String)request.getParameter("plan");
            String validacion = (String)request.getParameter("validacion");
            String op = (String)request.getParameter("op");
            String colspanLiq = (String)request.getParameter("colspanLiq");


            ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
            ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
            if(request.getParameter("idGrupo")!=null){
                    objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")) );
            }

            Hashtable parametros		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
            String valoresReporte		= (String)parametros.get("11");


            String cadFechaInicio = (String)request.getParameter("cadFechaInicio");
    String cadFechaFin = (String)request.getParameter("cadFechaFin");

            String ap1 = (String)request.getParameter("ap1");
            String ap2 = (String)request.getParameter("ap2");
            String ap3 = (String)request.getParameter("ap3");
            String ap4 = (String)request.getParameter("ap4");

    String paramClasificacion = (String)parametros.get("93");
     String clasificacionActual;
     
     /////String clasificacionActualComprobacion;
     /////String clasificacionActualComprobacionPrevia;
     /////String clasificacionActualComprobacionPrevia2;
     /////String clasificacionActualComprobacionPrevia3;

        String clasificacionPrevia;
        String clasificacionPrevia2;
        String clasificacionPrevia3;
        String cadenaClasificacion;
        int contadorSubtotales = 0;

          sis.ejb.EjbCuentasRemote ecr = new sis.ejb.AccesoEJB().inicializaEjbCuentas();

        double fondoDeContingenciaPositivo = ecr.obtenerMontoCuentaEmpresaPorPeriodo(objGrupo.getIdGrupo(),4,sis.neg.NegConstantes.DefinicionMovimientos.Positivo.getValor(),0,fechaSeleccionada);
        double fondoDeContingenciaNegativo = Math.abs(ecr.obtenerMontoCuentaEmpresaPorPeriodo(objGrupo.getIdGrupo(),4,sis.neg.NegConstantes.DefinicionMovimientos.Negativo.getValor(),0,fechaSeleccionada));
        double fondoDeContingencia  = fondoDeContingenciaPositivo - fondoDeContingenciaNegativo;
        double comisionesDispersion    = 0;
        double premioAlAhorro       = ecr.consultarCuentaEmpresa(objGrupo.getIdGrupo(),5);
        double interesSolectron=0;

    String color="";
	String borderColor = "";
	int j=0;

    String tipoArchivoAportacion = (String)parametros.get("59");
    String mostrarComentario = (String)parametros.get("139");
        String comentario=(String)parametros.get("140");
        
        boolean esCajaFlex = tipoArchivoAportacion.equals("3");

        boolean sePublicanExt = false;
        if(objUsuario.getTipo()==3 || objUsuario.getTipo()==4){
             if(((String)parametros.get("164")).equals("No")){//Si no hay confidencialidad
                sePublicanExt=true;
             }
        }else{
            sePublicanExt=true;
        }
        
        
        //if((esCajaFlex && valoresReporte.charAt(23)=='1' && ((String)parametros.get("164")).equals("No"))|((valoresReporte.charAt(23)=='1')&&plan.equals("4"))) colSpanApo++;
        //if((esCajaFlex && valoresReporte.charAt(24)=='1' && ((String)parametros.get("164")).equals("No"))|((valoresReporte.charAt(24)=='1')&&plan.equals("4"))) colSpanInt++;

    	Vector cuentasActivas = null;
	Vector cuentasInactivas = null;
	ObjSaldosMovimientosFA totalesActivos = null;
	ObjSaldosMovimientosFA totalesInactivos = null;

        Hashtable totalesParticipante = null;
        EjbReporteFiniquitoRemote erfr = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito();
	EjbMovimientosRemote ejbMovimientos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();

        Hashtable totalesParticipanteDiaDespues = null;
        Vector cuentasActivasDiaDespues = null;
        ObjSaldosMovimientosFA totalesActivosDiaDespues = null;

        Vector tipoDeMovimientos = (Vector)ejbMovimientos.obtieneTipoDeMovimientos(objGrupo.getIdGrupo(),plan);

        String segmentacionTemp = "%";

        if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION){
            segmentacionTemp = (String)session.getAttribute("PatronClasificacion");
        }
        //System.out.println("segmentacionTemp: " + segmentacionTemp);

        totalesParticipante		= new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().obtenSaldosParticipanteAFecha(sis.neg.HerramientasFecha.obtenFinDia(fechaSeleccionada),objGrupo.getIdGrupo(),plan,objUsuario.getTipo(),parametros,cadFechaInicio,cadFechaFin,segmentacionTemp);
	cuentasActivas			= (Vector)totalesParticipante.get("cuentasActivas");
	cuentasInactivas		= (Vector)totalesParticipante.get("cuentasInactivas");
	totalesActivos			= (ObjSaldosMovimientosFA)totalesParticipante.get("totalesActivos");
	totalesInactivos		= (ObjSaldosMovimientosFA)totalesParticipante.get("totalesInactivos");
        
        
    ObjSaldosMovimientosFA totalesSubActivos = new ObjSaldosMovimientosFA();
    ObjSaldosMovimientosFA totalesSubInactivos = new ObjSaldosMovimientosFA();
    ObjSaldosMovimientosFA totalesRegion = new ObjSaldosMovimientosFA();
    
    int contadorParticipantes = 0;

        //Numero de segmentos
            String segmentosS = "";
            int numeroSegmentosS = 0;
            
    String estatus = "";
    String regionAnterior = "";
    ObjSaldosMovimientosFA etiquetasTemp =  new ObjSaldosMovimientosFA();
    boolean acumulaRegion = true;
%>

<%if(cuentasInactivas.size()>=1){
    totalesRegion = new ObjSaldosMovimientosFA();
	valorColspan++;%>
<br><br><br><p align="center" class="imprimir_movimientos_negrita">RESUMEN POR EMPLEADO LIQUIDADO</p>

<table  class="tabla_borde" border="0"  width="100%" cellspacing="0" >
	<tr>
    <%if(((String)parametros.get("143")).equals("Si")){%>
    <td rowspan="2"  bgcolor="#1369A2" align="center" class="imprimir_titulos">#</td>
    <%}%>
	<td rowspan="2"  bgcolor="#1369A2" align="center" class="imprimir_titulos">N&uacute;mero de Empleado </td>
	<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Nombre del Participante</td>
	<%if(((String)parametros.get("59")).equals("3") | ((String)parametros.get("59")).equals("4")){%>
	<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Estatus</td>
	<%}%>
    <%if(colSpanApo>0){%>
		<td colspan="<%=colSpanApo%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">APORTACIONES</td>
    <%}%>


	<%if(colSpanInt>0){%>
	 <% if (isSolectron){%>
	  	<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center"class="imprimir_titulos">INTERESES</td>
	 <% colSpanInt=1; }else{%>
		<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center"class="imprimir_titulos">INTERESES DEVENGADOS</td>
	<%}%>
    <%}if(colSpanTotalRecibido>0){%>
	<td colspan="<%=colSpanTotalRecibido%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">TOTAL RECIBIDO</td>
	<%}%>
    <td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">SALDO FINAL INGRESOS</td>
    <%if(colSpanPre>0){%>
    <%if(((String)(parametros.get("199"))).equals("No")){%>
		<td colspan="<%=colSpanPre%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">PRESTAMOS</td>
    <%} else {%>
		<td colspan="<%=colSpanPre-1%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">PRESTAMOS</td>
    <%}%>
    <%}if(colSpanComisiones>0){%>
    <%if(((String)(parametros.get("199"))).equals("No")){%>
		<td colspan="<%=colSpanComisiones%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">COMISIONES</td>
    <%} else {%>
		<td colspan="<%=colSpanComisiones+1%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">COMISIONES</td>
    <%}%>
    <%}if(colSpanPrimas>0){%>
		<td colspan="<%=colSpanPrimas%>" bgcolor="#1369A2" rowspan="2" align="center" class="imprimir_titulos">PRIMA SEGURO DE VIDA</td>
    <%}if(colSpanRet>0){%>
		<td colspan="<%=(plan.equals("3")?colSpanRet:colSpanRet)%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">RETIROS</td>
    <%}if(colSpanMovs>0){%>
    <td colspan="<%=colSpanMovs%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">MOVIMIENTOS EN TRANSITO</td>
    <%}	if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
	<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">SALDO FINAL EGRESOS</td>
	<%if(valoresReporte.charAt(40)=='1'){%>
	<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">SALDO</td>
	<%}}%>
	<%if(valoresReporte.charAt(41)=='1'){%>
	<%if(parametros.get("25").equals("No")){%>
		<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Saldo total a liquidar</td>
	<%}else{%>
		<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Saldo total a liquidar</td>
	<%}}%>
	<%if(valoresReporte.charAt(42)=='1'){%>
	<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Fecha de Liquidacion</td>
   	<%}%>
        <%if(((String)parametros.get("155")).equals("1") & ((String)parametros.get("178")).equals("Si")){%>
        <td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">PORCENTAJE DE INVERSION</td>
        <%}%>
	</tr>
	<tr>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap1%></td>
		<%} if(valoresReporte.charAt(2)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap2%></td>
		<%} if(valoresReporte.charAt(4)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap3%></td>
		<%}if( ((tipoArchivoAportacion).equals("3") | (tipoArchivoAportacion).equals("6"))  && valoresReporte.charAt(23)=='1' && ((String)parametros.get("164")).equals("No")){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap4%></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<%}%>
		<% if (isSolectron){ %>
 		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		 <%valorColspan++;}else{%>
		<%  if(valoresReporte.charAt(1)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap1%></td>
		<%} if(valoresReporte.charAt(3)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap2%></td>
		<%} if(valoresReporte.charAt(5)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap3%></td>
		<%}if(((tipoArchivoAportacion).equals("3") | (tipoArchivoAportacion).equals("6"))  && valoresReporte.charAt(24)=='1' && ((String)parametros.get("164")).equals("No")){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap4%></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<%}%>
		<%}%>

		<%if(valoresReporte.charAt(21)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Intereses recibidos por Prestamos</td>
		<%} if(valoresReporte.charAt(19)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Pago Excedido</td>
		<%} if(valoresReporte.charAt(20)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Interés de Pago Excedido</td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Intereses recibidos por Liquidaciones</td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Premio al Ahorro</td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<%} if(valoresReporte.charAt(8)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Prestamos</td>
		<%} if(valoresReporte.charAt(9)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Interés sobre Prestamos</td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Comisión de Préstamo</td>
                    <%}%>
		<%} if(valoresReporte.charAt(11)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Pago Capital</td>
		<%} if(valoresReporte.charAt(12)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Pago Intereses</td>
		<%} if(valoresReporte.charAt(13)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total Pagos</td>
		<%} if(valoresReporte.charAt(25)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<%} if(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3") && ((String)parametros.get("164")).equals("No")){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Depósito <%=ap4%></td>
		<%valorColspan++; }if(valoresReporte.charAt(37)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=(String)parametros.get("206")%></td>
		<%valorColspan++; }if(valoresReporte.charAt(54)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=(String)parametros.get("207")%></td>
		<%valorColspan++; }if(valoresReporte.charAt(55)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=(String)parametros.get("208")%></td>
		<%valorColspan++; }if(valoresReporte.charAt(56)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=(String)parametros.get("209")%></td>
		<%valorColspan++; }if(valoresReporte.charAt(57)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=(String)parametros.get("210")%></td>
		<%valorColspan++; } if(valoresReporte.charAt(39)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Retiro</td>
		<%valorColspan++; } if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Préstamo</td>
                    <%}%>
                <%valorColspan++; } if(valoresReporte.charAt(36)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Liquidación</td>
		<%valorColspan++; }if(valoresReporte.charAt(35)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<%valorColspan++; } if(valoresReporte.charAt(14)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap1%></td>
		<%} if(valoresReporte.charAt(15)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap2%></td>
		<%} if(valoresReporte.charAt(22)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap3%></td>
		<%} if(valoresReporte.charAt(43)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Pago Excedido</td>
		<%} if(valoresReporte.charAt(32)=='1' & ((String)parametros.get("59")).equals("3") && ((String)parametros.get("164")).equals("No")){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap4%></td>
		<%}
                
                if(valoresReporte.charAt(47)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses <%=ap1%></td>
		<%} if(valoresReporte.charAt(48)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses <%=ap2%></td>
		<%} if(valoresReporte.charAt(49)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses <%=ap3%></td>
		<%} if(valoresReporte.charAt(50)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses Pago Excedido</td>
		<%} if(valoresReporte.charAt(51)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses Rec. por Pr&eacute;stamos</td>
		<%} if(valoresReporte.charAt(52)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses Rec. por Liquidaci&oacute;n</td>
		<%} if(valoresReporte.charAt(53)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Premio al Ahorro</td>
		<%}

                if(valoresReporte.charAt(16)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<%}	if(valoresReporte.charAt(17)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Capital</td>
		<%} if(valoresReporte.charAt(18)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Intereses</td>
		<%}%>
	</tr>
	<%valorColspan++;%>
	<%
    clasificacionPrevia = "";
    clasificacionPrevia = " ";
    clasificacionPrevia2 = " ";
    clasificacionPrevia3 = " ";

    /////clasificacionActualComprobacion = " ";
    /////clasificacionActualComprobacionPrevia = " ";
    /////clasificacionActualComprobacionPrevia2 = " ";
    /////clasificacionActualComprobacionPrevia3 = " ";

    contadorSubtotales = 0;
    contadorParticipantes = 0;
	for(int i=0;i<cuentasInactivas.size();i++){
		ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)cuentasInactivas.elementAt(i);

	if(((String)parametros.get("59")).equals("4")){
		if(osmfa.estatus==3){
			estatus = "Normal";
		}else if(osmfa.estatus==311){
			estatus = "Fallecimiento";
		}else if(osmfa.estatus==301){
			estatus = "Baja en la entidad donde presta servicios";
		}else if(osmfa.estatus==302){
			estatus = "Transferencia a otra entidad";
		}else if(osmfa.estatus==303){
			estatus = "Renuncia al Plan";
		}else if(osmfa.estatus==304){
			estatus = "Promoción a nivel mas alto";
		}else if(osmfa.estatus==305){
			estatus = "Licencia sin goce de sueldo";
		}else if(osmfa.estatus==306){
			estatus = "Enfermedad que cauce que el trabajador deje de pecibir salario";
		}else if(osmfa.estatus==307){
			estatus = "Incorporación al Plan de Retiro Voluntario";
		}else if(osmfa.estatus==308){
			estatus = "Disolución o extinción de la entidad donde presta servicios el participante";
		}else if(osmfa.estatus==309){
			estatus = "Incapacidad total y permanente";
		}
	}else if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
		if(osmfa.estatus==3){
			estatus = "Normal";
		}else if(osmfa.estatus==310){
			estatus = "Baja Voluntaria";
		}else if(osmfa.estatus==313){
			estatus = "Baja Obligatoria";
		}
	}


		if(i%2==0){
				color="bgcolor=\"#C9E0ED\"";
				borderColor = "#C9E0ED";
			}else{
				color="bgcolor=\"#dddddd\"";
				borderColor = "#dddddd";
			}
	%>

	<%
	if(!"No".equals(paramClasificacion)){
		clasificacionActual = " ";
                /////clasificacionActualComprobacion = " ";

        if(((String)parametros.get("185")).equals("No")){
            cadenaClasificacion = new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);
        }else{
            Hashtable rFinal = new sis.neg.NegClasificacion().obtieneClasificacionParticipanteSeg(osmfa,paramClasificacion,objGrupo.getIdGrupo(),parametros,numeroSegmentosS);
            cadenaClasificacion = (String)rFinal.get("msgSegmento");
        }
		/////////////////////////////cadenaClasificacion=new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);


                /////clasificacionActualComprobacion = new sis.neg.NegClasificacion().obtieneClasificacionPartiComprobacion(osmfa, paramClasificacion);
                clasificacionActual += cadenaClasificacion;
		if(!clasificacionActual.equals(clasificacionPrevia)){
			clasificacionPrevia3 = clasificacionActual;
                        /////clasificacionActualComprobacionPrevia3 = clasificacionActualComprobacion;
            contadorSubtotales++;
		%>
	<%  }
	} %>



<%  if(contadorSubtotales>1 & ((String)parametros.get("141")).equals("Si")){
	if(!"No".equals(paramClasificacion)){
		clasificacionActual = " ";
                /////clasificacionActualComprobacion = " ";

        if(((String)parametros.get("185")).equals("No")){
            cadenaClasificacion = new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);
        }else{
            Hashtable rFinal = new sis.neg.NegClasificacion().obtieneClasificacionParticipanteSeg(osmfa,paramClasificacion,objGrupo.getIdGrupo(),parametros,numeroSegmentosS);
            cadenaClasificacion = (String)rFinal.get("msgSegmento");
        }
		//cadenaClasificacion=new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);


                /////clasificacionActualComprobacion = new sis.neg.NegClasificacion().obtieneClasificacionPartiComprobacion(osmfa, paramClasificacion);
                clasificacionActual += cadenaClasificacion;
		if(!clasificacionActual.equals(clasificacionPrevia2)){

			clasificacionPrevia2 = clasificacionActual;
                        /////clasificacionActualComprobacionPrevia2 = clasificacionActualComprobacion;
		%>
<%if(!(totalesSubInactivos.sucursal.equals("0"))){%>
<%if(((objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION) ) | (objUsuario.getTipo() == 3 | objUsuario.getTipo() == 4) | (objUsuario.getTipo() == 2 | objUsuario.getTipo() == 1 | objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_CORPORATIVO)){%>
<%@ include file="../clientesReportes/estadoDeCuentaEmpresaFA_FA_2a.jsp" %>
<%}%>
<%}%>
<%if(!regionAnterior.equals(osmfa.region)){%>
<%if(((objUsuario.getTipo() != sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION)) | (objUsuario.getTipo() == 3 | objUsuario.getTipo() == 4) | (objUsuario.getTipo() == 2 | objUsuario.getTipo() == 1 | objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_CORPORATIVO) ){%>
<%

%>
<%@ include file="../clientesReportes/estadoDeCuentaEmpresaFA_FA_2b.jsp" %>
<%}%>
<%}%>
<%}}}%>
	<%
	if(!"No".equals(paramClasificacion)){
		clasificacionActual = " ";
                /////clasificacionActualComprobacion = " ";

        if(((String)parametros.get("185")).equals("No")){
            cadenaClasificacion = new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);
        }else{
            Hashtable rFinal = new sis.neg.NegClasificacion().obtieneClasificacionParticipanteSeg(osmfa,paramClasificacion,objGrupo.getIdGrupo(),parametros,numeroSegmentosS);
            cadenaClasificacion = (String)rFinal.get("msgSegmento");
            etiquetasTemp = (ObjSaldosMovimientosFA)rFinal.get("osmfaFinal");
        }
		//cadenaClasificacion=new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);


                /////clasificacionActualComprobacion = new sis.neg.NegClasificacion().obtieneClasificacionPartiComprobacion(osmfa, paramClasificacion);
                clasificacionActual += cadenaClasificacion;
		if(!clasificacionActual.equals(clasificacionPrevia)){
			clasificacionPrevia = clasificacionActual;
                        /////clasificacionActualComprobacionPrevia = clasificacionActualComprobacion;
            totalesSubInactivos = new ObjSaldosMovimientosFA();
            contadorParticipantes=0;
                        if(!regionAnterior.equals(osmfa.region)){
                              totalesRegion = new ObjSaldosMovimientosFA();
                        }
                            regionAnterior = osmfa.region;
                            if(((String)parametros.get("185")).equals("No")){
                                totalesSubInactivos.sucursal = osmfa.sucursal;
                                totalesRegion.region =   osmfa.region;
                            }else{
                                totalesSubInactivos.sucursal = etiquetasTemp.sucursal;
                                totalesRegion.region =   etiquetasTemp.region;
                            }
		%>
                <%if(((objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION) ) | (objUsuario.getTipo() == 3 | objUsuario.getTipo() == 4) | (objUsuario.getTipo() == 2 | objUsuario.getTipo() == 1 | objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_CORPORATIVO)){%>
		<tr>
				<td colspan="30" style="padding-left: 15px">
					<%=clasificacionActual%>
				</td>
			</tr>
                <%}%>
	<%  }
	} contadorParticipantes++;%>

        <%if(((objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION) ) | (objUsuario.getTipo() == 3 | objUsuario.getTipo() == 4) | (objUsuario.getTipo() == 2 | objUsuario.getTipo() == 1 | objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_CORPORATIVO) ){%>
	<tr>
        <%if(((String)parametros.get("143")).equals("Si")){%>
        <td  <%=color%>   ><p align="left"class="imprimir_campos"><%=contadorParticipantes%></td>
        <%}%>
		<td  <%=color%>   ><p align="left"class="imprimir_campos"><%=osmfa.identificadorReporte%></td>
		<td  align="left"  <%=color%>   class="imprimir_campos"><%=osmfa.nombre%></td>
		<%if(((String)parametros.get("59")).equals("3") | ((String)parametros.get("59")).equals("4")){%>
		<td  align="left"  <%=color%>   class="imprimir_campos"><%=estatus%></td>
		<%}%>
		<%if(valoresReporte.charAt(0)=='1'){
            totalesSubInactivos.apoEmpresa += osmfa.apoEmpresa;
            if(acumulaRegion)totalesRegion.apoEmpresa += osmfa.apoEmpresa;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa)%></td>
		<%}if(valoresReporte.charAt(2)=='1'){
            totalesSubInactivos.apoEmpleado += osmfa.apoEmpleado;
            if(acumulaRegion)totalesRegion.apoEmpleado += osmfa.apoEmpleado;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpleado)%></td>
		<%}if(valoresReporte.charAt(4)=='1'){
            totalesSubInactivos.apoVoluntaria += osmfa.apoVoluntaria;
            if(acumulaRegion)totalesRegion.apoVoluntaria += osmfa.apoVoluntaria;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoVoluntaria)%></td>
		<%}if( ((tipoArchivoAportacion).equals("3") | (tipoArchivoAportacion).equals("6"))  && valoresReporte.charAt(23)=='1' && ((String)parametros.get("164")).equals("No")){
            totalesSubInactivos.aportacionExtraordinaria += osmfa.aportacionExtraordinaria;
            if(acumulaRegion)totalesRegion.aportacionExtraordinaria += osmfa.aportacionExtraordinaria;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.aportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoAportaciones())%></td>
		<%}%>
			<%		long fechaLiquidacion = osmfa.fechaLiqidacion;
					if(((String)parametros.get("66")).equals("Si") & (fechaLiquidacion < fechaFinFondo)){
				osmfa.intPrestamo = 0;
				totalesInactivos.intPrestamo = 0;
				interesSolectron=osmfa.saldoIntereses;
				interesSolectron=totalesInactivos.getSaldoIntereses()-totalesInactivos.intPrestamo;
			}else if(((String)parametros.get("67")).equals("Si") & (fechaLiquidacion >= fechaFinFondo)){
				osmfa.intPrestamo = 0;
				totalesInactivos.intPrestamo = 0;
				interesSolectron=osmfa.saldoIntereses;
				interesSolectron=totalesInactivos.getSaldoIntereses()-totalesInactivos.intPrestamo;
			}else{
				interesSolectron=osmfa.saldoIntereses-osmfa.intPrestamo;
			}
		if (isSolectron){
            totalesSubInactivos.intApoEmpresa += interesSolectron;
            if(acumulaRegion)totalesRegion.intApoEmpresa += interesSolectron;
			 %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(interesSolectron)%></td>
		<%}else{ %>
		<%if(valoresReporte.charAt(1)=='1'){
            totalesSubInactivos.intApoEmpresa += osmfa.intApoEmpresa;
            if(acumulaRegion)totalesRegion.intApoEmpresa += osmfa.intApoEmpresa;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpresa)%></td>
		<%}if(valoresReporte.charAt(3)=='1'){
            totalesSubInactivos.intApoEmpleado += osmfa.intApoEmpleado;
            if(acumulaRegion)totalesRegion.intApoEmpleado += osmfa.intApoEmpleado;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpleado)%></td>
		<%}if(valoresReporte.charAt(5)=='1'){
            totalesSubInactivos.intApoVoluntaria += osmfa.intApoVoluntaria;
            if(acumulaRegion)totalesRegion.intApoVoluntaria += osmfa.intApoVoluntaria;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoVoluntaria)%></td>
		<%}if(((tipoArchivoAportacion).equals("3") | (tipoArchivoAportacion).equals("6"))  && valoresReporte.charAt(24)=='1' && ((String)parametros.get("164")).equals("No")){
            totalesSubInactivos.intAportacionExtraordinaria += osmfa.intAportacionExtraordinaria;
            if(acumulaRegion)totalesRegion.intAportacionExtraordinaria += osmfa.intAportacionExtraordinaria;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intAportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoIntereses())%></td>
		<%}%>
		<%}%>
		<%if(valoresReporte.charAt(21)=='1'){
            totalesSubInactivos.intRecibidosPorPrestamo += osmfa.intRecibidosPorPrestamo;
            if(acumulaRegion)totalesRegion.intRecibidosPorPrestamo += osmfa.intRecibidosPorPrestamo;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intRecibidosPorPrestamo)%></td>
		<%} if(valoresReporte.charAt(19)=='1'){
            totalesSubInactivos.pagoExcedido += osmfa.pagoExcedido;
            if(acumulaRegion)totalesRegion.pagoExcedido += osmfa.pagoExcedido;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.pagoExcedido)%></td>
		<%}if(valoresReporte.charAt(20)=='1'){
            totalesSubInactivos.intPagoExcedido += osmfa.intPagoExcedido;
            if(acumulaRegion)totalesRegion.intPagoExcedido += osmfa.intPagoExcedido;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(26)=='1'){
            totalesSubInactivos.intRecPorDifLiquidacion += osmfa.intRecPorDifLiquidacion;
            if(acumulaRegion)totalesRegion.intRecPorDifLiquidacion += osmfa.intRecPorDifLiquidacion;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intRecPorDifLiquidacion)%></td>
		<%}if(valoresReporte.charAt(38)=='1'){
            totalesSubInactivos.premioAlAhorro += osmfa.premioAlAhorro;
            if(acumulaRegion)totalesRegion.premioAlAhorro += osmfa.premioAlAhorro;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.premioAlAhorro)%></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getTotalRecibido())%></td>
		<%}%>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoFondo()+ osmfa.getTotalRecibido())%></td>
		<%if(valoresReporte.charAt(8)=='1'){
            totalesSubInactivos.prestamo += osmfa.prestamo;
            if(acumulaRegion)totalesRegion.prestamo += osmfa.prestamo;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.prestamo)%></td>
		<%}if(valoresReporte.charAt(9)=='1'){
            totalesSubInactivos.intPrestamo += osmfa.intPrestamo;
            if(acumulaRegion)totalesRegion.intPrestamo += osmfa.intPrestamo;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intPrestamo)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){
            totalesSubInactivos.comision += osmfa.comision;
            if(acumulaRegion)totalesRegion.comision += osmfa.comision;
            if(((String)(parametros.get("199"))).equals("No")){
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision)%></td>
		<%}%>
                <%}if(valoresReporte.charAt(11)=='1'){
            totalesSubInactivos.prepagoCapital += osmfa.prepagoCapital;
            if(acumulaRegion)totalesRegion.prepagoCapital += osmfa.prepagoCapital;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.prepagoCapital)%></td>
		<%}if(valoresReporte.charAt(12)=='1'){
            totalesSubInactivos.prepagoIntereses += osmfa.prepagoIntereses;
            if(acumulaRegion)totalesRegion.prepagoIntereses += osmfa.prepagoIntereses;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.prepagoIntereses)%></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoPrepago())%></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoPrestamos())%></td>
                    <%} else {%>
                        <td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoPrestamos()-osmfa.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3")  && ((String)parametros.get("164")).equals("No")){
            totalesSubInactivos.comisionDepositosExtr += osmfa.comisionDepositosExtr;
            if(acumulaRegion)totalesRegion.comisionDepositosExtr += osmfa.comisionDepositosExtr;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comisionDepositosExtr)%></td>
		<%}if(valoresReporte.charAt(37)=='1'){
            totalesSubInactivos.comisionAdministracion += osmfa.comisionAdministracion;
            if(acumulaRegion)totalesRegion.comisionAdministracion += osmfa.comisionAdministracion;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comisionAdministracion)%></td>
		<%}if(valoresReporte.charAt(54)=='1'){
            totalesSubInactivos.comision2 += osmfa.comision2;
            if(acumulaRegion)totalesRegion.comision2 += osmfa.comision2;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision2)%></td>
		<%}if(valoresReporte.charAt(55)=='1'){
            totalesSubInactivos.comision3 += osmfa.comision3;
            if(acumulaRegion)totalesRegion.comision3 += osmfa.comision3;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision3)%></td>
		<%}if(valoresReporte.charAt(56)=='1'){
            totalesSubInactivos.comision4 += osmfa.comision4;
            if(acumulaRegion)totalesRegion.comision4 += osmfa.comision4;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision4)%></td>
		<%}if(valoresReporte.charAt(57)=='1'){
            totalesSubInactivos.comision5 += osmfa.comision5;
            if(acumulaRegion)totalesRegion.comision5 += osmfa.comision5;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision5)%></td>
		<%}if(valoresReporte.charAt(39)=='1'){
            totalesSubInactivos.comisionRetiro += osmfa.comisionRetiro;
            if(acumulaRegion)totalesRegion.comisionRetiro += osmfa.comisionRetiro;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comisionRetiro)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(36)=='1'){
            totalesSubInactivos.comisionLiquidacion += osmfa.comisionLiquidacion;
            if(acumulaRegion)totalesRegion.comisionLiquidacion += osmfa.comisionLiquidacion;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comisionLiquidacion)%></td>
		<%}if(valoresReporte.charAt(35)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoComisiones())%></td>
                    <%} else {%>
                        <td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoComisiones()+osmfa.comision)%></td>
                    <%}%>
                <%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){
            totalesSubInactivos.comisionSeguro += osmfa.comisionSeguro;
            if(acumulaRegion)totalesRegion.comisionSeguro += osmfa.comisionSeguro;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comisionSeguro)%></td>
		<%}if(valoresReporte.charAt(14)=='1'){
            totalesSubInactivos.retiroEmpresa += osmfa.retiroEmpresa;
            if(acumulaRegion)totalesRegion.retiroEmpresa += osmfa.retiroEmpresa;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroEmpresa)%></td>
		<%}if(valoresReporte.charAt(15)=='1'){
            totalesSubInactivos.retiroParticipante += osmfa.retiroParticipante;
            if(acumulaRegion)totalesRegion.retiroParticipante += osmfa.retiroParticipante;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroParticipante)%></td>
		<%}if(valoresReporte.charAt(22)=='1'){
            totalesSubInactivos.retiroParticipanteVol += osmfa.retiroParticipanteVol;
            if(acumulaRegion)totalesRegion.retiroParticipanteVol += osmfa.retiroParticipanteVol;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroParticipanteVol)%></td>
		<%}if(valoresReporte.charAt(43)=='1'){
            totalesSubInactivos.retiroPagoExcedido += osmfa.retiroPagoExcedido;
            if(acumulaRegion)totalesRegion.retiroPagoExcedido += osmfa.retiroPagoExcedido;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(32)=='1' & ((String)parametros.get("59")).equals("3")  && ((String)parametros.get("164")).equals("No")){
            totalesSubInactivos.retiroExtraordinarias += osmfa.retiroExtraordinarias;
            if(acumulaRegion)totalesRegion.retiroExtraordinarias += osmfa.retiroExtraordinarias;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroExtraordinarias)%></td>
		<%}
                
                if(valoresReporte.charAt(47)=='1'){
                    totalesSubActivos.retiroIntEmpresa += osmfa.retiroIntEmpresa;
                    if(acumulaRegion)totalesRegion.retiroIntEmpresa += osmfa.retiroIntEmpresa;
                %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntEmpresa)%></td>
		<%}
                if(valoresReporte.charAt(48)=='1'){
                    totalesSubActivos.retiroIntEmpleado += osmfa.retiroIntEmpleado;
                    if(acumulaRegion)totalesRegion.retiroIntEmpleado += osmfa.retiroIntEmpleado;
                %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntEmpleado)%></td>
		<%}
                if(valoresReporte.charAt(49)=='1'){
                    totalesSubActivos.retiroIntEmpleadoVol += osmfa.retiroIntEmpleadoVol;
                    if(acumulaRegion)totalesRegion.retiroIntEmpleadoVol += osmfa.retiroIntEmpleadoVol;
                %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntEmpleadoVol)%></td>
		<%}
                if(valoresReporte.charAt(50)=='1'){
                    totalesSubActivos.retiroIntPagoExcedido += osmfa.retiroIntPagoExcedido;
                    if(acumulaRegion)totalesRegion.retiroIntPagoExcedido += osmfa.retiroIntPagoExcedido;
                %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntPagoExcedido)%></td>
		<%}
                if(valoresReporte.charAt(51)=='1'){
                    totalesSubActivos.retiroIntRecXPres += osmfa.retiroIntRecXPres;
                    if(acumulaRegion)totalesRegion.retiroIntRecXPres += osmfa.retiroIntRecXPres;
                %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntRecXPres)%></td>
		<%}
                if(valoresReporte.charAt(52)=='1'){
                    totalesSubActivos.retiroIntRecXLiq += osmfa.retiroIntRecXLiq;
                    if(acumulaRegion)totalesRegion.retiroIntRecXLiq += osmfa.retiroIntRecXLiq;
                %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntRecXLiq)%></td>
		<%}
                if(valoresReporte.charAt(53)=='1'){
                    totalesSubActivos.retiroPremioAlAhorro += osmfa.retiroPremioAlAhorro;
                    if(acumulaRegion)totalesRegion.retiroPremioAlAhorro += osmfa.retiroPremioAlAhorro;
                %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroPremioAlAhorro)%></td>
		<%}



                if(valoresReporte.charAt(16)=='1'){%>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoRetiro())%></td>
		<%} if(valoresReporte.charAt(17)=='1'){
            totalesSubInactivos.movTransito += osmfa.movTransito;
            if(acumulaRegion)totalesRegion.movTransito += osmfa.movTransito;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.movTransito)%></td>
		<%}if(valoresReporte.charAt(18)=='1'){
            totalesSubInactivos.intMovTransito += osmfa.intMovTransito;
            if(acumulaRegion)totalesRegion.intMovTransito += osmfa.intMovTransito;
            %>
		<td   align="center" <%=color%>   class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intMovTransito)%></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(43)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
        <%
        totalesSubInactivos.saldoPrestamos += osmfa.saldoPrestamos;
            if(acumulaRegion)totalesRegion.saldoPrestamos += osmfa.saldoPrestamos;
        %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.saldoPrestamos+osmfa.getSaldoRetiro()+osmfa.getSaldoTransito()-osmfa.recuperacionDePrestamosPorLiquidaciones-osmfa.retiroExtraordinarias)%></td>
		<%if(valoresReporte.charAt(40)=='1'){%>
		<td   align="center" <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldo()-osmfa.intAportacionExtraordinaria-osmfa.aportacionExtraordinaria+osmfa.retiroExtraordinarias)%></td>
		<%}}%>
		<%if(valoresReporte.charAt(41)=='1'){
            totalesSubInactivos.liquidacion += osmfa.liquidacion;
            if(acumulaRegion)totalesRegion.liquidacion += osmfa.liquidacion;
            %>
		<td   align="center" <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.liquidacion)%></td>
		<%}%>
		<%if(valoresReporte.charAt(42)=='1'){%>
		<td   align="center" <%=color%> class="imprimir_campos"><%=HerramientasFecha.fechaDiaMesAnio(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(fechaLiquidacion)))%></td>
		<%}%>
                <%if(((String)parametros.get("155")).equals("1") & ((String)parametros.get("178")).equals("Si")){%>
            <td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumeroS$(osmfa.porcentajeInt)%>%</td>
            <%}%>
	</tr>
        <%}%>
	<%}%>


	<%
	if(!"No".equals(paramClasificacion) & ((String)parametros.get("141")).equals("Si")){
		%>

<%if(((objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION) )  | (objUsuario.getTipo() == 3 | objUsuario.getTipo() == 4) | (objUsuario.getTipo() == 2 | objUsuario.getTipo() == 1 | objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_CORPORATIVO)){%>
<%@ include file="../clientesReportes/estadoDeCuentaEmpresaFA_FA_2a.jsp" %>
<%}%>

<%if(((objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION) )  | (objUsuario.getTipo() == 3 | objUsuario.getTipo() == 4) | (objUsuario.getTipo() == 2 | objUsuario.getTipo() == 1 | objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_CORPORATIVO)){%>
<%@ include file="../clientesReportes/estadoDeCuentaEmpresaFA_FA_2b.jsp" %>
<%}%>
<%}%>

        <%if(((objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION) ) | (objUsuario.getTipo() == 3 | objUsuario.getTipo() == 4) | (objUsuario.getTipo() == 2 | objUsuario.getTipo() == 1 | objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_CORPORATIVO)){%>
	<tr>
        <%if(!"No".equals(paramClasificacion) & ((String)parametros.get("141")).equals("Si")){%>
		<td   align="left"   bgcolor="#1369A2" colspan="<%=colspanLiq%>"class="imprimir_resultados">Total Regionales</td>
		<%}else{%>
        <td   align="left"   bgcolor="#1369A2" colspan="<%=colspanLiq%>"class="imprimir_resultados">Totales</td>
        <%}%>
        <%if(valoresReporte.charAt(0)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.apoEmpresa)%></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.apoEmpleado)%></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.apoVoluntaria)%></td>
		<%}if( ((tipoArchivoAportacion).equals("3") | (tipoArchivoAportacion).equals("6"))  && valoresReporte.charAt(23)=='1' && ((String)parametros.get("164")).equals("No")){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.aportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.getSaldoAportaciones()-totalesInactivos.aportacionExtraordinaria)%></td>
		<%}%>
		 <% if (isSolectron){
			 interesSolectron=totalesInactivos.getSaldoIntereses()-totalesInactivos.intPrestamo;
			 %>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(interesSolectron)%></td>
		<%}else{ %>
		<%if(valoresReporte.charAt(1)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.intApoEmpresa)%></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.intApoEmpleado)%></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.intApoVoluntaria)%></td>
		<%}if(((tipoArchivoAportacion).equals("3") | (tipoArchivoAportacion).equals("6"))  && valoresReporte.charAt(24)=='1' && ((String)parametros.get("164")).equals("No")){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.intAportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.getSaldoIntereses()-totalesInactivos.intAportacionExtraordinaria)%></td>
		<%}%>
		<%}%>
		<%if(valoresReporte.charAt(21)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.intRecibidosPorPrestamo)%></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.pagoExcedido)%></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.intPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.intRecPorDifLiquidacion)%></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.premioAlAhorro)%></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.getTotalRecibido())%></td>
		<%}%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.getSaldoFondo()-totalesInactivos.aportacionExtraordinaria-totalesInactivos.intAportacionExtraordinaria + totalesInactivos.getTotalRecibido())%></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.prestamo)%></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.intPrestamo)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(11)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.prepagoCapital)%></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.prepagoIntereses)%></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.getSaldoPrepago())%></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.getSaldoPrestamos())%></td>
                    <%} else {%>
                        <td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.getSaldoPrestamos()-totalesInactivos.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3") && ((String)parametros.get("164")).equals("No")){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.comisionDepositosExtr)%></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.comisionAdministracion)%></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.comision2)%></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.comision3)%></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.comision4)%></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.comision5)%></td>
		<%}if(valoresReporte.charAt(39)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.comisionRetiro)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(36)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.comisionLiquidacion)%></td>
		<%}if(valoresReporte.charAt(35)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.getSaldoComisiones())%></td>
                    <%} else {%>
                        <td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.getSaldoComisiones()+totalesInactivos.comision)%></td>
                    <%}%>
                <%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.comisionSeguro)%></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.retiroEmpresa)%></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.retiroParticipante)%></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.retiroParticipanteVol)%></td>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.retiroPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(32)=='1' & ((String)parametros.get("59")).equals("3")&& ((String)parametros.get("164")).equals("No")){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.retiroExtraordinarias)%></td>
		<%}
                
                if(valoresReporte.charAt(47)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.retiroIntEmpresa)%></td>
		<%}if(valoresReporte.charAt(48)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.retiroIntEmpleado)%></td>
		<%}if(valoresReporte.charAt(49)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.retiroIntEmpleadoVol)%></td>
		<%}if(valoresReporte.charAt(50)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.retiroIntPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(51)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.retiroIntRecXPres)%></td>
		<%}if(valoresReporte.charAt(52)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.retiroIntRecXLiq)%></td>
		<%}if(valoresReporte.charAt(53)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.retiroPremioAlAhorro)%></td>
		<%}
                
                if(valoresReporte.charAt(16)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.getSaldoRetiro()+totalesInactivos.retiroExtraordinarias)%></td>
		<%} if(valoresReporte.charAt(17)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.movTransito)%></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.intMovTransito)%></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.saldoPrestamos+totalesInactivos.getSaldoRetiro()+totalesInactivos.getSaldoTransito()-totalesInactivos.recuperacionDePrestamosPorLiquidaciones+totalesInactivos.getSaldoComisiones())%></td>
		<%}if(valoresReporte.charAt(40)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.getSaldo())%></td>
		<%}%>
		<%if(valoresReporte.charAt(41)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.liquidacion)%></td>
		<%}%>
		<%if(valoresReporte.charAt(42)=='1'){%>
		<td   align="center"   bgcolor="#1369A2">&nbsp;</td>
		<%}%>
	</tr>
        <%}%>
</table>
<%}%>
<%

if(validacion.equals("true")){%>
<br>
<div id="nota" class="Nota" style="border:black">
      He revisado y estoy de acuerdo con los montos correspondientes de cada uno de los participantes que se muestran.
</div>
<div id="aceptacion" align="center">
    <a href="#" onclick="javascript:window.opener.document.getElementById('confirmacion').style.visibility='visible'"><input type="image" src="../imagenes/botonAceptar.gif" onclick="javascript:window.close()"></a>&nbsp;&nbsp;&nbsp;<a href="#"><input type="image" src="../imagenes/botonCancelar.GIF" onclick="javascript:window.close()"></a>
</div>
<%}%>