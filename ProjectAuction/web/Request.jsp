<%-- 
    Document   : Request
    Created on : 9 Feb, 2019, 11:49:30 AM
    Author     : ADMIN
--%>

<%@page import="java.sql.*"%>
<%@page import="db.DB"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
       <%
       String name=request.getParameter("id");
       String pid=request.getParameter("pid");
       String status=request.getParameter("s");
       String perc=request.getParameter("p");
       String att=request.getParameter("att");
       String rate=request.getParameter("rate");
        DB ss=new DB();
        Connection con=ss.Con();
        PreparedStatement query=con.prepareStatement("insert into appraisal(emp,pid,status,per,att,rating)values('"+name+"','"+pid+"','"+status+"','"+perc+"','"+att+"','"+rate+"')");
        query.executeUpdate();
        PreparedStatement ps=con.prepareStatement("update features set request='sent' where request='not_sent' and employee_name='"+name+"'");
        ps.executeUpdate();
         out.println("<script type=\"text/javascript\">"); 			
                out.println("alert(\"Request Sent to Reviewer\")");
                out.println("</script>");
                RequestDispatcher rd=request.getRequestDispatcher("Appraisal.jsp");   
                rd.include(request, response);
       
       %>
    </body>
</html>
