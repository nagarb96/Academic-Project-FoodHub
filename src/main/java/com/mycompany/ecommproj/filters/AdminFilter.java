package com.mycompany.ecommproj.filters;

import com.mycompany.ecommproj.model.User;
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

/** Only the admin account may open these pages and actions. */
@WebFilter(urlPatterns = {
    "/AddCategory.jsp", "/AddCategoryToDB", "/AddProduct.jsp", "/AddProductToDB",
    "/EditCategory.jsp", "/EditCategoryToDB", "/EditProduct.jsp", "/EditProductToDB",
    "/EditUser.jsp", "/EditUserToDB", "/ViewCategories.jsp", "/Viewproduct.jsp",
    "/viewuser.jsp", "/Cart.jsp", "/DeleteCategoryFromDB", "/DeleteProductFromDB",
    "/DeleteUserFromDB", "/InvertActive"
})
public class AdminFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        User user = (User) ((HttpServletRequest) request).getSession().getAttribute("currUser");
        if (user == null || !"ROLE_ADMIN".equals(user.getRole())) {
            ((HttpServletResponse) response).sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
    }
}
