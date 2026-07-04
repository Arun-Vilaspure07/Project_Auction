<%@page import="mail.mail"%>
<%@page import="db.DB"%>
<%@page import="java.sql.*"%>
<%
    String ename=request.getParameter("ename");
    String mail=request.getParameter("mail");   
    String id=request.getParameter("pid");
    String ptitle=request.getParameter("ptitle");
    String price=request.getParameter("price");
    Connection con=new DB().Con();
    PreparedStatement query=con.prepareStatement("update bidding set status='accept' where pid='"+id+"' and bid='"+price+"' ");
    query.executeUpdate();
    System.out.println(query);
    mail m=new mail(); 
    String subject="Confirmation Mail For Auction";
    String message="Your Bidding is Confirmed.. Please Start the Projects.  ";
    m.sendFromGMail("otpmessenger", "qawsedrftg",mail, subject,message);
    out.println("<script type=\"text/javascript\">"); 			
    out.println("alert(\"Successfully Updated\")");
    out.println("</script>");
    RequestDispatcher rd=request.getRequestDispatcher("ReviewHome.jsp");   
    rd.include(request, response);
%>