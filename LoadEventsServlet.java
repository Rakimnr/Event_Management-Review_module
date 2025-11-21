package servlet;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import model.Event;
import services.eventService;

@WebServlet("/load-events")
public class LoadEventsServlet extends HttpServlet {
 
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            List<Event> events = new eventService().getAllEvents();
            request.setAttribute("eventsList", events);
            request.getRequestDispatcher("reviewform.jsp").forward(request, response);
            
        } catch (Exception e) {
            response.sendRedirect("error.jsp");
        }
    }
}
