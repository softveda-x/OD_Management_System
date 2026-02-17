package com.od.servlets;

import com.od.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/StudentEntriesServlet")
public class StudentEntriesServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect("index.jsp");
            return;
        }
        Object role = session.getAttribute("userRole");
        if (role == null || !"STUDENT".equals(role.toString())) {
            resp.sendRedirect("index.jsp");
            return;
        }
        int studentId = (int) session.getAttribute("userId");

        String sql = "SELECT id,name,roll_no,reg_no,od_date,od_time,reason,permitted,created_at FROM od_entries WHERE student_id=? ORDER BY created_at DESC";
        List<Map<String,Object>> list = new ArrayList<>();
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, studentId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String,Object> row = new HashMap<>();
                    row.put("id", rs.getInt("id"));
                    row.put("name", rs.getString("name"));
                    row.put("roll_no", rs.getString("roll_no"));
                    row.put("reg_no", rs.getString("reg_no"));
                    row.put("od_date", rs.getDate("od_date"));
                    row.put("od_time", rs.getString("od_time"));
                    row.put("reason", rs.getString("reason"));
                    row.put("permitted", rs.getString("permitted"));
                    row.put("created_at", rs.getTimestamp("created_at"));
                    list.add(row);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("fetchError", e.getMessage());
        }

        req.setAttribute("entries", list);
        req.getRequestDispatcher("student_entries.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doGet(req, resp);
    }
}
