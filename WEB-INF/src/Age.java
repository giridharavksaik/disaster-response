import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
public class Age extends HttpServlet
{
public void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException
{
PrintWriter out=res.getWriter();
String a=req.getParameter("t2");
Cookie c[]=req.getCookies();
String na=c[0].getValue();
out.println("<html>");
out.println("Name:"+na);
out.println("Age:"+a);
out.println("</html>");
}
}
