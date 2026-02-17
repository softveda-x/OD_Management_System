package com.od.servlets;

import com.od.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/TeacherSearchServlet")
public class TeacherSearchServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || !"TEACHER".equals(session.getAttribute("userRole"))) {
            resp.sendRedirect("index.jsp");
            return;
        }
        String q = req.getParameter("q");
        if (q == null) q = "";
        String sql = "SELECT id,name,roll_no,reg_no,od_date,od_time,reason,permitted,created_at FROM od_entries WHERE name LIKE ? OR roll_no LIKE ? ORDER BY created_at DESC";
        List<Map<String,Object>> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            String like = "%" + q + "%";
            ps.setString(1, like);
            ps.setString(2, like);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String,Object> m = new HashMap<>();
                m.put("id", rs.getInt("id"));
                m.put("name", rs.getString("name"));
                m.put("roll_no", rs.getString("roll_no"));
                m.put("reg_no", rs.getString("reg_no"));
                m.put("od_date", rs.getDate("od_date"));
                m.put("od_time", rs.getString("od_time"));
                m.put("reason", rs.getString("reason"));
                m.put("permitted", rs.getString("permitted"));
                m.put("created_at", rs.getTimestamp("created_at"));
                list.add(m);
            }
            req.setAttribute("entries", list);
            req.getRequestDispatcher("teacher_view.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("Search error");
        }
    }
}
