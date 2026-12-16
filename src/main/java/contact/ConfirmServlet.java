package contact;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/contact/confirm")
public class ConfirmServlet extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		  
		String onamae = request.getParameter("onamae");
		request.setAttribute("onamae", onamae);
		String mail_address = request.getParameter("mail_address");
		request.setAttribute("mail_address", mail_address);
		String sex = request.getParameter("sex");
		request.setAttribute("sex", sex);
		String[] cates = request.getParameterValues("cates");
		request.setAttribute("cates", cates);
		String pref= request.getParameter("pref");
		request.setAttribute("pref", pref);
		String message = request.getParameter("message");
		request.setAttribute("message", message);
		  
	    request.getRequestDispatcher("/WEB-INF/jsp/confirm.jsp").forward(request, response);
	}
}
