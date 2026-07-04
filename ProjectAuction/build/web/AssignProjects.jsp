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
      
      <!--java compiler-->
        <script type="text/javascript" src="js/jquery.js"></script>
        <!--<link rel="stylesheet" type="text/css" href="css/style3.css">-->
        <script language="javascript" type="text/javascript" src="editarea/edit_area_full.js"></script>
        <script language="javascript" type="text/javascript">
        editAreaLoader.init({
                id : "editor",		// textarea id
                syntax: "java",		// syntax to be uses for highgliting
                start_highlight: true,		// to display with highlight mode on start-up
                allow_toggle: false,
                toolbar: "search, go_to_line, fullscreen, |, undo, redo, |, select_font, |, syntax_selection, |, change_smooth_selection, highlight, reset_highlight, |, help",
                show_line_colors: true,
                syntax_selection_allow: "css,html,js,sql,java",
                replace_tab_by_spaces: 4,
                language: "zh",
                submit_callback: "Run()"
        });
        </script>
<!--end code-->
</head>
<body onload="autofill()">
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
            <br><br>
            <div align="justify" style="
                width: 1000px;
                height: 950px;
                margin-left: 120px;
                font-family: cursive;
                font-size: 13px;
                border-radius: 18px;
                padding: 25px;
                border-style: groove;
            ">
                <%--<%@include file="PieChart.jsp"%>--%>
                <h1 align="center">Project Creation</h1>
                <hr  style="border-bottom: dotted 3px;">
                <style>
                    #des
                    {
                        font-family: initial;
                        width: 210px;
                        height: 36px;
                        color: brown;
                        border-radius: 6px;
                        font-weight: bold;
                    }
                </style>
                
                <form action="Assign.jsp">
                <table align="center" style="line-height: 5;font-size: medium;font-family: -webkit-body;">
                    <tr>
                        <td>Project Title:</td>
                        <td><input type="text" name="ptitle" required="" id="des"></td>
                    </tr>
                    
                    <tr>
                        <td>Project Description</td>
                        <td>
                            <textarea name="des" id="des" style="font-size: 14px; margin: 0px; height: 100px; width: 250px; color: navy; line-height: 2;" required></textarea>
                        </td>
                    </tr>
                    
                    <tr>
                        <td>Category:</td>
                        <td>
                            <select name="cat" id="des">
                                <option selected="" disabled="">choose one</option>
                                <option value="Logo Creation">Logo Creation</option>
                                <option value="Website Design">Website Design</option>
                                <option value="Database Connection">Database Connection</option>
                                <option value="Bugs Solution">Bugs Solution</option>
                            </select>
                        </td>
                    </tr>
                    
                    <tr>
                        <td>End Date For Bidding</td>
                        <td>
                            <input type="date" class="sdate" name="sdate" required="" id="des" >
                        </td>
                    </tr>
                    
                    <tr>
                        <td>End Date for Project</td>
                        <td>
                            <input type="date" class="edate" name="edate" required="" id="des">
                        </td>
                    </tr>
                    
                    <tr>
                        <td>Skills</td>
                        <td>
                            <input name="skill" id="des" required >
                        </td>
                    </tr>
                    
                    <tr>
                        <td>Requirement</td>
                        <td>
                            <textarea name="req" id="des" style="font-size: 14px; margin: 0px; height: 100px; width: 250px; color: navy; line-height: 2;" required></textarea>
                        </td>
                    </tr>
                    
                    <tr><td colspan="2" align="center"><input type="submit" value="Create" style="
                    width: 100px;
                    height: 30px;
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
