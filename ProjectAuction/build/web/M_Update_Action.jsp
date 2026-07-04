<%@page import="db.DB"%>
<%@page import="java.sql.*"%>
<%
    
    String id=request.getParameter("id");
    String ptitle=request.getParameter("ptitle");
    String des=request.getParameter("des");
    String cat=request.getParameter("cat");
    String sdate=request.getParameter("sdate");
    String edate=request.getParameter("edate");
    String skill=request.getParameter("skill");
    String req=request.getParameter("req");
    Connection con=new DB().Con();
    PreparedStatement select=con.prepareStatement("update projects set project_name='"+ptitle+"',des='"+des+"',cat='"+cat+"',sdate='"+sdate+"',edate='"+edate+"',skill='"+skill+"',req='"+req+"' where id='"+id+"' ");
    select.executeUpdate();
    System.out.println(select);
    out.println("<script type=\"text/javascript\">"); 			
    out.println("alert(\"Successfully Updated\")");
    out.println("</script>");
    RequestDispatcher rd=request.getRequestDispatcher("ProjectsInfoAction.jsp");   
    rd.include(request, response);
%>