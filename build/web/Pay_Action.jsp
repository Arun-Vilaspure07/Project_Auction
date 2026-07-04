<%@page import="mail.mail"%>
<%@page import="db.DB"%>
<%@page import="java.sql.*"%>
<%
    
    String id=request.getParameter("sid");
    String pid=request.getParameter("pid");
    String ptitle=request.getParameter("ptitle");
    String uname=request.getParameter("uname");
    String mail=request.getParameter("mail");
    String bank=request.getParameter("bank");
    String cnumber=request.getParameter("cnum");
    String edate=request.getParameter("edate");
    String ccv=request.getParameter("ccv");
    Connection con=new DB().Con();
    PreparedStatement select=con.prepareStatement("update pro_status set bank='"+bank+"',cnumber='"+cnumber+"',edate='"+edate+"',ccv='"+ccv+"' where id='"+id+"' and pid='"+pid+"' ");
    select.executeUpdate();
    System.out.println(select);
    mail m=new mail(); 
    String subject="Payment Confirmation Mail";
    String message="Hi "+uname+"<br>"+
                        ". You was completed the project "+ptitle+ " Successfully. So, i have to pay the project Cost.."
            + "Thank You";
   // String[] em=email;
    m.sendFromGMail("otpmessenger", "qawsedrftg",mail, subject,message);
    out.println("<script type=\"text/javascript\">"); 			
    out.println("alert(\"Successfully Updated\")");
    out.println("</script>");
    RequestDispatcher rd=request.getRequestDispatcher("View_staprojects.jsp");   
    rd.include(request, response);
%>