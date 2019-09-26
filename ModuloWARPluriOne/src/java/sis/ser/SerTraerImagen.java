package sis.ser;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class SerTraerImagen
	extends HttpServlet{
	public SerTraerImagen(){
	}

	public void destroy(){}

	protected void doGet(HttpServletRequest request,HttpServletResponse response) throws ServletException,IOException{
		processRequest(request,response);
	}

	protected void doPost(HttpServletRequest request,HttpServletResponse response) throws ServletException,IOException{
		processRequest(request,response);
	}

	/**
	 * processRequest
	 *
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 */
	private void processRequest(HttpServletRequest request,HttpServletResponse response){
		try{

			ServletOutputStream out = response.getOutputStream();
			response.setContentType("image/jpg");
			int id = Integer.parseInt(request.getParameter("idImagen"));
			byte[] muestraImagen = null;
			//muestraImagen = new sis.ejb.AccesoEJB().inicializaEjbGrupos().traerImagen(id);
			out.write(muestraImagen);
			out.flush();
			out.close();

		}
		catch(Exception e){
			e.printStackTrace();
		}

	}

}
