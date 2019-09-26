<%@page import="sis.dat.DatComboClasificion"%>
<%@page import="sis.obj.ObjGrupo"%>
<%@page contentType="text/html; charset=utf-8" import="sis.obj.*,sis.neg.*,java.util.*,sis.dat.*" session="true" %>
<%
    ObjGrupo grupoLocal = (ObjGrupo) session.getAttribute("ObjGrupo");
%>
        
        <%//Codigo para combos
            //TODO activar para clasificacion 6 
            String region = request.getParameter("selectClasificacion1");
            String clasificacionTitulos[] = {"Region", "Sucursal", "Nomina"};//,"Puesto"};-->cuando se agrege ala clasificacion
            for (int tipo = 0; tipo < clasificacionTitulos.length; tipo++) {
                String divCombo = "";
                String combo = "";
                ArrayList datosCombo = new ArrayList();
                
                if(tipo==1){
                    datosCombo = new sis.neg.NegClasificacion().getDatosSucursalPorRegion(grupoLocal.getIdGrupo(), region);
                }else{
                    datosCombo = new sis.neg.NegClasificacion().getDatosComboFiltrosClasificacion(grupoLocal.getIdGrupo(), tipo + 1);
                }
                divCombo = "<div  CLASS='lista' id='divClasificacion" + (tipo + 1) + "' style='float:left'>" + clasificacionTitulos[tipo];
                combo = "<br><select id='selectClasificacion" + (tipo + 1) + "' " + "name='selectClasificacion" + (tipo + 1) + "' onChange='elementoSeleccionado(" + (tipo + 1) + ")' >"
                        + "<option value='0' >Sin Filtro</option>";
                for (int i = 0; i < datosCombo.size(); i++) {
                    DatComboClasificion datoCombo = ((DatComboClasificion) datosCombo.get(i));
                    String selected = (tipo==0&&region.equals(datoCombo.getValor()))?"selected='selected'":"";
                    combo += "<option value='" + datoCombo.getValor() + "' "+selected+">" + datoCombo.getCampo() + "</option>";
                }
                combo += "</select>";
                divCombo += (combo + "</div>");
                out.println(divCombo);
            }
        %>