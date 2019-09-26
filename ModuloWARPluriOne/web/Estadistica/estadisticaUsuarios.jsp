<%@page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%@include file="../operacion/menu.jsp"%>
<%
	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");

    int tipoMovimiento;
    int valor = 0;
    int  estadisticaGrupo=1;
    String nombreTipo="";

    if(request.getParameter("valorSeleccionado") != null){
      valor= Integer.parseInt(request.getParameter("valorSeleccionado"));
    }

	long fechaSeleccionada =new Date().getTime() ;
    long fechaSeleccionadaFin =  new Date().getTime() ;

	String fechaEnCalendario = request.getParameter("fechaSeleccionada");
    String fechaEnCalendario2 = request.getParameter("fechaSeleccionada2");

    if (fechaEnCalendario != null || fechaEnCalendario != null) {
		fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
        fechaSeleccionadaFin = HerramientasFecha.convierteCadenaALong(fechaEnCalendario2);
	}
Vector grupos = new Vector();

%>
<script src="../popcalendar.js" ></script>
<script >
function obtenValorActual(obj)
{
  forma = document.forms[0];
  forma.valorSeleccionado.value = obj.value;

}
</script>
<BR>
<BR>
<CENTER>
<form name="estadistica" action="" method="POST">
<TABLE width="60%" BGCOLOR="#0089CF">
  <TR>
    <TD CLASS="Subseccion">&nbsp;&nbsp;<B>REPORTE ESTADISTICO </B></TD>
  </TR>
  <TR>
    <TD BGCOLOR="#FFFFFF">
      <BR>
      <CENTER>
      <input type="hidden" name="valorSeleccionado" value = "0"/>
      <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
        <TR>
			<td colspan="3">
				<table width="100%">
					<tr>
						<TD CLASS="lista" align="left">Fecha Inicio:&nbsp;<INPUT size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" name="fechaSeleccionada" readonly="readonly">
							<SCRIPT> <!--
							if (!document.layers) {
								document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, estadistica.fechaSeleccionada,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
							}//-->
							</SCRIPT>
						</TD>
						<!-- Fecha Final para consulta-->
						<TD CLASS="lista" align="left" >Fecha Fin:&nbsp;<INPUT size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionadaFin))%>" name="fechaSeleccionada2" readonly="readonly">
							<SCRIPT>
							if (!document.layers) {
									document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, estadistica.fechaSeleccionada2,  \"dd/mm/yyyy\")' value='Selecciona Fecha 2' style='font-size:11px' />")
								}
							</SCRIPT>
						</TD>
					</tr>
				</table>
			</td>
        </TR>
        <TR>
          <TD CLASS="campo">Tipo de Movimiento:</TD>
          <TD>
            <select name="grupo" onchange="obtenValorActual(this)">
              <option  value = "0" selected="selected">-- Seleccione un tipo --</option>
              <%
              Map tipos = new sis.neg.NegBitacora().obtenerTiposMovimiento(objUsuario.getTipo());
              Set llavesTipo = tipos.keySet();
              java.util.Iterator i = llavesTipo.iterator();
              while (i.hasNext()){
                Integer id = (Integer) i.next();
                nombreTipo = ((String)tipos.get(id));

                %>
                <option value="<%= id.intValue() %>" > <%=nombreTipo%></option>

                <%}%>
            </select>

         </TD>
         <td><input type="submit" value="mostrar"></td>
        </TR>
        <TR>
          <TD COLSPAN=3>
          <%if(valor != 0)
          {%>
          <table width="100%">
            <tr>
              <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Participante </TD>
              <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Tipo de Movimiento</TD>
              <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Grupo </TD>
              <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">No. de Movimientos  </TD>

            </tr>
            <%
            int tipoUsuario =1;
            int usuariosRep[] =  new sis.ejb.AccesoEJB().inicializaEjbBitacora().UsuariosRepetidos(fechaSeleccionada, fechaSeleccionadaFin,tipoUsuario,  valor);

             Map tipos1 = new sis.neg.NegBitacora().obtenerTiposMovimiento();
             Set llavesTipo1 = tipos.keySet();
             Integer id = new Integer( valor);
             String   nombreTipoMov = ((String)tipos.get(id));

             for (int j= 0; j< usuariosRep.length; j++ ){
               //usuarios
               int idUsuario = usuariosRep[j];
             //  System.out.print( fechaSeleccionada +" " + fechaSeleccionadaFin + " "+  tipoUsuario+ " "+  valor+ " "+ idUsuario );
               Vector MovimientosUsuario = new sis.ejb.AccesoEJB().inicializaEjbBitacora().movimientoUsuario(fechaSeleccionada, fechaSeleccionadaFin,tipoUsuario,  valor, idUsuario );
               ObjBitacora objMovUsuarios = (ObjBitacora) MovimientosUsuario.elementAt(j);
               //System.out.print();
            %>
            <TR>
              <TD BGCOLOR="#EAF4FF" CLASS="lista"><%= objMovUsuarios.getNombre() %></TD>
              <TD BGCOLOR="#EAF4FF" CLASS="lista" align="center"><%= nombreTipoMov  %></TD>
              <TD BGCOLOR="#EAF4FF" CLASS="lista" align="center"><%= objMovUsuarios.getIdGrupo() %></TD>
              <TD BGCOLOR="#EAF4FF" CLASS="lista" align="center"><%= MovimientosUsuario.size() %></TD>


            </TR>
          <%} %>
          </table>
         <%} %>
          </TD>
        </TR>
      </TABLE>
      </center>
    </TD>
  </TR>
</TABLE>
</form>
</CENTER>
<%@include file="../operacion/base.jsp"%>
