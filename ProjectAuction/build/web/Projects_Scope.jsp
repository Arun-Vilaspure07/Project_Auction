<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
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
<body>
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
                    <a href="ManagerHome.jsp"><i class="fa fa-fw fa-home"></i>Admin Home</a>
                </li>
                <li>
                    <a href="Employee_Details.jsp"><i class="fa fa-fw fa-cog"></i>Defect Detailed</a>
                </li>
                <li>
                    <a href="AssignProjects.jsp"><i class="fa fa-fw fa-cog"></i>Project Assignments</a>
                </li>
                <li>
                    <a href="ProjectsInfo.jsp"><i class="fa fa-fw fa-cog"></i>Projects info</a>
                </li>
                <li>
                    <a href="Projects_Scope.jsp"><i class="fa fa-fw fa-folder"></i>Projects Scope</a>
                </li>
                <li>
                    <a href="Risk_Assessment.jsp"><i class="fa fa-fw fa-bank"></i>Risk Assessment</a>
                </li>
                <li>
                    <a href="Communication.jsp"><i class="fa fa-fw fa-file-o"></i>Communication</a>
                </li>
                <li>
                    <a href="Assign_Bugs.jsp"><i class="fa fa-fw fa-file-o"></i>Project Feature Preview</a>
                </li>
                <li>
                    <a href="Bug_Status.jsp"><i class="fa fa-fw fa-file-o"></i>Defects Status</a>
                </li>
                <li>
                    <a href="Graph.jsp"><i class="fa fa-fw fa-file-o"></i>Graph</a>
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
                        <h1 id="logo" style="text-transform: capitalize">Admin's View</h1>
                    </div>
                    <div class="main-header__bottom">
                        <nav class="main-header__menu">
                            <a href="ManagerHome.jsp">Home</a>
                            <a href="ProjectsInfo.jsp">Projects_Info</a>
                            <a href="Projects_Scope.jsp" style="background: black;border-radius: 6px;">Projects Scope</a>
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
            <h1 align="center">Project Scope and Artifacts</h1>
            <hr  style="border-bottom: dotted 3px;">
            <div align="justify" style="
                width: 1046px;
                margin-left: 148px;
                font-size: 22px;
                border-radius: 18px;
                padding: 21px;
                border-style: groove;
            ">
                <form action="Project_Scope_Action.jsp">
                    <p align="center"><a href="View_Scope.jsp" style="color: black!important;font-size: large;">View Scope Report</a></p>
                <table align="center" style="line-height: 5;font-size: medium;font-family: -webkit-pictograph;">
                    <tr>
                        <td>Choose Project&emsp;</td>
                        <td>
                            <select name="type">
                                <%
                                    PreparedStatement query=new DB().Con().prepareStatement("SELECT projects.id, features.pro_id, projects.project_name FROM features INNER JOIN projects ON projects.id=features.pro_id GROUP BY project_name ");
                                    ResultSet rs=query.executeQuery();
                                    String pro_id="",pro_name="";
                                    while(rs.next())
                                    {
                                        %>
                                            <option value="<%=rs.getString("id")%>/<%=rs.getString("project_name")%>"><%=rs.getString("project_name")%></option>
                                        <%
                                    }
                                %>
                                
                            </select>
                        </td>
                    </tr>
                    <tr><td colspan="2" align="center"><input type="submit" value="Check Status" style="
                    width: 122px;
                    height: 39px;
                    border: red;
                    border-radius: 7px;
                    color: white;
                    background: cornflowerblue;
                    font-weight: bold;
                    "></td></tr>
                </table>
                </form>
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
