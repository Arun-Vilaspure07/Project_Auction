<%@page import="db.DB"%>
<%@page import="java.sql.*"%>
<%
    String s_no=request.getParameter("s_no");
    String cd=request.getParameter("cd");
    String percentage=request.getParameter("percentage");
    String type=(String)session.getAttribute("type");
    Connection con=new DB().Con();
    PreparedStatement select=con.prepareStatement("update features set actual_completion_date='"+cd+"',percentage='"+percentage+"' where s_no='"+s_no+"' ");
    select.executeUpdate();
    
//    out.println("<script type=\"text/javascript\">"); 			
//    out.println("alert(\"Successfully Updated\")");
//    out.println("</script>");
//    RequestDispatcher rd=request.getRequestDispatcher("My_Projects_Action.jsp?type="+type);
//    rd.include(request, response);
    
    response.sendRedirect("My_Projects_Action.jsp?type="+type);   
%>