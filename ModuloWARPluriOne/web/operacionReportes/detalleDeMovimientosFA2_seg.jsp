<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.ejb.*,sis.dat.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");

if(objUsuario != null){
    EjbGruposRemote ejbGruposRemote = new sis.ejb.AccesoEJB().inicializaEjbGrupos();

    ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
    if(request.getParameter("idGrupo")!=null){
        objGrupo = ejbGruposRemote.buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")) );
    }

    Vector clientesA = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuariosParaGrupo(3,objGrupo.getIdGrupo());

    String plan ="";
    if((String)session.getAttribute("plan") != null){
        plan=(String)session.getAttribute("plan");
    }else{
        plan=(String)request.getParameter("plan");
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

    Hashtable htTipoClasificacion = ejbGruposRemote.traerTiposClasificacion();
    ObjTipoClasificacion objTipoClasificacion1 = (ObjTipoClasificacion)htTipoClasificacion.get("1");
    ObjTipoClasificacion objTipoClasificacion2 = (ObjTipoClasificacion)htTipoClasificacion.get("2");
    Vector nivelUno = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion1.getId(), 0);
    String patronClasificacion = "";
    
    
    char TRUE='1';
    int TOTAL_APORTACIONES=6;
    int TOTAL_INTERESES=7;
    int TOTAL_RECBIDO=27;
    int TOTAL_PRESTAMOS=25;
    int TOTAL_COMISION=35;
    int TOTAL_RETIROS=16;

    long hi=new Date().getTime();
    
    NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
    DecimalFormat df = (DecimalFormat) nf;
    df.applyPattern("$###,###,###,##0.00");
    
    sis.ejb.EjbMovimientosRemote emr = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
    sis.ejb.EjbParametrosRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParametros();
    sis.ejb.EjbCuentasRemote ecr = new sis.ejb.AccesoEJB().inicializaEjbCuentas();
    sis.ejb.EjbReporteMovimientosClienteRemote ermc = new sis.ejb.AccesoEJB().inicializaEjbReporteMovimientosCliente();
    sis.ejb.EjbTipoMovimientosRemote etm = new sis.ejb.AccesoEJB().inicializaEjbTipoMovimientos();
    
    	int tipoMovimiento;
	long fechaSeleccionada = emr.fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));
	long fechaSeleccionada2 =fechaSeleccionada;

	Hashtable parametros		= epr.obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
        
	String fechaEnCalendario = request.getParameter("fechaSeleccionada");
	String fechaEnCalendario2 = request.getParameter("fechaSeleccionada2");

	if(fechaEnCalendario != null && fechaEnCalendario2 != null){
            fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
            fechaSeleccionada2 = HerramientasFecha.convierteCadenaALong(fechaEnCalendario2);
	}

        /*
        String patronClasificacion = "";
        if(null != session.getAttribute("PatronClasificacion")){
            patronClasificacion = (String)session.getAttribute("PatronClasificacion");
        }else if(null != request.getParameter("patronClasificacion")){
            patronClasificacion = (String)request.getParameter("patronClasificacion");
        }*/
        
        Vector tipoDeMovimientos = (Vector)emr.obtieneTipoDeMovimientos(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));
        ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
        double saldoAnterior = 0, totalFondo = 0;
        Vector movimientos = new Vector();
        
        Hashtable parametrosEtiquetas = null;
        long fechaAplicacion = 0;
        
        String fechaAplicacionMostrar = "";
        
        String planAMostrar = "";
        String planAMostrarRecuadro = "";
        String estatus = "";
        String valoresReporte  = (String)parametros.get("11");
        double totalIngresos = 0, totalEgresos = 0;
        
        parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());

        if(((String)parametros.get("163")).equals("No")){
            estatus = "Activa";
        }else{
            estatus = "Liquidada";
        }
        
        if(null != parametros.get("99")){
            planAMostrar = ((String)parametros.get("99")).toUpperCase();
            planAMostrarRecuadro = (String)parametros.get("99");
        }else{
            if(((String) session.getAttribute("plan")).equals("1")){
                planAMostrar = "FONDO DE AHORRO";
                planAMostrarRecuadro = "Fondo de Ahorro";
            }else if(((String) session.getAttribute("plan")).equals("3")){
                planAMostrar = "CAJA DE AHORRO";
                planAMostrarRecuadro = "Caja de Ahorro";
            }else if(((String) session.getAttribute("plan")).equals("2")){
                planAMostrar = "PENSIONES";
                planAMostrarRecuadro = "Pensiones";
            }
        }
        
        Hashtable tm= new Hashtable();
		
        while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";

        String tipoArchivoAportacion = (String)parametros.get("59");
        if(plan.equals("3")||plan.equals("4")){
            tm= etm.obtenTiposMovimiento("1");
        }else tm= etm.obtenTiposMovimiento(plan);
        
        boolean salto = true;
        /*+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*/
