<%@page import="java.sql.Connection"%>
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
            <div align="justify" style="width: 1106px;margin-left: 148px;font-size: 22px;border-radius: 18px;padding: 21px;border-style: groove;">
                
<!---------------------------------------------------------------------------------------->                
                <style>
                    table,tr,td,th
                    { 
                        padding: 5px;
                        align:center;
                        font-family: sans-serif!important;
                    }
                </style>
                <hr  style="border-bottom: dotted 3px;">
             
               <div>
                        <h4 style="color: navy; margin-left: 30%;">Manage Projects</h4>
                        <table align="left" style="width: 100%;text-align: center;font-size: 15px;" border="1">
                        <tr style="color: mediumvioletred;font-weight: bold;">
                            <td>Project Title</td>
                            <td>Description</td>
                            <td>Category</td>
                            <td>Due-date_Bidding</td>
                            <td>Due-date_Project</td>
                            <td>Skills</td>
                            <td>Requirements</td>
                            <td>Modify</td>
                            <td>Delete</td>
                        </tr> 
                           <%
                    PreparedStatement query=new DB().Con().prepareStatement("select * from projects ");
                    ResultSet rs=query.executeQuery();
                    while(rs.next())
                    {
                        String ptitle=rs.getString("project_name");
                        String des=rs.getString("des");
                        String cat=rs.getString("cat");
                        String sdate=rs.getString("sdate");
                        String edate=rs.getString("edate");
                        String skill=rs.getString("skill");
                        String req=rs.getString("req");
              
                 %>
                        <tr>
                            <td><%=ptitle%></td>
                            <td><%=des%></td>
                            <td><%=cat%></td>
                            <td><%=sdate%></td>
                            <td><%=edate%></td>
                            <td><%=skill%></td>
                            <td><%=req%></td>
                            <td><a href="M_Update.jsp?id=<%=rs.getString("id")%>&&tit=<%=ptitle%>" style="color: green!important; font-weight: bold;">Update</a></td>
                            <td>
                                <a href="M_Delete_Action.jsp?id=<%=rs.getString("id")%>&&tit=<%=ptitle%>" style="color: red!important;">Remove</a>
                            </td>

                                <%
                            }
                            %>
                        </tr>
                    </table>
                        <br><br>
        </div>
                            ==================================================================================
                            </div>
            </div>
        </div>
        <!-- /#page-content-wrapper -->
    <!-- /#wrapper -->
  <script src='js/bgjs.js'></script>
<script src='js/bgjs1.js'></script>
    <script  src="js/index.js"></script>
    
     <script  src="js/index1.js"></script>
</body>
</html>
