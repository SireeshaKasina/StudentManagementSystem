package test;

import java.io.IOException;
import java.util.ArrayList;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@SuppressWarnings("serial")
@WebServlet("/viewdetails")
public class StudentViewDetalisServlet extends HttpServlet
{
	@SuppressWarnings("unchecked")
	protected void doGet(HttpServletRequest req,HttpServletResponse res)throws
	ServletException,IOException
	{
		HttpSession hs = req.getSession(false);
		if(hs==null)
		{
			req.setAttribute("msg","Session Expired...<br>");
			req.getRequestDispatcher("Msg.jsp").forward(req, res);
		}
		else
		{
			String rollno=req.getParameter("rollno");
//			System.out.println(rollno);
//			StudentBean sb=new StudentViewDetailsDao().retrive(rollno);
//			hs.setAttribute("sbean", sb);
//			req.getRequestDispatcher("StudentViewDetails.jsp").forward(req, res);
//		
			ArrayList<StudentBean> al = new StudentViewDetailsDao().retrive(rollno);
			hs.setAttribute("alist", al);//List Object added to Session
			req.getRequestDispatcher("StudentViewDetails.jsp").forward(req, res);
		
			}
	}
}
