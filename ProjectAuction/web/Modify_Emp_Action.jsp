<%@page import="db.DB"%>
<%@page import="java.sql.*"%>
<%
    String id=request.getParameter("id");
    String name=request.getParameter("name");
    String password=request.getParameter("password");
    String mobile=request.getParameter("mobile");
    String dob=request.getParameter("dob");
    String email=request.getParameter("email");
    String gender=request.getParameter("gender");
    String address=request.getParameter("address");
    String designation=request.getParameter("designation");
    
    Connection con=new DB().Con();
    PreparedStatement select=con.prepareStatement("update employee set employee_name='"+name+"',mobile='"+mobile+"',dob=     '"+dob+"',"
            + "password='"+password+"',email='"+email+"',gender='"+gender+"',address='"+address+"'"
            + ",designation='"+designation+"' where id='"+id+"' ");
    select.executeUpdate();
    
    out.println("<script type=\"text/javascript\">"); 			
    out.println("alert(\"Successfully Modified\")");
    out.println("</script>");
    RequestDispatcher rd=request.getRequestDispatcher("Employee_Details.jsp");   
    rd.include(request, response);
%>