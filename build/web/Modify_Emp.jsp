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
                    <a href="ReviewHome.jsp"><i class="fa fa-fw fa-home"></i>Reviewer Home</a>
                </li>
                <li>
                    <a href="Employee_Details.jsp"><i class="fa fa-fw fa-file-o"></i>View Employee Details</a>
                </li>
                 <li>
                    <a href="Appreq.jsp"><i class="fa fa-fw fa-file-o"></i>View Appraisal Request</a>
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
                        <h1 id="logo" style="text-transform: capitalize">Reviewer's View</h1>
                    </div>
                    <div class="main-header__bottom">
                        <nav class="main-header__menu">
                            <a href="ReviewHome.jsp">Home</a>
                            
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
            <h1 align="center">Employee Detailed View</h1>
            <div style="
                width: 1000px;
                margin-left: 148px;
                font-family: cursive;
                font-size: 13px;
                color: navy;
                background: teal;
                border-radius: 18px;
                border-style: groove;
                ">
                <style>
                  input#des
                  {
                    width: 280px;
                    height: 32px;
                    color: navy;
                    background: bisque;
                    border-radius: 3px;
                    text-align: center;
                  }
                </style>
                <br>
                <%
                    String user_id=request.getParameter("id");
                    PreparedStatement query=new DB().Con().prepareStatement("select * from employee where id='"+user_id+"' ");
                    ResultSet rs=query.executeQuery();
                    int i=0;
                    if(rs.next())
                    {
                        i++;
                        String id=rs.getString("id");
                        String ename=rs.getString("employee_name");
                        String password=rs.getString("password");
                        String mobile=rs.getString("mobile");
                        String dob=rs.getString("dob");
                        String email=rs.getString("email");
                        String gender=rs.getString("gender");
                        String address=rs.getString("address");
                        String designation=rs.getString("designation");
                        %>
                        <form action="Modify_Emp_Action.jsp">
                            <input type="hidden" name="id" value="<%=id%>">
                        <table align="center" style="width: 603px;line-height: 3;font-size: medium;font-family: -webkit-pictograph;text-align: center;font-weight: bold;color: papayawhip;background: black;border-radius: 11px;" border="1">
                        <tr style="font-size: 17px;color: yellow;"><td colspan="2" align="center">Modify Employee All Details</td></tr>
                        <tr>
                            <td>Employee Name</td><td><input type="text" name="name" value="<%=ename%>" id="des"></td>
                        </tr>
                        <tr>
                            <td>Password</td><td><input type="text" name="password" value="<%=password%>" id="des"></td>
                            
                        </tr>
                        <tr>
                            <td>Mobile</td><td><input type="text" name="mobile" value="<%=mobile%>" id="des"></td>
                        </tr>
                        <tr>
                            <td>Date of Birth</td> <td><input type="text" name="dob" value="<%=dob%>" id="des"></td>
                        </tr>
                        <tr>
                            <td>Email</td><td><input type="text" name="email" value="<%=email%>" id="des"></td>
                        </tr>
                        <tr>
                            <td>Gender</td><td><input type="text" name="gender" value="<%=gender%>" id="des"></td>
                        </tr>
                        <tr>
                            <td>Address</td><td><input type="text" name="address" value="<%=address%>" id="des"></td>
                        </tr>
                        <tr>    
                            <td>Designation</td><td><input type="text" name="designation" value="<%=designation%>" id="des"></td>
                        </tr>
                        <tr>    
                            <td colspan="2" align="center"><input type="submit" value="Modify" style="
                    width: 122px;
                    height: 39px;
                    border: black;
                    border-radius: 7px;
                    color: black;
                    background: darkkhaki;
                    font-weight: bold;
                    border-color: greenyellow;
                    "></td>
                        </tr>
                        <%
                    }
                    %>
                </table>
                </form>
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
