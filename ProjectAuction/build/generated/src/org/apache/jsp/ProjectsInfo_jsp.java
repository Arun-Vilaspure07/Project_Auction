package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.ResultSet;
import java.sql.PreparedStatement;
import db.DB;

public final class ProjectsInfo_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html lang=\"en\" >\n");
      out.write("<head>\n");
      out.write("  <meta charset=\"UTF-8\">\n");
      out.write("  <title>Project Allocation And Auction Community System Through Online</title>\n");
      out.write("  <link rel=\"stylesheet\" href=\"css/bg1.css\">\n");
      out.write("  <link rel='stylesheet prefetch' href='css/bg2.css'>\n");
      out.write("      <link rel=\"stylesheet\" href=\"css/style.css\">\n");
      out.write("      <link rel=\"icon\" type=\"image/png\" href=\"images/Icon.ico\"/>\n");
      out.write("      <!--This is Header red color Style only-->\n");
      out.write("      <link href=\"css/header.css\" rel=\"stylesheet\" type=\"text/css\"/>\n");
      out.write("      <link rel=\"stylesheet\" href=\"css/header1.css\">\n");
      out.write("      <!--End Code-->\n");
      out.write("      \n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("     <div id=\"wrapper\">\n");
      out.write("        <div class=\"overlay\"></div>\n");
      out.write("        <!-- Sidebar -->\n");
      out.write("        <nav class=\"navbar navbar-inverse navbar-fixed-top\" id=\"sidebar-wrapper\" role=\"navigation\"  style=\"background: url('images/menu1.jpg')\">\n");
      out.write("            <ul class=\"nav sidebar-nav\">\n");
      out.write("                <li class=\"sidebar-brand\">\n");
      out.write("                    <a href=\"#\">\n");
      out.write("                      Project Allocation And Auction Community System Through Online\n");
      out.write("                    </a>\n");
      out.write("                </li>\n");
      out.write("                <li>\n");
      out.write("                    <a href=\"ManagerHome.jsp\"><i class=\"fa fa-fw fa-home\"></i>Admin Home</a>\n");
      out.write("                </li>\n");
      out.write("                <li>\n");
      out.write("                    <a href=\"AssignProjects.jsp\"><i class=\"fa fa-fw fa-cog\"></i>Project Assignments</a>\n");
      out.write("                </li>\n");
      out.write("                <li>\n");
      out.write("                    <a href=\"ProjectsInfo.jsp\"><i class=\"fa fa-fw fa-cog\"></i>Projects info</a>\n");
      out.write("                </li>\n");
      out.write("                <li>\n");
      out.write("                    <a href=\"Projects_Scope.jsp\"><i class=\"fa fa-fw fa-folder\"></i>Projects Scope</a>\n");
      out.write("                </li>\n");
      out.write("\n");
      out.write("                <li>\n");
      out.write("                    <a href=\"Risk_Assessment.jsp\"><i class=\"fa fa-fw fa-bank\"></i>Risk Assessment</a>\n");
      out.write("                </li>\n");
      out.write("\n");
      out.write("                <li>\n");
      out.write("                    <a href=\"Assign_Bugs.jsp\"><i class=\"fa fa-fw fa-file-o\"></i>Project Feature Preview</a>\n");
      out.write("                </li>\n");
      out.write("                <li>\n");
      out.write("                    <a href=\"Bug_Status.jsp\"><i class=\"fa fa-fw fa-file-o\"></i>Defects Status</a>\n");
      out.write("                </li>\n");
      out.write("                 <li>\n");
      out.write("                    <a href=\"Appraisal.jsp\"><i class=\"fa fa-fw fa-file-o\"></i>Appraisal</a>\n");
      out.write("                </li>\n");
      out.write("                <li>\n");
      out.write("                    <a href=\"Graph.jsp\"><i class=\"fa fa-fw fa-file-o\"></i>Graph</a>\n");
      out.write("                </li>\n");
      out.write("                <li>\n");
      out.write("                    <a href=\"index.jsp\"><i class=\"fa fa-fw fa-file-o\"></i>Logout</a>\n");
      out.write("                </li>\n");
      out.write("            </ul>\n");
      out.write("        </nav>\n");
      out.write("        <!-- /#sidebar-wrapper -->\n");
      out.write("\n");
      out.write("        <!-- Page Content -->\n");
      out.write("        <div id=\"page-content-wrapper\">\n");
      out.write("          <button type=\"button\" class=\"hamburger is-closed animated fadeInLeft\" data-toggle=\"offcanvas\">\n");
      out.write("            <span class=\"hamb-top\"></span>\n");
      out.write("            <span class=\"hamb-middle\"></span>\n");
      out.write("            <span class=\"hamb-bottom\"></span>\n");
      out.write("          </button>\n");
      out.write("            <!--Header Coding -->\n");
      out.write("            <div class=\"container\"> \n");
      out.write("            <header id=\"js-rotate\" class=\"main-header\">\n");
      out.write("                <div class=\"main-header__content\">\n");
      out.write("                    <div class=\"main-header__perspective\">\n");
      out.write("                    <div class=\"main-header__front\">\n");
      out.write("                        <h1 id=\"logo\" style=\"text-transform: capitalize\">Appraiser's View</h1>\n");
      out.write("                    </div>\n");
      out.write("                    <div class=\"main-header__bottom\">\n");
      out.write("                        <nav class=\"main-header__menu\">\n");
      out.write("                            <a href=\"ManagerHome.jsp\">Home</a>\n");
      out.write("                            <a href=\"ProjectsInfo.jsp\" style=\"background: black;border-radius: 6px;\">Project Info</a>\n");
      out.write("                            <a href=\"Projects_Scope.jsp\">Project Scope</a>\n");
      out.write("                            <a href=\"index.jsp\">Logout</a>\n");
      out.write("                        </nav>\n");
      out.write("                    </div>\n");
      out.write("                    </div>\n");
      out.write("                </div>\n");
      out.write("                <button class=\"menu-button\" id=\"js-menu-button\">\n");
      out.write("                    <div class=\"menu-button__hb\" id=\"js-hamburger\"><span></span></div> \n");
      out.write("                </button>\n");
      out.write("            </header>\n");
      out.write("            </div>\n");
      out.write("            <br><br>\n");
      out.write("            <div align=\"justify\" style=\"\n");
      out.write("                width: 1046px;\n");
      out.write("                margin-left: 148px;\n");
      out.write("                font-family: cursive;\n");
      out.write("                font-size: 13px;\n");
      out.write("                color: navy;\n");
      out.write("                background: white;\n");
      out.write("                border-radius: 18px;\n");
      out.write("                padding: 109px;\n");
      out.write("                border-style: groove;\n");
      out.write("            \">\n");
      out.write("                <h1 align=\"center\" style=\"color: navy; text-transform: capitalize;\">Projects</h1>\n");
      out.write("                <hr  style=\"border-bottom: dotted 3px;\">\n");
      out.write("                <form action=\"Projects1.jsp\">\n");
      out.write("                <table align=\"center\" style=\"line-height: 5;font-size: medium;font-family: -webkit-pictograph;\">\n");
      out.write("                    <tr>\n");
      out.write("                        <td>Choose Project&emsp;</td>\n");
      out.write("                        <td>\n");
      out.write("                            <select name=\"type\">\n");
      out.write("                                ");

                                    PreparedStatement query=new DB().Con().prepareStatement("SELECT projects.id, features.pro_id, projects.project_name FROM features INNER JOIN projects ON projects.id=features.pro_id GROUP BY project_name ");
                                    //PreparedStatement query=new DB().Con().prepareStatement("SELECT * from employee");
                                    ResultSet rs=query.executeQuery();
                                    while(rs.next())
                                    {
                                        
      out.write("\n");
      out.write("                                            <option value=\"");
      out.print(rs.getString("id"));
      out.write('"');
      out.write('>');
      out.print(rs.getString("project_name"));
      out.write("</option>\n");
      out.write("                                        ");

                                    }
                                
      out.write("\n");
      out.write("                                \n");
      out.write("                            </select>\n");
      out.write("                        </td>\n");
      out.write("                    </tr>\n");
      out.write("                    <tr><td colspan=\"2\" align=\"center\"><input type=\"submit\" value=\"Check Status\" style=\"\n");
      out.write("                    width: 122px;\n");
      out.write("                    height: 39px;\n");
      out.write("                    border: black;\n");
      out.write("                    border-radius: 7px;\n");
      out.write("                    color: black;\n");
      out.write("                    background: darkkhaki;\n");
      out.write("                    font-weight: bold;\n");
      out.write("                    \"></td></tr>\n");
      out.write("                </table>\n");
      out.write("                </form>\n");
      out.write("            </div>\n");
      out.write("        </div>\n");
      out.write("        <!-- /#page-content-wrapper -->\n");
      out.write("    </div>\n");
      out.write("    <!-- /#wrapper -->\n");
      out.write("  <script src='js/bgjs.js'></script>\n");
      out.write("<script src='js/bgjs1.js'></script>\n");
      out.write("    <script  src=\"js/index.js\"></script>\n");
      out.write("    \n");
      out.write("     <script  src=\"js/index1.js\"></script>\n");
      out.write("</body>\n");
      out.write("</html>\n");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
