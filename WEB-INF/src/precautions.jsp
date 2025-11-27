

<%@ page import="javax.servlet.http.*"%>
<%@ page import="java.sql.*"%>
<%
            String fn=request.getParameter("t1");

            response.setContentType("text/html");
        try
        {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","system","manager");
            PreparedStatement pt=con.prepareStatement("insert into precaution values(?)");
            pt.setString(1,fn);
            int i=pt.executeUpdate();
            if(i==1)
            {
                out.println("precautions saved");
            }
          
            con.close();
        }
        catch(Exception e)
        {
            out.println(e);
        }
            
%>

