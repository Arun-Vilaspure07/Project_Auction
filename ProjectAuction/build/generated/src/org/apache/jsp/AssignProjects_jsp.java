package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;
import db.DB;

public final class AssignProjects_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("      <!--java compiler-->\n");
      out.write("        <script type=\"text/javascript\" src=\"js/jquery.js\"></script>\n");
      out.write("        <!--<link rel=\"stylesheet\" type=\"text/css\" href=\"css/style3.css\">-->\n");
      out.write("        <script language=\"javascript\" type=\"text/javascript\" src=\"editarea/edit_area_full.js\"></script>\n");
      out.write("        <script language=\"javascript\" type=\"text/javascript\">\n");
      out.write("        editAreaLoader.init({\n");
      out.write("                id : \"editor\",\t\t// textarea id\n");
      out.write("                syntax: \"java\",\t\t// syntax to be uses for highgliting\n");
      out.write("                start_highlight: true,\t\t// to display with highlight mode on start-up\n");
      out.write("                allow_toggle: false,\n");
      out.write("                toolbar: \"search, go_to_line, fullscreen, |, undo, redo, |, select_font, |, syntax_selection, |, change_smooth_selection, highlight, reset_highlight, |, help\",\n");
      out.write("                show_line_colors: true,\n");
      out.write("                syntax_selection_allow: \"css,html,js,sql,java\",\n");
      out.write("                replace_tab_by_spaces: 4,\n");
      out.write("                language: \"zh\",\n");
      out.write("                submit_callback: \"Run()\"\n");
      out.write("        });\n");
      out.write("        </script>\n");
      out.write("<!--end code-->\n");
      out.write("</head>\n");
      out.write("<body onload=\"autofill()\">\n");
      out.write("     <div id=\"wrapper\">\n");
      out.write("        <div class=\"overlay\"></div>\n");
      out.write("        <!-- Sidebar -->\n");
      out.write("        <nav class=\"navbar navbar-inverse navbar-fixed-top\" id=\"sidebar-wrapper\" role=\"navigation\"  style=\"background: url('images/menu1.jpg')\">\n");
      out.write("            <ul class=\"nav sidebar-nav\">\n");
      out.write("                <li class=\"sidebar-brand\">\n");
      out.write("                    <a href=\"#\">\n");
      out.write("                    Project Allocation And Auction Community System Through Online\n");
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
      out.write(" \n");
      out.write("            </div>\n");
      out.write("            <br><br>\n");
      out.write("            <div align=\"justify\" style=\"\n");
      out.write("                width: 1000px;\n");
      out.write("                height: 950px;\n");
      out.write("                margin-left: 120px;\n");
      out.write("                font-family: cursive;\n");
      out.write("                font-size: 13px;\n");
      out.write("                border-radius: 18px;\n");
      out.write("                padding: 25px;\n");
      out.write("                border-style: groove;\n");
      out.write("            \">\n");
      out.write("                ");
      out.write("\n");
      out.write("                <h1 align=\"center\">Required Skills</h1>\n");
      out.write("                <hr  style=\"border-bottom: dotted 3px;\">\n");
      out.write("                <style>\n");
      out.write("                    #des\n");
      out.write("                    {\n");
      out.write("                        font-family: initial;\n");
      out.write("                        width: 210px;\n");
      out.write("                        height: 36px;\n");
      out.write("                        color: brown;\n");
      out.write("                        border-radius: 6px;\n");
      out.write("                        font-weight: bold;\n");
      out.write("                    }\n");
      out.write("                </style>\n");
      out.write("                \n");
      out.write("                <form action=\"Assign.jsp\">\n");
      out.write("                <table align=\"left\" style=\"line-height: 5;font-size: medium;font-family: -webkit-body;\">\n");
      out.write("                    <tr style=\"position:absolute; margin-left:50%; \">\n");
      out.write("                        <td>Project Title:</td>\n");
      out.write("                        <td><input type=\"text\" name=\"ptitle\" required=\"\" id=\"des\"></td>\n");
      out.write("                    </tr>\n");
      out.write("                    \n");
      out.write("                    <tr rowspan=\"2\">\n");
      out.write("                        <td>Project Name</td>\n");
      out.write("                        <td>\n");
      out.write("                            <input type=\"text\" name=\"proname\" class=\"proname\" required=\"\" id=\"des\" readonly=\"\" required>\n");
      out.write("                        </td>\n");
      out.write("                    </tr>\n");
      out.write("                    \n");
      out.write("                    <tr>\n");
      out.write("                        <td>End Date For Bidding</td>\n");
      out.write("                        <td>\n");
      out.write("                            <input type=\"text\" class=\"sdate\" name=\"sdate\" required=\"\" id=\"des\" readonly>\n");
      out.write("                        </td>\n");
      out.write("                    </tr>\n");
      out.write("                    \n");
      out.write("                    <tr>\n");
      out.write("                        <td>End Date for Project</td>\n");
      out.write("                        <td>\n");
      out.write("                            <input type=\"text\" class=\"edate\" name=\"edate\" required=\"\" id=\"des\" readonly>\n");
      out.write("                        </td>\n");
      out.write("                    </tr>\n");
      out.write("                    \n");
      out.write("                    <tr>\n");
      out.write("                        <td>About Your Project Process</td>\n");
      out.write("                        <td>\n");
      out.write("                            <textarea name=\"bug\" id=\"bug\" style=\"font-size: 14px; margin: 0px; height: 189px; width: 213px; color: navy; line-height: 2;\" readonly></textarea>\n");
      out.write("                        </td>\n");
      out.write("                    </tr>\n");
      out.write("                    \n");
      out.write("                    <tr>\n");
      out.write("                        <td>Complexity</td>\n");
      out.write("                        <td>\n");
      out.write("                            <input type=\"text\" name=\"complexity\" class=\"complex\" readonly required=\"\">\n");
      out.write("                        </td>\n");
      out.write("                    </tr>\n");
      out.write("                    \n");
      out.write("                    <tr><td colspan=\"2\" align=\"center\"><input type=\"submit\" value=\"Assign\" style=\"\n");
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
      out.write("    <script src='js/bgjs.js'></script>\n");
      out.write("    <script src='js/bgjs1.js'></script>\n");
      out.write("    <script  src=\"js/index.js\"></script>\n");
      out.write("    <script  src=\"js/index1.js\"></script>\n");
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
