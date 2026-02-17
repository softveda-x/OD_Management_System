package com.od.servlets;

import com.od.util.DBConnection;
import com.od.util.HashUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String name = req.getParameter("name");
        String roll = req.getParameter("roll_no");
        String reg = req.getParameter("reg_no");
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if (name == null || roll == null || password == null) {
            resp.getWriter().println("Missing fields");
            return;
        }

        String username = roll.trim(); // we use roll_no as username
        String hashed = HashUtil.sha256(password);

        String sql = "INSERT INTO users (username,password,role,name,roll_no,reg_no,email) VALUES (?,?,?,?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, hashed);
            ps.setString(3, "STUDENT");
            ps.setString(4, name);
            ps.setString(5, roll);
            ps.setString(6, reg);
            ps.setString(7, email);
            ps.executeUpdate();
            resp.sendRedirect("index.jsp?registered=1");
        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("Error registering: " + e.getMessage());
        }
    }
}