%>
<link rel="stylesheet" href="../general.css">
<script src="../popcalendar.js" ></script>
<title>Detalle de Movimientos</title>

<TABLE width="100%">
    <TR>
        <TD align="center" colspan="2"><b><%=planAMostrar%> <%=objGrupo.getNombre()%></b></TD>
    </TR>
    <TR><TD colspan="2">&nbsp;</TD></TR>
    <TR>
        <TD align="center" colspan="2"><b>DETALLE DE MOVIMIENTOS</b></TD>
    </TR>
    <TR><TD colspan="2">&nbsp;</TD></TR>
</TABLE>

                    <table align="center" width="400px">
                    <form name="detalleDeMovimientosFA2" action="detalleDeMovimientosFA2_seg.jsp" method="POST">
                    <%if(request.getParameter("descarga")==null){%>
                    <tr align = "center">
                        <td class="lista" align="center" colspan="2">Inicio:1
                            <input size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(new Date(fechaSeleccionada).getYear(), 0, 1))%>" name="fechaSeleccionada" readonly="readonly" />
                            <script> <!--
                                if(!document.layers){
                                    document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, detalleDeMovimientosFA2.fechaSeleccionada,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
				}//-->
                            </script>
                        </td>
                        <td class="lista" align="center">Fin:
                            <input size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada2))%>" name="fechaSeleccionada2" readonly="readonly" />
                            <script> <!--
                                if(!document.layers){
                                    document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, detalleDeMovimientosFA2.fechaSeleccionada2,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
				}//-->
                            </script>                          </td>
                        <td width="10%" class="texto" align="left"><input type="image" src="../imagenes/botonActualizar.gif" name="actualizar" onclick="submit" />                          </td>
                    </tr>
                    <%}else{%>
                    <TR>
                        <td CLASS="lista" align="center">
                            Inicio:1 <%=HerramientasFecha.fechaDiaMesAnio(new Date(new Date(fechaSeleccionada).getYear(), 0, 1))%>
			</td>
			<TD CLASS="lista" align="center">
                            Fin: <%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada2))%>
			</TD>
			<TD colspan="2" ="texto" align="left">
                            &nbsp;
			</TD>
                    </TR>
                    <%}%>
                    </form>
                    </table>
                    
            <%for(int i1=0;i1<nivelUno.size();i1++){
                ObjClasificacion oc1 = new ObjClasificacion();
                ObjClasificacion oc2 = null;
                oc1 = (ObjClasificacion) (nivelUno.elementAt(i1));
                
            %>
            
                <%Vector nivelDos = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion2.getId(), oc1.getId());
                if (nivelDos.size()>0){
                    for(int i2=0;i2<nivelDos.size();i2++){
                        oc2 = new ObjClasificacion();
                        oc2 = (ObjClasificacion) (nivelDos.elementAt(i2));
                patronClasificacion = oc1.getCodigo() + "." + oc2.getCodigo();
                %>
                <%@ include file="../operacionReportes/detalleDeMovimientosFA2_nor.jsp" %>

<%
                        }
                }
                oc2 = null;
                patronClasificacion = oc1.getCodigo();
                
                if(i1 == nivelUno.size()-1){
                    salto = false;
                }
                
                %>
                <%@ include file="../operacionReportes/detalleDeMovimientosFA2_nor.jsp" %>
                <%
                }
%>

<%}%>