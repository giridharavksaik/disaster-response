import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
public class Name extends HttpServlet
{
public void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException
{ 
String n=req.getParameter("t1");
Cookie c=new Cookie("name",n);
res.addCookie(c);
RequestDispatcher rd=req.getRequestDispatcher("age.html");
rd.forward(req,res);
}
}
