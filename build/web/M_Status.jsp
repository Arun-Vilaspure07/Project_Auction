<%@page import="db.DB"%>
<%@page import="java.sql.*"%>
<%
    String dum=request.getParameter("status"); 
    String status=dum.substring(0,dum.lastIndexOf("/"));
    String pro_id=dum.substring(dum.lastIndexOf("/")+1,dum.length());
    
    String tm=(String)session.getAttribute("tm");
    
    System.out.println("This is status "+status);
    System.out.println("This is pro_id "+pro_id);
    
    Connection con=new DB().Con();
    
    if(request.getParameter("temp")!=null)
    {
        PreparedStatement select=con.prepareStatement("update features set status='"+status+"' where s_no='"+pro_id+"' ");
        select.executeUpdate();
    }
    else
    {
        PreparedStatement select=con.prepareStatement("update projects set status='"+status+"' where id='"+pro_id+"' ");
        select.executeUpdate();
    }
    
//    out.println("<script type=\"text/javascript\">");
//    out.println("alert(\"Status Updated\")");
//    out.println("</script>");
//    RequestDispatcher rd=request.getRequestDispatcher("ProjectsInfoAction.jsp?type="+pro_id+"&&tm="+tm);   
//    rd.include(request, response);
    response.sendRedirect("ProjectsInfoAction.jsp?type="+pro_id+"&&tm="+tm); 
%>