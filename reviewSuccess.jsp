<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Review Submitted</title>
    <link rel="stylesheet" href="CSS/bootstrap.min.css">
    <style>
        .success-container {
            max-width: 600px;
            margin: 50px auto;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
            background: white;
        }
        .text-center img {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            object-fit: cover;
            margin-bottom: 15px;
        }
        .success-header {
            color: #6a11cb;
            text-align: center;
            margin-bottom: 30px;
        }
        .review-details {
            margin: 25px 0;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 10px;
        }
        .btn-group {
            margin-top: 30px;
            display: flex;
            gap: 15px;
            justify-content: center;
        }
    </style>
</head>
<body>
    <%-- Error Messages --%>
	<% if(request.getParameter("error") != null) { %>
    	<div class="alert alert-danger text-center mb-4">
        <%
        	String error = request.getParameter("error");
        	if ("delete_failed".equals(error)) {
            	out.print("Failed to delete review. Please try again.");
        	} else if ("invalid_id".equals(error)) {
            	out.print("Invalid review selection!");
       		} else {
            	out.print("An error occurred during deletion.");
        }%>
   		 </div>
	<% } %>
	<%-- Success Message --%>
    <% if(request.getParameter("update") != null) { %>
        <div class="alert alert-success text-center mb-4">
            ✔️ Review updated successfully!
        </div>
    <% } %>
	
    <div class="container">
        <div class="success-container">
            <div class="text-center">
                <img src="images/correct.png" class="rounded" alt="Success Icon">
            </div>
            <h2 class="success-header">
                <% if(request.getParameter("update") == null) { %>
                    Review Submitted Successfully
                <% } else { %>
                    Review Updated Successfully
                <% } %>
            </h2>
            
            <div class="review-details">
                <div class="mb-3">
                    <strong>Name:</strong> ${review.name}
                </div>
                <div class="mb-3">
                    <strong>Location:</strong> ${review.location}
                </div>
                <div class="mb-3">
    			<strong>Event:</strong> 
    				<% if(request.getAttribute("event") != null) { %>
        				${event.title}
    				<% } else { %>
        				Event not found
    				<% } %>
				</div>
                <div class="mb-3">
                    <strong>Review:</strong><br>${review.description}
                </div>
            </div>

            <div class="btn-group">
            	<a href="edit-review?id=${review.rid}" class="btn btn-primary">
    				Update Review
				</a>
            	
				<a href="DeleteReviewServlet?id=${review.rid}" class="btn btn-danger" 
   						onclick="return confirm('Are you sure you want to delete this review?')">
    				Delete Review
				</a>
                
            </div>
        </div>
    </div>
</body>
</html>