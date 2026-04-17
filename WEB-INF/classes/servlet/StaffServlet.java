package servlet;

import dao.StaffDAO;
import model.Staff;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

@WebServlet("/staff")
public class StaffServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private StaffDAO staffDAO;
    private final SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");

    @Override
    public void init() {
        staffDAO = new StaffDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        try {
            if (action == null) {
                listStaff(request, response);
            } else {
                switch (action) {
                    case "new":
                        showNewForm(request, response);
                        break;
                    case "edit":
                        showEditForm(request, response);
                        break;
                    case "delete":
                        deleteStaff(request, response);
                        break;
                    case "view":
                        showStaff(request, response);
                        break;
                    default:
                        listStaff(request, response);
                        break;
                }
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        try {
            if (action != null) {
                switch (action) {
                    case "create":
                        createStaff(request, response);
                        break;
                    case "update":
                        updateStaff(request, response);
                        break;
                }
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    private void listStaff(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("staffList", staffDAO.getAllStaff());
        RequestDispatcher dispatcher = request.getRequestDispatcher("/staff/list.jsp");
        dispatcher.forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("today", dateFormat.format(new Date()));
        RequestDispatcher dispatcher = request.getRequestDispatcher("/staff/form.jsp");
        dispatcher.forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Staff staff = staffDAO.getStaffById(id);
        request.setAttribute("staff", staff);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/staff/form.jsp");
        dispatcher.forward(request, response);
    }

    private void showStaff(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Staff staff = staffDAO.getStaffById(id);
        request.setAttribute("staff", staff);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/staff/view.jsp");
        dispatcher.forward(request, response);
    }

    private void createStaff(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, ParseException {
        Staff staff = new Staff();
        populateStaffFromRequest(staff, request);
        
        staffDAO.createStaff(staff);
        response.sendRedirect("staff");
    }

    private void updateStaff(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, ParseException {
        Staff staff = new Staff();
        staff.setId(Integer.parseInt(request.getParameter("id")));
        populateStaffFromRequest(staff, request);
        
        staffDAO.updateStaff(staff);
        response.sendRedirect("staff");
    }

    private void deleteStaff(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        staffDAO.deleteStaff(id);
        response.sendRedirect("staff");
    }

    private void populateStaffFromRequest(Staff staff, HttpServletRequest request) 
            throws ParseException {
        staff.setFirstName(request.getParameter("firstName"));
        staff.setLastName(request.getParameter("lastName"));
        staff.setEmail(request.getParameter("email"));
        staff.setPhone(request.getParameter("phone"));
        staff.setAddress(request.getParameter("address"));
        staff.setPosition(request.getParameter("position"));
        staff.setSalary(Double.parseDouble(request.getParameter("salary")));
        staff.setHireDate(dateFormat.parse(request.getParameter("hireDate")));
        staff.setIsActive(request.getParameter("isActive") != null);
    }
}
