<%@page import="mail.mail"%>
<%@page import="db.DB"%>
<%@page import="java.sql.*"%>
<%
    
    String id=request.getParameter("sid");
    String pid=request.getParameter("pid");
    String ptitle=request.getParameter("ptitle");
    String uname=request.getParameter("uname");
    String feedback=request.getParameter("feedback");    
    Connection con=new DB().Con();
    PreparedStatement select=con.prepareStatement("update pro_status set feedback='"+feedback+"' where id='"+id+"' and pid='"+pid+"' ");
    select.executeUpdate();
    System.out.println(select);   
    out.println("<script type=\"text/javascript\">"); 			
    out.println("alert(\"Successfully Updated\")");
    out.println("</script>");
    RequestDispatcher rd=request.getRequestDispatcher("View_staprojects.jsp");   
    rd.include(request, response);
%>