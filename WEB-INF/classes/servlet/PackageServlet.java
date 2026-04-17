package servlet;

import dao.PackageDAO;
import model.Package;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/packages")
public class PackageServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private PackageDAO packageDAO;

    @Override
    public void init() {
        packageDAO = new PackageDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        try {
            if (action == null) {
                listPackages(request, response);
            } else {
                switch (action) {
                    case "new":
                        showNewForm(request, response);
                        break;
                    case "edit":
                        showEditForm(request, response);
                        break;
                    case "delete":
                        deletePackage(request, response);
                        break;
                    case "view":
                        showPackage(request, response);
                        break;
                    default:
                        listPackages(request, response);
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
                        createPackage(request, response);
                        break;
                    case "update":
                        updatePackage(request, response);
                        break;
                }
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    private void listPackages(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("packages", packageDAO.getAllPackages());
        RequestDispatcher dispatcher = request.getRequestDispatcher("/package/list.jsp");
        dispatcher.forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("/package/form.jsp");
        dispatcher.forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Package pkg = packageDAO.getPackageById(id);
        request.setAttribute("pkg", pkg);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/package/form.jsp");
        dispatcher.forward(request, response);
    }

    private void showPackage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Package pkg = packageDAO.getPackageById(id);
        request.setAttribute("pkg", pkg);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/package/view.jsp");
        dispatcher.forward(request, response);
    }

    private void createPackage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Package pkg = new Package();
        pkg.setName(request.getParameter("name"));
        pkg.setDescription(request.getParameter("description"));
        pkg.setPrice(Double.parseDouble(request.getParameter("price")));
        pkg.setDuration(Integer.parseInt(request.getParameter("duration")));
        pkg.setIsActive(request.getParameter("isActive") != null);

        packageDAO.createPackage(pkg);
        response.sendRedirect("packages");
    }

    private void updatePackage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Package pkg = new Package();
        pkg.setId(Integer.parseInt(request.getParameter("id")));
        pkg.setName(request.getParameter("name"));
        pkg.setDescription(request.getParameter("description"));
        pkg.setPrice(Double.parseDouble(request.getParameter("price")));
        pkg.setDuration(Integer.parseInt(request.getParameter("duration")));
        pkg.setIsActive(request.getParameter("isActive") != null);

        packageDAO.updatePackage(pkg);
        response.sendRedirect("packages");
    }

    private void deletePackage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        packageDAO.deletePackage(id);
        response.sendRedirect("packages");
    }
}
