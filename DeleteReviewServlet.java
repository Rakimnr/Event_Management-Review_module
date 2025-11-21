package servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import services.reviewService;

@WebServlet("/DeleteReviewServlet")
public class DeleteReviewServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            int rid = Integer.parseInt(request.getParameter("id"));
            
            boolean success = new reviewService().deleteReview(rid);
            
            if(success) {
                response.sendRedirect("review.jsp?message=deleted");
            } else {
                response.sendRedirect("reviewSuccess.jsp?error=delete_failed");
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect("reviewSuccess.jsp?error=invalid_id");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("reviewSuccess.jsp?error=server_error");
        }
    }
}