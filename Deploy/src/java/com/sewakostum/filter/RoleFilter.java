package com.sewakostum.filter;

import com.sewakostum.config.Constants;
import java.io.IOException;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebFilter(filterName = "RoleFilter", 
          urlPatterns = {"/user.jsp", "/UserServlet", "/kostum.jsp", "/KostumServlet", 
                        "/penyewa.jsp", "/PenyewaServlet", "/transaksi.jsp", "/TransaksiServlet",
                        "/pengembalian.jsp", "/PengembalianServlet"})
public class RoleFilter implements Filter {
    
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Initialization code if needed
    }
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);
        
        if (session == null) {
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/index.jsp");
            return;
        }
        
        String userLevel = (String) session.getAttribute(Constants.SESSION_LEVEL);
        String requestURI = httpRequest.getRequestURI();
        
        // Check if user is owner (no access to management pages)
        if (Constants.LEVEL_OWNER.equals(userLevel)) {
            if (requestURI.contains("user.jsp") || requestURI.contains("UserServlet") ||
                requestURI.contains("kostum.jsp") || requestURI.contains("KostumServlet") ||
                requestURI.contains("penyewa.jsp") || requestURI.contains("PenyewaServlet") ||
                requestURI.contains("transaksi.jsp") || requestURI.contains("TransaksiServlet") ||
                requestURI.contains("pengembalian.jsp") || requestURI.contains("PengembalianServlet")) {
                
                httpResponse.sendRedirect(httpRequest.getContextPath() + "/dashboard.jsp");
                return;
            }
        }
        
        // Check if user is not admin trying to access user management
        if (!Constants.LEVEL_ADMIN.equals(userLevel)) {
            if (requestURI.contains("user.jsp") || requestURI.contains("UserServlet")) {
                httpResponse.sendRedirect(httpRequest.getContextPath() + "/dashboard.jsp");
                return;
            }
        }
        
        chain.doFilter(request, response);
    }
    
    @Override
    public void destroy() {
        // Cleanup code if needed
    }
}