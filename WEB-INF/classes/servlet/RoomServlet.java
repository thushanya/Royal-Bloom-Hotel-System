package servlet;

import dao.RoomDAO;
import model.Room;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.util.Arrays;
import java.util.List;

@WebServlet("/rooms")
public class RoomServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private RoomDAO roomDAO;
    private static final List<String> ROOM_TYPES = Arrays.asList(
        "Single", "Double", "Deluxe", "Suite", "Executive Suite", "Presidential Suite"
    );
    private static final List<String> ROOM_STATUSES = Arrays.asList(
        "Available", "Occupied", "Reserved", "Maintenance", "Out of Service"
    );
    private static final List<String> ROOM_AMENITIES = Arrays.asList(
        "WiFi", "TV", "Air Conditioning", "Mini Bar", "Safe", "Hair Dryer", 
        "Room Service", "Balcony", "Ocean View", "City View"
    );

    @Override
    public void init() {
        roomDAO = new RoomDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        try {
            if (action == null) {
                listRooms(request, response);
            } else {
                switch (action) {
                    case "new":
                        showNewForm(request, response);
                        break;
                    case "edit":
                        showEditForm(request, response);
                        break;
                    case "delete":
                        deleteRoom(request, response);
                        break;
                    case "view":
                        showRoom(request, response);
                        break;
                    case "available":
                        showAvailableRooms(request, response);
                        break;
                    default:
                        listRooms(request, response);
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
                        createRoom(request, response);
                        break;
                    case "update":
                        updateRoom(request, response);
                        break;
                }
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    private void listRooms(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Room> rooms = roomDAO.getAllRooms();
        request.setAttribute("rooms", rooms);
        request.setAttribute("statuses", ROOM_STATUSES);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/room/list.jsp");
        dispatcher.forward(request, response);
    }

    private void showAvailableRooms(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Room> availableRooms = roomDAO.getRoomsByStatus("Available");
        request.setAttribute("rooms", availableRooms);
        request.setAttribute("showAvailableOnly", true);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/room/list.jsp");
        dispatcher.forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        setCommonAttributes(request);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/room/form.jsp");
        dispatcher.forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Room room = roomDAO.getRoomById(id);
        request.setAttribute("room", room);
        setCommonAttributes(request);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/room/form.jsp");
        dispatcher.forward(request, response);
    }

    private void showRoom(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Room room = roomDAO.getRoomById(id);
        request.setAttribute("room", room);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/room/view.jsp");
        dispatcher.forward(request, response);
    }

    private void createRoom(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        Room room = extractRoomFromRequest(request);
        roomDAO.createRoom(room);
        response.sendRedirect("rooms");
    }

    private void updateRoom(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        Room room = extractRoomFromRequest(request);
        room.setId(Integer.parseInt(request.getParameter("id")));
        roomDAO.updateRoom(room);
        response.sendRedirect("rooms");
    }

    private void deleteRoom(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        roomDAO.deleteRoom(id);
        response.sendRedirect("rooms");
    }

    private Room extractRoomFromRequest(HttpServletRequest request) {
        Room room = new Room();
        room.setRoomNumber(request.getParameter("roomNumber"));
        room.setRoomType(request.getParameter("roomType"));
        room.setPricePerNight(Double.parseDouble(request.getParameter("pricePerNight")));
        room.setMaxOccupancy(Integer.parseInt(request.getParameter("maxOccupancy")));
        room.setDescription(request.getParameter("description"));
        room.setStatus(request.getParameter("status"));
        
        // Handle amenities (comma-separated values)
        String[] amenities = request.getParameterValues("amenities");
        if (amenities != null && amenities.length > 0) {
            room.setAmenities(String.join(", ", amenities));
        } else {
            room.setAmenities("");
        }
        
        room.setFloorNumber(Integer.parseInt(request.getParameter("floorNumber")));
        return room;
    }

    private void setCommonAttributes(HttpServletRequest request) {
        request.setAttribute("roomTypes", ROOM_TYPES);
        request.setAttribute("statuses", ROOM_STATUSES);
        request.setAttribute("amenitiesList", ROOM_AMENITIES);
        
        // Create floor numbers (1-20 for example)
        int[] floors = new int[20];
        for (int i = 0; i < 20; i++) {
            floors[i] = i + 1;
        }
        request.setAttribute("floors", floors);
    }
}
