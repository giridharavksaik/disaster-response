<%@ page import="java.util.ArrayList"%>
<%@ page import="java.io.*"%>
<%@ page import="javax.servlet.*"%>
<%@ page import="javax.servlet.http.*"%>
<%@ page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<script src="jquery.js"></script>
<style>
table,tr,td {
    border: 2px solid black;
    padding: 20px;
}
table {
    margin-left: 10%;
}
.bt,.bts:hover {
    color: white;
    background-color: rgb(0, 255, 102);
}
.bt:hover,.bts {
    color: white;
    background-color: red;
}
.n1 {
    width: 50px;
}
a{
    color:white;
    background-color:red;
    font-size:30px;
}
</style>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Cart</title>
</head>
<body>
<a href="index.html">Home</a>
    <table>
    <caption>weater precautions</caption>
    <tr><td>Todays precautions</td></tr>
<%
try {
    Class.forName("oracle.jdbc.driver.OracleDriver");
    Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "manager");
    Statement stmt = con.createStatement();
    ResultSet rs = stmt.executeQuery("SELECT * FROM precaution");
    int i = 1;
    while (rs.next()) {
%>    
<tr><td><%=rs.getString(1)%></td>
</tr>
<%
    i++;
}
con.close();
} catch(Exception e) {
    out.println(e);
}
finally {
    
}

%>
</table>
<script>
   $(".bts").click(function(e) {
        var rr = $(this).data('rr');
        $('#ss').val(rr); 
        $("#f1").submit(); 
    });
</script>
</body>
</html>
