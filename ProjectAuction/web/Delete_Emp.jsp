<%@page import="db.DB"%>
<%@page import="java.sql.*"%>
<%
    String id=request.getParameter("id");
    Connection con=new DB().Con();
    PreparedStatement select=con.prepareStatement("delete from employee where id='"+id+"' ");
    select.executeUpdate();
    
    out.println("<script type=\"text/javascript\">"); 			
    out.println("alert(\"Successfully Deleted\")");
    out.println("</script>");
    RequestDispatcher rd=request.getRequestDispatcher("Employee_Details.jsp");   
    rd.include(request, response);
%>