<%@page language="java" import="sis.obj.*,sis.neg.*,sis.ejb.*, java.util.*,java.text.*"%><%
	ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
	ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");

        if(request.getParameter("idGrupo")!=null){
            objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")) );
        }

	if(objUsuario != null || objGrupo!= null){
        response.setContentType("application/txt");
        response.setHeader( "Content-Disposition", "attachment; filename=Reporte_de_acumulados_"+System.currentTimeMillis()+".txt");
        response.addHeader("Pragma", "public");
        response.addHeader("Cache-Control", "max-age=0");
        Vector datos =new NegReporteFiniquito().obtenDatosReporteAcumulados(objGrupo.getIdGrupo(),(String)session.getAttribute("PatronClasificacion"));
        out.println(objGrupo.getNombre()+"\r");
        for(int i = 0; i< datos.size();i++){
            ObjReporteAcumulados rep = (ObjReporteAcumulados)datos.elementAt(i);
            out.println(rep.getClave()+" "+
                    rep.getNombre()+" "+
                    rep.getUbicacion()+" "+
                    rep.getNombreArchivo()+" "+
                    rep.getAportacionEmpleado()+" "+
                    rep.getAportacionEmpresa() +" "+
                    rep.getSaldoAportacionEmpleado()+" "+
                    rep.getSaldoAportacionEmpresa()+" "+
                    rep.getIntereses()+" "+
                    rep.getInteresesRecibidosPorPrestamo()+" "+
                    rep.getPrestamos()+" "+
                    rep.getPrepagoCapital()+" "+
                    rep.getPrepagoInteres()+" "+
                    rep.getSaldoDePrestamo()+" "+
                    rep.getLiquidacionEmpresa()+" "+
                    rep.getLiquidacionEmpleado()+"\r");
         }
        datos=null;
	}else{
	out.print("<script>window.close ();</script>");
}%>