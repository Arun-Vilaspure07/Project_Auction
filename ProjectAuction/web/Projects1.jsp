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
                        <h1 id="logo" style="text-transform: capitalize">Appraiser's View</h1>
                    </div>
                    <div class="main-header__bottom">
                        <nav class="main-header__menu">
                            <a href="ManagerHome.jsp">Home</a>
                            <a href="ProjectsInfo.jsp" style="background: black;border-radius: 6px;">Project Info</a>
                            <a href="Projects_Scope.jsp">Project Scope and Artifacts</a>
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
            <div align="justify" style="
                width: 1046px;
                margin-left: 148px;
                font-family: cursive;
                font-size: 13px;
                color: navy;
                background: white;
                border-radius: 18px;
                padding: 109px;
                border-style: groove;
            ">
                <h1 align="center" style="color: navy; text-transform: capitalize;">Choose Team Members</h1>
                <hr  style="border-bottom: dotted 3px;">
                <form action="ProjectsInfoAction.jsp">
                <table align="center" style="line-height: 5;font-size: medium;font-family: -webkit-pictograph;">
                    <tr>
                        <td>Choose TM Name&emsp;</td>
                        <td>
                            <select name="tm">
                                <%
                                    String pro_id=request.getParameter("type");
                                    session.setAttribute("type", pro_id);
                                    PreparedStatement query=new DB().Con().prepareStatement("SELECT projects.id, features.pro_id,features.employee_name, projects.project_name FROM features INNER JOIN projects ON projects.id=features.pro_id where pro_id='"+pro_id+"' GROUP BY employee_name; ");
                                    ResultSet rs=query.executeQuery();
                                    while(rs.next())
                                    {
                                        %>
                                            <option value="<%=rs.getString("employee_name")%>"><%=rs.getString("employee_name")%></option>
                                        <%
                                    }
                                %>
                                
                            </select>
                        </td>
                    </tr>
                    <tr><td colspan="2" align="center"><input type="submit" value="Check Status" style="
                    width: 122px;
                    height: 39px;
                    border: black;
                    border-radius: 7px;
                    color: black;
                    background: darkkhaki;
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
