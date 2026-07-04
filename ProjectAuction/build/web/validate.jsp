<%@page import="mail.mail"%>
<%@page import="db.DB"%>
<%@page import="java.sql.*"%>
<%@page import="java.util.Date"%>
<%@page import="java.util.Calendar"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.time.LocalDateTime"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    //Getting current date
    Calendar cal = Calendar.getInstance();
    //Displaying current date in the desired format
    System.out.println("Current Date: "+sdf.format(cal.getTime()));
    //Number of Days to add
    cal.add(Calendar.DAY_OF_MONTH, 1);  
    //Date after adding the days to the current date
    String cdate = sdf.format(cal.getTime()); 
    Date date2=new SimpleDateFormat("yyyy-MM-dd").parse(cdate);
    //Displaying the new Date after addition of Days to current date
    System.out.println("Date after Addition: "+cdate);
    String sdate=request.getParameter("sdate"); 
    Date date1=new SimpleDateFormat("yyyy-MM-dd").parse(sdate);
    if(date2.before(date1)){        
        RequestDispatcher rd=request.getRequestDispatcher("bidding.jsp");   
        rd.include(request, response);
    }
    else{
        out.println("<script type=\"text/javascript\">"); 			
        out.println("alert(\"The bidding date was expired\")");
        out.println("</script>");
        RequestDispatcher rd=request.getRequestDispatcher("My_Projects.jsp");   
        rd.include(request, response);
    }
    
    
%>