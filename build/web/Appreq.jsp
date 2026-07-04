<%@page import="mail.mail"%>
<%@page import="java.sql.*"%>
<%@page import="db.DB"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Project Allocation And Auction Community System Through Online</title>
  <link rel="stylesheet" href="css/bg1.css">
  <link rel='stylesheet prefetch' href='css/bg2.css'>
      <link rel="stylesheet" href="css/style.css">
      <link rel="icon" type="image/png" href="images/Icon.ico"/>
      <!--This is Header red color Style only-->
      <link href="css/header.css" rel="stylesheet" type="text/css"/>
      <link rel="stylesheet" href="css/header1.css">
      <!--End Code-->
      
</head>
<body>
     <div id="wrapper">
        <div class="overlay"></div>
        <!-- Sidebar -->
        <nav class="navbar navbar-inverse navbar-fixed-top" id="sidebar-wrapper" role="navigation"  style="background: url('images/menu1.jpg')">
             <ul class="nav sidebar-nav">
                <li class="sidebar-brand">
                    <a href="#">
                      Project Allocation And Auction 
                    </a>
                </li>
                <li>
                    <a href="ReviewHome.jsp"><i class="fa fa-fw fa-home"></i>Admin Home</a>
                </li>
                <li>
                    <a href="AssignProjects.jsp"><i class="fa fa-fw fa-file-o"></i>Task Creation</a>
                </li>
                 <li>
                    <a href="ProjectsInfoAction.jsp"><i class="fa fa-fw fa-file-o"></i>Manage Assigned Projects</a>
                </li>
                 <li>
                    <a href="Appreq.jsp"><i class="fa fa-fw fa-file-o"></i>Auction Confirmation</a>
                </li>
                <li>
                    <a href="View_staprojects.jsp"><i class="fa fa-fw fa-file-o"></i>View Projects Status</a>
                </li>
                <li>
                    <a href="index.jsp"><i class="fa fa-fw fa-file-o"></i>Logout</a>
                </li>
            </ul>
        </nav>
        <!-- /#sidebar-wrapper -->

        <!-- Page Content -->
        <div id="page-content-wrapper">
          <button type="button" class="hamburger is-closed animated fadeInLeft" data-toggle="offcanvas">
            <span class="hamb-top"></span>
            <span class="hamb-middle"></span>
            <span class="hamb-bottom"></span>
          </button>
            <!--Header Coding -->
            <div class="container"> 
            <header id="js-rotate" class="main-header">
                <div class="main-header__content">
                    <div class="main-header__perspective">
                    <div class="main-header__front">
                        <h1 id="logo" style="text-transform: capitalize">Admin Dashboard</h1>
                    </div>
                    <div class="main-header__bottom">
                        <nav class="main-header__menu">
                            <a href="ReviewHome.jsp" style="background: black;border-radius: 6px;">Home</a>
                            <a href="AssignProjects.jsp">Task Creation</a>
                            <a href="ProjectsInfoAction.jsp">Manage Assigned Projects</a>
                            <a href="Projects_Scope.jsp">Auction Confirmation</a>
                            <a href="index.jsp">Logout</a>
                        </nav>
                    </div>
                    </div>
                </div>
                <button class="menu-button" id="js-menu-button">
                    <div class="menu-button__hb" id="js-hamburger"><span></span></div> 
                </button>
            </header>
            </div>
            <br>
            <h1 align="center">Bidding Request</h1>
            <hr  style="border-bottom: dotted 3px;">
            <div style="
                width: 1122px;
                margin-left: 130px;
                font-size: 13px;
                border-radius: 18px;
                border-style: groove;
                ">
                <br><br>
                <h4 style="color:navy; margin-left: 25%;">Auction Confirmation</h4>
                <table align="center" style="padding: 5px; width: 1000px;line-height: 3;font-size: medium;font-family: -webkit-pictograph;text-align: center;background: black;border-radius: 11px;" border="1">
                    <tr style="color: navy;font-weight: bold;">
                        <td>Username</td>
                        <td>Mail ID</td>
                        <td>Designation</td>
                        <td>Project ID</td>
                        <td>Project Title</td>
                        <td>Description</td>
                        <td>Category</td>                        
                        <td>Price</td>
                        <td>Action</td>
                    </tr>
                <%
                    String pr="",pt="";
                    PreparedStatement query=new DB().Con().prepareStatement("SELECT ptitle,MIN(bid) AS price FROM bidding GROUP BY ptitle ");
                    ResultSet r=query.executeQuery();
                    while(r.next()){
                        pt=r.getString("ptitle");
                        pr=r.getString("price");
                    PreparedStatement query2=new DB().Con().prepareStatement("SELECT * FROM bidding  WHERE buy>0 ORDER BY sdate DESC ");
                    ResultSet rs2=query2.executeQuery();
                    while(rs2.next())
                    {
                    PreparedStatement query1=new DB().Con().prepareStatement("SELECT * from bidding where bid='"+pr+"' ");
                    ResultSet rs=query1.executeQuery();
                    while(rs.next())
                    {
                        String ename=rs.getString("ename");
                        String mail=rs.getString("mail");
                        String desig=rs.getString("desig");
                        String pid=rs.getString("pid");
                        String price=rs.getString("bid");
                        String ptitle=rs.getString("ptitle");
                        String des=rs.getString("des");
                        String cat=rs.getString("cat");
                        mail m=new mail(); 
                        String mail1="priyanarayanan1996@gmail.com";
                        String subject="Efficient User Identification";
                        String message=" Efficient User:"+ename+ "project Id:"+pid+" Project Title:"+ptitle+ " and the cost of the project is:"+price;
                        m.sendFromGMail("otpmessenger", "qawsedrftg",mail1, subject,message);
                        System.out.println("mail sent");
                        %>
                            <tr style="color: navy;">
                                <td><%=ename%></td>
                                <td><%=mail%></td>
                                <td><%=desig%></td>
                                <td><%=pid%></td>
                                <td><%=ptitle%></td>
                                 <td><%=des%></td>
                                  <td><%=cat%></td>
                                  <td><%=price%></td>
                                  <td><a href="auction_confrim.jsp?ename=<%=ename%>&&mail=<%=mail%>&&pid=<%=pid%>&&ptitle=<%=ptitle%>&&price=<%=price%>" style="color: red!important;">Confirm</a></td>
                            </tr>
                        <%
                    }
                    }
                    %><%}%>
                </table>
                <br><br>
            </div>
        </div>
        <!-- /#page-content-wrapper -->
    </div>
    <!-- /#wrapper -->
  <script src='js/bgjs.js'></script>
<script src='js/bgjs1.js'></script>
    <script  src="js/index.js"></script>
    
     <script  src="js/index1.js"></script>
</body>
</html>
