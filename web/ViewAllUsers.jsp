<%@page import="java.sql.*"%>
<%@page import="db.DB"%>
<!DOCTYPE html>
<html lang="en" >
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
<body style="background: url('images/background.jpg');background-size: contain;">
      <div id="wrapper">
        <div class="overlay"></div>
        <!-- Sidebar -->
        <nav class="navbar navbar-inverse navbar-fixed-top" id="sidebar-wrapper" role="navigation"  style="background: url('images/menu1.jpg')">
            <ul class="nav sidebar-nav">
                <li class="sidebar-brand">
                    <a href="#">
                      Project Allocation And Auction Community System Through Online
                    </a>
                </li>
                <li>
                    <a href="AdminHome.jsp"><i class="fa fa-fw fa-home"></i>Admin Home</a>
                </li>
                <li>
                    <a href="ViewAllUsers.jsp"><i class="fa fa-fw fa-folder"></i>View All Users</a>
                </li>
                <li>
                    <a href="AnsweredQueries.jsp"><i class="fa fa-fw fa-cog"></i>Doctor Answered Queries</a>
                </li>
                <li>
                    <a href="PendingQueries.jsp"><i class="fa fa-fw fa-bank"></i>Patients Pending Queries</a>
                </li>
                <li>
                    <a href="CloudNet.jsp"><i class="fa fa-fw fa-bank"></i>Cloud Net Controller</a>
                </li>
                <li>
                    <a href="Add.jsp"><i class="fa fa-fw fa-bank"></i>Add New Problems and Solutions</a>
                </li>
                <li>
                    <a href="ViewAddedData.jsp"><i class="fa fa-fw fa-bank"></i>View Added Data's</a>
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
                        <h1 id="logo" style="text-transform: capitalize">Admin Page</h1>
                    </div>
                    <div class="main-header__bottom">
                        <nav class="main-header__menu">
                            <a href="AdminHome.jsp">Admin Home</a>
                            <a href="ViewAllUsers.jsp">View All Users</a>
                            <a href="AnsweredQueries.jsp">Answered Queries</a>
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
            <br><br>
            <h1 align="center" style="color: navy;font-weight: bold;text-shadow: 2px 0px 2px white;">View All Users Details</h1>
            <br>
            
            <table align="center" style="
                    background: whitesmoke;
                    width: 1132px;
                    padding-left: 151px;
                    text-align: center;
                    line-height: 3;
                    border-radius: 12px;
                    font-family: cursive;
                    font-weight: bold;
                    font-size: 15px;
                    color: navy;
            " border="1">
                <tr style="background: brown;color: white;"><td>S.No</td><td>Employee Name</td><td>Mobile</td><td>Email</td><td>Gender</td><td>Address</td></tr>
                <%
                    DB ss=new DB();
                    Connection con=ss.Con();
                    PreparedStatement query=con.prepareStatement("select * from register");
                    ResultSet rs=query.executeQuery();
                    int i=0;
                    while(rs.next())
                    {
                        i++;
                        %>
                        <tr>
                            <td><%=rs.getString("username")%></td>
                            <td><%=rs.getString("password")%></td>
                            <td><%=rs.getString("mobile")%></td>
                            <td><%=rs.getString("email")%></td>
                            <td><%=rs.getString("gender")%></td>
                            <td><%=rs.getString("address")%></td>
                        </tr>
                        <%
                    }
                    if(i==0)
                    {
                        %>
                            <tr><td colspan="6">No users is there</td></tr>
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
