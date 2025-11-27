

import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import java.io.*;
public class Signup extends HttpServlet
{
    public void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException
    {
            PrintWriter out=res.getWriter();
            String fn=req.getParameter("t1");
            String ln=req.getParameter("t2");
            String em=req.getParameter("t3");
            String p=req.getParameter("t4");
            String cp=req.getParameter("t5");
            res.setContentType("text/html");
        try
        {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","system","manager");
            PreparedStatement pt=con.prepareStatement("insert into signup values(?,?,?,?,?)");
            pt.setString(1,fn);
            pt.setString(2,ln);
            pt.setString(3,em);
            pt.setString(4,p);
            pt.setString(5,cp);
            int i=pt.executeUpdate();
            if(i==1)
            {
                out.println("registered successfully");
            }
          
            con.close();
        }
        catch(Exception e)
        {
            out.println(e);
        }
            
    }
}

