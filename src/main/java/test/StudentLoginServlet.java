package test;


import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/slogin")
@SuppressWarnings("serial")
public class StudentLoginServlet extends HttpServlet
{
	protected void doPost(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException
	{
		String rollNo=req.getParameter("rollno");
		System.out.println(rollNo);
		StudentBean sb=new StudentLoginDao().login(rollNo);
		if(sb==null)
		{
			req.setAttribute("msg", "Invalid Login process...<br>");
			req.getRequestDispatcher("Msg.jsp").forward(req, res);
		}
		else
		{
			HttpSession hs=req.getSession();
			hs.setAttribute("sbean", sb);
			req.getRequestDispatcher("StudentLoginSuccess.jsp").forward(req, res);
		}
	}
}

