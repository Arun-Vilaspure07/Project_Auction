<%@page import="db.DB"%>
<%@page import="java.sql.*"%>
<%
    String dum=request.getParameter("status"); 
    String status=dum.substring(0,dum.lastIndexOf("/"));
    String id=dum.substring(dum.lastIndexOf("/")+1,dum.length());
    String pro_id=request.getParameter("pro_id");
    
    Connection con=new DB().Con();
    
    if(request.getParameter("temp")!=null)
    {
        System.out.println("If ( status= "+status+"  pro_id= "+pro_id+"  s_no= "+id+"  )");
        PreparedStatement select=con.prepareStatement("update features set status='"+status+"' where s_no='"+id+"' ");
        select.executeUpdate();
        
//        out.println("<script type=\"text/javascript\">");
//        out.println("alert(\"Status Updated\")");
//        out.println("</script>");
        RequestDispatcher rd=request.getRequestDispatcher("My_Projects_Action.jsp?type="+pro_id);   
        rd.include(request, response);
    }
    else
    {
        System.out.println("Else ( status= "+status+"  pro_id= "+pro_id+"  s_no= "+id+"  )");
        PreparedStatement select=con.prepareStatement("update projects set status='"+status+"' where id='"+id+"' ");
        select.executeUpdate();
        
//        out.println("<script type=\"text/javascript\">");
//        out.println("alert(\"Status Updated\")");
//        out.println("</script>");
        RequestDispatcher rd=request.getRequestDispatcher("My_Projects_Action.jsp?type="+id);   
        rd.include(request, response);
    }
%>