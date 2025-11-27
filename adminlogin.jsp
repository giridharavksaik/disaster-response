
<%@ page import="java.sql.*"%>

<%@ page import="javax.servlet.http.*"%>
<%
            String u=request.getParameter("t1");
            String p=request.getParameter("t2");
            response.setContentType("text/html");
        try
        {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","system","manager");
            Statement st=con.createStatement();
            ResultSet rs=st.executeQuery("select * from adminlogin");
            int flag=0;
	    String name=null;
            while(rs.next())
            {
                if(u.equals(rs.getString(1)) && p.equals(rs.getString(2)))
                {
                    flag=1;
			name=rs.getString(1);
                    break;
                } 
            }
            if(flag==1)
            {	out.println(name);
                RequestDispatcher rd=request.getRequestDispatcher("adminindex.html");
                rd.forward(request,response);
            }
            else
            {
                out.println("Sorry,user name and password is wrong");
                RequestDispatcher rd=request.getRequestDispatcher("/form1.html");
                rd.include(request,response);
            }
            con.close();
        }
        catch(Exception e)
        {
            out.println(e);
        }
%>
