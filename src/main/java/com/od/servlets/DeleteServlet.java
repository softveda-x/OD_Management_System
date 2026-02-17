package com.od.servlets;

import com.od.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/DeleteUserServlet")
public class DeleteServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String userId = req.getParameter("id");

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("DELETE FROM users WHERE id=?")) {

            ps.setInt(1, Integer.parseInt(userId));
            ps.executeUpdate();

            resp.sendRedirect("manage_users.jsp?deleted=1");

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("manage_users.jsp?error=1");
        }
    }
}
