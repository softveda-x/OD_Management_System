package com.od.servlets;

import com.od.util.DBConnection;
import com.od.util.HashUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String role = req.getParameter("role"); // student or teacher

        if (username == null || password == null || role == null) {
            resp.getWriter().println("Missing fields");
            return;
        }

        String hashed = HashUtil.sha256(password);
        String sql = "SELECT id,name,role FROM users WHERE username=? AND password=? AND role=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, hashed);
            ps.setString(3, role.toUpperCase());
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                HttpSession session = req.getSession(true);
                session.setAttribute("userId", rs.getInt("id"));
                session.setAttribute("userName", rs.getString("name"));
                session.setAttribute("userRole", rs.getString("role"));
                if ("STUDENT".equalsIgnoreCase(rs.getString("role"))) {
                    resp.sendRedirect("student_home.html");
                } else {
                    resp.sendRedirect("teacher_home.html");
                }
            } else {
                resp.sendRedirect("index.jsp?error=1");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("Login error: " + e.getMessage());
        }
    }
}
