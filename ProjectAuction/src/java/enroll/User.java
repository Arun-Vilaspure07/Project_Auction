/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package enroll;

import db.DB;
import java.io.*;
import java.sql.*;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.*;
import javax.servlet.http.*;

public class User extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException 
    {
        PrintWriter out=response.getWriter();
        HttpSession session=request.getSession();
        String username=request.getParameter("username");
        String password=request.getParameter("password"); 
        try 
        {
            DB ss=new DB();
            Connection con=ss.Con();
            PreparedStatement query=con.prepareStatement("select * from employee where employee_name='"+username+"' and password='"+password+"' ");
            ResultSet rs=query.executeQuery();
            if(rs.next())
            {
                String des=rs.getString("designation");
                String ename=rs.getString("employee_name");
                String email=rs.getString("email");
                session.setAttribute("des",des);
                session.setAttribute("ename",username);
                session.setAttribute("email",email);
                System.out.println("designation.."+des+" "+ename+" "+email);
                out.println("<script type=\"text/javascript\">"); 			
                out.println("alert(\"Welcome "+username+"\")");
                out.println("</script>");
                System.out.println("username" +username);
                RequestDispatcher rd=request.getRequestDispatcher("EmployeeHome.jsp");   
                rd.include(request, response);
            }
            else
            {
                out.println("<script type=\"text/javascript\">"); 			
                out.println("alert(\"Sorry please try again\")");
                out.println("</script>");
                RequestDispatcher rd=request.getRequestDispatcher("Employee.jsp");   
                rd.include(request, response);
            }
        }
        catch (SQLException e) 
        { 
            System.out.println(e);
        }
    }
    
// <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
