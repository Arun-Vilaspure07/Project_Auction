/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package enroll;
import db.DB;
import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import mail.mail;
/**
 *
 * @author David-Pc
 */
public class Register extends HttpServlet 
{
    
 
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException 
    {
        HttpSession session=request.getSession();
        PrintWriter out=response.getWriter();
        String username=request.getParameter("username");
        String password=request.getParameter("password"); 
        String mobile=request.getParameter("mobile");
        String email=request.getParameter("email");
        String dob=request.getParameter("dob");
        String address=request.getParameter("address");
        String gender=request.getParameter("gender");
        String qual=request.getParameter("Qualification");
        try 
        {
            DB ss=new DB();
            Connection con=ss.Con();
            PreparedStatement q1=con.prepareStatement("select * from employee where employee_name='"+username+"' ");
            ResultSet rs=q1.executeQuery();
            if(rs.next())
            {
                out.println("<script type=\"text/javascript\">"); 			
                out.println("alert(\"Sorry User Name Already Exist\")");
                out.println("</script>");
                RequestDispatcher rd=request.getRequestDispatcher("Register.jsp");   
                rd.include(request, response);
            }
            else
            {
                PreparedStatement query=con.prepareStatement("insert into employee(employee_name,password,mobile,dob,email,gender,address,designation)values('"+username+"','"+password+"','"+mobile+"','"+dob+"','"+email+"','"+gender+"','"+address+"','"+qual+"')");
                int i=query.executeUpdate();
                if(i==1)
                {
                    
                    mail m=new mail(); 
                    String subject="Confirmation Mail";
                    String message="Your account have been added successfull..  ";
                   // String[] em=email;
                    m.sendFromGMail("otpmessenger", "qawsedrftg",email, subject,message);
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert(\"Enrolled Successfully\")");
                    out.println("</script>");
                    RequestDispatcher rd=request.getRequestDispatcher("Employee.jsp");
                    rd.include(request, response);
                }
                else
                {
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert(\"Sorry Please Try Again\")");
                    out.println("</script>");
                    RequestDispatcher rd=request.getRequestDispatcher("Register.jsp");
                    rd.include(request, response);
                }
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
