<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.sewakostum.config.Constants" %>
<%
    String currentPage = request.getServletPath();
    String pageName = "";
    if (currentPage != null) {
        String[] parts = currentPage.split("/");
        if (parts.length > 0) {
            pageName = parts[parts.length - 1].replace(".jsp", "");
            pageName = pageName.substring(0, 1).toUpperCase() + pageName.substring(1);
            if (pageName.isEmpty()) pageName = "Dashboard";
        }
    }
%>
<div class="header">
    <div class="header-left">
        <h3><%= pageName %></h3>
    </div>

    <div class="header-right">
        <div class="user-info">
            <div class="user-avatar">
                <% 
                    String namaUser = (String) session.getAttribute(Constants.SESSION_USER_NAME);
                    if (namaUser != null && !namaUser.isEmpty()) {
                        out.print(namaUser.substring(0, 1).toUpperCase());
                    }
                %>
            </div>
            <div>
                <div class="user-name"><%= session.getAttribute(Constants.SESSION_USER_NAME) %></div>
                <div class="user-role">
                    <% 
                        String level = (String) session.getAttribute(Constants.SESSION_LEVEL);
                        if (level != null) {
                            out.print(level.substring(0, 1).toUpperCase() + level.substring(1));
                        }
                    %>
                </div>
            </div>
        </div>
    </div>
</div>