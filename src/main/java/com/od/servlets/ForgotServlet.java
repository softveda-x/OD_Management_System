package com.od.servlets;

import com.od.util.DBConnection;
import com.od.util.HashUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/ForgotServlet")
public class ForgotServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String newpass = req.getParameter("newpass");
        if (username == null || newpass == null) {
            resp.getWriter().println("Missing fields");
            return;
        }
        String hashed = HashUtil.sha256(newpass);
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("UPDATE users SET password=? WHERE username=?")) {
            ps.setString(1, hashed);
            ps.setString(2, username);
            int updated = ps.executeUpdate();
            if (updated > 0) resp.sendRedirect("index.jsp?reset=1");
            else resp.getWriter().println("User not found");
        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("Error: " + e.getMessage());
        }
    }
}
