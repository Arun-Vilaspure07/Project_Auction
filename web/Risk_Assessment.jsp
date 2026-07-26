<%@page import="java.sql.*"%>
<%@page import="db.DB"%>

<!DOCTYPE html>
<html>
<head>
    <title>Risk Assessment</title>

    <link rel="stylesheet" href="css/bg1.css">
    <link rel="stylesheet" href="css/style.css">

    <style>

        table{
            width:90%;
            margin:auto;
            border-collapse:collapse;
        }

        th{
            background:#2c3e50;
            color:white;
            padding:12px;
        }

        td{
            padding:10px;
            border:1px solid #ddd;
            text-align:center;
        }

        .low{
            color:green;
            font-weight:bold;
        }

        .medium{
            color:orange;
            font-weight:bold;
        }

        .high{
            color:red;
            font-weight:bold;
        }

    </style>

</head>

<body>

<h2 align="center">Project Risk Assessment</h2>

<br>

<table>

<tr>

<th>Project ID</th>

<th>Project Name</th>

<th>Status</th>

<th>Risk</th>

</tr>

<%

Connection con = new DB().Con();

PreparedStatement ps =
con.prepareStatement(

"SELECT p.id,p.project_name,ps.status " +
"FROM projects p " +
"LEFT JOIN pro_status ps ON p.id=ps.pro_id"

);

ResultSet rs=ps.executeQuery();

while(rs.next())
{

String status=rs.getString("status");

String risk="Medium";
String css="medium";

if(status==null)
{
    risk="High";
    css="high";
}
else if(status.equalsIgnoreCase("Completed"))
{
    risk="Low";
    css="low";
}
else if(status.equalsIgnoreCase("In Progress"))
{
    risk="Medium";
    css="medium";
}
else
{
    risk="High";
    css="high";
}

%>

<tr>

<td><%=rs.getInt("id")%></td>

<td><%=rs.getString("project_name")%></td>

<td><%=status==null?"Not Started":status%></td>

<td class="<%=css%>"><%=risk%></td>

</tr>

<%

}

rs.close();
ps.close();
con.close();

%>

</table>

<br><br>

<center>

<a href="ManagerHome.jsp">

<input type="button"
value="Back to Home"
style="padding:10px;width:180px;">

</a>

</center>

</body>

</html>