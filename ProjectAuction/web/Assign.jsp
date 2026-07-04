<%-- 
    Document   : Assign
    Created on : 9 Oct, 2018, 3:22:34 PM
    Author     : DLK-E1
--%>
<%@page import="java.sql.*"%>
<%@page import="db.DB"%>
<%
    String ptitle=request.getParameter("ptitle");
    String des=request.getParameter("des");
    String cat=request.getParameter("cat");
    String sdate=request.getParameter("sdate");
    String edate=request.getParameter("edate");
    String skill=request.getParameter("skill");
    String req=request.getParameter("req");
    Connection con=new DB().Con();        
    {
        PreparedStatement query=con.prepareStatement("insert into projects(project_name,des,cat,sdate,edate,skill,req)"
                + "values('"+ptitle+"','"+des+"','"+cat+"','"+sdate+"','"+edate+"','"+skill+"','"+req+"')");
        query.executeUpdate();
    }
    out.println("<script type=\"text/javascript\">");
    out.println("alert(\"Project Created Successfully\")");
    out.println("</script>");
    RequestDispatcher rd=request.getRequestDispatcher("AssignProjects.jsp");
    rd.include(request, response);
%>