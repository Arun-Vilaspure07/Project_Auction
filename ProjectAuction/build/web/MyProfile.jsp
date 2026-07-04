<%@page import="java.sql.*"%>
<%@page import="db.DB"%>
<!DOCTYPE html>
<html lang="en" style="background: url('images/green background.jpg')">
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
<%
    String username=(String)session.getAttribute("ename");
%>
<body >
      <div id="wrapper">
        <div class="overlay"></div>
        <!-- Sidebar -->
        <nav class="navbar navbar-inverse navbar-fixed-top" id="sidebar-wrapper" role="navigation"  style="background: url('images/menu1.jpg')">
            <ul class="nav sidebar-nav">
                <li class="sidebar-brand">
                    <a href="#">
                      Project Allocation 
                    </a>
                </li>
                <li>
                    <a href="EmployeeHome.jsp"><i class="fa fa-fw fa-home"></i>Employee Home</a>
                </li>
                <li>
                    <a href="MyProfile.jsp"><i class="fa fa-fw fa-folder"></i>View My Profile</a>
                </li>
                <li>
                    <a href="My_Projects.jsp"><i class="fa fa-fw fa-cog"></i>Search  Projects</a>
                </li>
                <li>
                    <a href="View_Projects.jsp"><i class="fa fa-fw fa-cog"></i>View Assigned Projects</a>
                </li>
                <li>
                    <a href="Feedback_User.jsp"><i class="fa fa-fw fa-cog"></i>Feedback</a>
                </li>
                <li>
                    <a href="Logout.jsp"><i class="fa fa-fw fa-bank"></i>Logout</a>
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
                        <h1 id="logo" style="text-transform: capitalize"><%=username%> &emsp;(Dash Board)</h1>
                    </div>
                    <div class="main-header__bottom">
                        <nav class="main-header__menu">
                            <a href="EmployeeHome.jsp">Home</a>
                            <a href="MyProfile.jsp">View My Profile</a>
                            <a href="Logout.jsp">Logout</a>
                        </nav>
                    </div>
                    </div>
                </div>
                <button class="menu-button" id="js-menu-button">
                    <div class="menu-button__hb" id="js-hamburger"><span></span></div> 
                </button>
            </header>
            </div>
            <br><br>
            <h1 align="center">Project Allocation And Auction Community System Through Online</h1>
            <hr  style="border-bottom: dotted 3px;">
            <br>
            
            <table align="center" style="
                    background: whitesmoke;
                    width: 382px;
                    padding-left: 151px;
                    text-align: center;
                    line-height: 3;
                    border-radius: 12px;
                    font-family: cursive;
                    font-weight: bold;
                    font-size: 15px;
                    color: navy;
            " border="1">
                <%
                    DB ss=new DB();
                    Connection con=ss.Con();
                    PreparedStatement query=con.prepareStatement("select * from employee where employee_name='"+username+"' ");
                    ResultSet rs=query.executeQuery();
                    if(rs.next())
                    {
                        
                        %>
                            <tr><td colspan="2"><h4 style="color: purple">View My Profile</h4></td></tr>
                            <tr><td>User Name</td><td><%=rs.getString("employee_name")%></td></tr>
                            <tr><td>Mobile</td><td><%=rs.getString("mobile")%></td></tr>
                             <tr><td>Dob</td><td><%=rs.getString("dob")%></td></tr>
                            <tr><td>Email</td><td><%=rs.getString("email")%></td></tr>
                            <tr><td>Gender</td><td><%=rs.getString("gender")%></td></tr>
                            <tr><td>Address</td><td><%=rs.getString("address")%></td></tr>
                            <tr><td>Designation</td><td><%=rs.getString("designation")%></td></tr>
                            <tr><td>Account Status</td><td>Active</td></tr>
                        <%
                    }
                %>
                </table>
            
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
