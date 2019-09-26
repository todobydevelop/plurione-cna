<%@page import="sis.obj.*,java.util.*,java.text.*,java.io.*,sis.neg.*" session="true"%><%
String conComision=(String)request.getParameter("comision");
String lista[] =(String[]) session.getAttribute("lista");
ObjGrupo objGrupo=(ObjGrupo)session.getAttribute("ObjGrupo");
int idGrupo = objGrupo.getIdGrupo();
  response.setContentType("application/vnd.ms-excel");
if(conComision!=null){
	if(conComision.equals("si")){
		response.setHeader("Content-Disposition","attachment; filename=dispersionConComision.xls");
	}else{
		response.setHeader("Content-Disposition","attachment; filename=dispersionSinComision.xls");
	}
}
    
  ByteArrayOutputStream bos = new ByteArrayOutputStream();
  NegExcel negExcel = new NegExcel();
  negExcel.generaLayoutDispersion(lista, conComision, idGrupo, bos);
  
  byte[] result = bos.toByteArray();
  ServletOutputStream os = response.getOutputStream();
  os.write(result);
  
%>