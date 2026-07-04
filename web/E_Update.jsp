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
<%
    String username=(String)session.getAttribute("username");
%>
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
                    <a href="EmployeeHome.jsp"><i class="fa fa-fw fa-home"></i>User Home</a>
                </li>
                <li>
                    <a href="MyProfile.jsp"><i class="fa fa-fw fa-folder"></i>View My Profile</a>
                </li>
                <li>
                    <a href="My_Projects.jsp"><i class="fa fa-fw fa-cog"></i>Search  Projects</a>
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
                        <h1 id="logo" style="text-transform: capitalize"><%=username%> Home Page</h1>
                    </div>
                    <div class="main-header__bottom">
                        <nav class="main-header__menu">
                            <a href="EmployeeHome.jsp">User Home</a>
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
            <div align="justify" style="
                width: 1046px;
                margin-left: 148px;
                font-size: 22px;
                color: navy;
                border-radius: 18px;
                padding: 21px;
                border-style: groove;
            ">
            <!---------------------------------------------------------------------------------------->                
                <%
                    String s_no=request.getParameter("id");
                    Connection con=new DB().Con();
                    PreparedStatement select=con.prepareStatement("select * from features where s_no='"+s_no+"' ");
                    ResultSet ds=select.executeQuery();
                    String pro_id="",at="",fn="",sd="",ed="",cd="",percentage="";
                    while(ds.next())
                    {
                        pro_id=ds.getString("pro_id");
                        at=ds.getString("employee_name");
                        fn=ds.getString("feature_name");
                        sd=ds.getString("start_date");
                        ed=ds.getString("end_date");
                        cd=ds.getString("actual_completion_date");
                        percentage=ds.getString("percentage");
                    }
                    PreparedStatement query=con.prepareStatement("select * from projects where id='"+pro_id+"' ");
                    ResultSet d=query.executeQuery();
                    String name="";
                    if(d.next())
                    {
                        name=d.getString("Complexity");
                    }
                %>
                <form action="E_Update_Action.jsp">
                <table align="center" style="width: 558px;text-align: center;font-size: 15px;line-height: 5;" border="1">
                    <tr>
                        <td>Action To</td>
                        <td><input type="text" value="<%=at%>" readonly></td>
                    </tr>
                    <tr>
                        <td>Assign Date</td>
                        <td><input type="text" value="<%=sd%>" readonly id="sdate"></td>
                    </tr>
                    <tr>
                        <td>End Date</td>
                        <td><input type="text" id="edate" value="<%=ed%>" readonly></td>
                    </tr>
                    <tr>
                        <td>No.of Work Days</td>
                        <td><input type="text" placeholder="Click on Get" readonly id="no"><input type="button" onclick="fun()" value="Get"></td>
                    </tr>
                    <tr>
                        <td>Total Hours a Day</td>
                        <td><input type="text" name="hours" readonly placeholder="Your Total Working Hours" id="hours" onkeyup="fun()"></td>
                    </tr>
                    <tr>
                        <td>Percentage % </td>
                        <td><input type="text" name="percentage" id="per" readonly=""></td>
                    </tr>
                    <tr>
                        <td>Complexity</td>
                        <td><input type="text" value="<%=name%>" name="complexity"  readonly></td>
                    </tr>
                    <tr><td colspan="2" align="center"><input type="submit" value="Update"></td></tr>
                </table>
                    <input type="hidden" name="s_no" value="<%=s_no%>">
                    <input type="hidden" value="<%=cd%>" name="cd"  readonly>
                </form>
                
                
            <script>
            function fun()
            {
                var sdate=document.getElementById("sdate").value;
                var edate=document.getElementById("edate").value;
                
                var startDate = new Date(sdate); //YYYY-MM-DD
                var endDate = new Date(edate); //YYYY-MM-DD
                
                var getDateArray = function(start, end)
                {
                    var arr = new Array();
                    var dt = new Date(start);
                    while (dt <= end) {
                        arr.push(new Date(dt));
                        dt.setDate(dt.getDate() + 1);
                    }
                    return arr;
                };
                //alert('This is is ');
                var dateArr = getDateArray(startDate, endDate);
                document.getElementById("no").value=dateArr.length;
                var user_entry_hours;
                var val='<%=name%>';
                if(val==="Low")
                {
                    user_entry_hours=6;
                }
                else if(val==="Medium")
                {
                    user_entry_hours=7;
                }
                else if(val==="High")
                {
                    user_entry_hours=8;
                }
                document.getElementById("hours").value=user_entry_hours;
                var actual_hour=eval(Number(dateArr.length)*Number(8));//actual hours
                var user_hour=eval(Number(dateArr.length)*Number(user_entry_hours));//user hours
                var percentage=eval((Number(user_hour)/Number(actual_hour))*100);
                document.getElementById("per").value=percentage;
            }
        </script>
                
            </div>
        </div>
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
