package com.creche.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.time.LocalDateTime;

@WebFilter("/*")
public class JournalFiltre implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        if (request instanceof HttpServletRequest req) {
            System.out.println("[JournalFiltre] " + LocalDateTime.now()
                    + " | " + req.getMethod() + " " + req.getRequestURI());
        }
        chain.doFilter(request, response);
    }
}
