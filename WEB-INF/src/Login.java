import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import java.io.*;
public class Login extends HttpServlet
{
    public void service(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException
    {
            PrintWriter out=res.getWriter();
            String u=req.getParameter("t1");
            String p=req.getParameter("t2");
            res.setContentType("text/html");
        try
        {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","system","manager");
            Statement st=con.createStatement();
            ResultSet rs=st.executeQuery("select * from signup");
            int flag=0;
	    String name=null;
            while(rs.next())
            {
                if(u.equals(rs.getString(3)) && p.equals(rs.getString(4)))
                {
                    flag=1;
			name=rs.getString(1);
                    break;
                } 
            }
            if(flag==1)
            {	out.println(name);
                RequestDispatcher rd=req.getRequestDispatcher("index.html");
                rd.forward(req,res);
            }
            else
            {
                out.println("Sorry,user name and password is wrong");
                RequestDispatcher rd=req.getRequestDispatcher("form.html");
                rd.include(req,res);
            }
            con.close();
        }
        catch(Exception e)
        {
            out.println(e);
        }
            
    }
}
