<%@page import="mail.mail"%>
<%@page import="db.DB"%>
<%@page import="java.sql.*"%>
<%
    String ename=request.getParameter("ename");
    String mail=request.getParameter("mail");
    String desig=request.getParameter("desig");
    String id=request.getParameter("id");
    String ptitle=request.getParameter("ptitle");
    String des=request.getParameter("des");
    String cat=request.getParameter("cat");
    String sdate=request.getParameter("sdate");
    String edate=request.getParameter("edate");
    String skill=request.getParameter("skill");
    String req=request.getParameter("req");
    String price=request.getParameter("bid");
    Connection con=new DB().Con();
    PreparedStatement query=con.prepareStatement("insert into bidding(ename,mail,desig,pid,ptitle,des,cat,sdate,edate,skill,req,bid)values('"+ename+"','"+mail+"','"+desig+"','"+id+"','"+ptitle+"','"+des+"','"+cat+"','"+sdate+"','"+edate+"','"+skill+"','"+req+"','"+price+"')");
    query.executeUpdate();
    System.out.println(query);
    mail m=new mail(); 
    String subject="Confirmation Mail For Bidding";
    String message="Your request has been added succefully to auction confrimation..  ";
    m.sendFromGMail("otpmessenger", "qawsedrftg",mail, subject,message);
    out.println("<script type=\"text/javascript\">"); 			
    out.println("alert(\"Successfully Updated\")");
    out.println("</script>");
    RequestDispatcher rd=request.getRequestDispatcher("My_Projects.jsp");   
    rd.include(request, response);
%>