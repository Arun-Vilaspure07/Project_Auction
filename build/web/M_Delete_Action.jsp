<%@page import="db.DB"%>
<%@page import="java.sql.*"%>
<%
    String s_no=request.getParameter("id");
    String tit=request.getParameter("tit");
  
    Connection con=new DB().Con();
        PreparedStatement select=con.prepareStatement("delete from projects where id='"+s_no+"' and project_name='"+tit+"' ");
        select.executeUpdate();
        out.println("<script type=\"text/javascript\">");
        out.println("alert(\"Successfully Deleted\")");
        out.println("</script>");
        RequestDispatcher rd=request.getRequestDispatcher("ProjectsInfoAction.jsp");
        rd.include(request, response);
 
%>