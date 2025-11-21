<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reviews</title>
    
    <link rel="stylesheet" href="CSS/bootstrap.min.css">
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f8f9fa;
        }
        .hero-section {
            background: linear-gradient(to right, #6a11cb, #2575fc); 
            color: white;
            text-align: center;
            padding: 70px 0;
            border-radius: 0 0 20px 20px;
        }
        .hero-section h1 {
            font-size: 3rem;
            font-weight: bold;
        }
        .hero-section p {
            font-size: 1.2rem;
        }
        .review-card {
            background-color: #EEFAF8;
            border-radius: 15px;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s, box-shadow 0.3s;
        }
        .review-card:hover {
            transform: scale(1.05);
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.2);
        }
        .review-card img {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            object-fit: cover;
            margin-bottom: 15px;
        }
        .review-card p {
            font-size: 1.1rem;
            font-style: italic;
        }
        .review-card footer {
            font-size: 0.9rem;
            color: #6c757d;
        }
        .reviews-section {
            padding: 50px 0;
        }
        .btn-submit-review {
            background-color: #ffc107;
            color: black;
            font-weight: bold;
            border: none;
            padding: 10px 20px;
            font-size: 1.2rem;
            border-radius: 5px;
            transition: background-color 0.3s ease;
        }
        .btn-submit-review:hover {
            background-color: #e0a800;
            color: white;
        }
        .btn-container {
            text-align: center;
            margin-top: -5px;
            margin-bottom: 30px;
        }
        
    </style>
</head>
<body>

<!-- Hero Section -->
<div class="hero-section">
    <div class="container">
        <h1>What Our Users Say</h1>
        <p>Discover the feedback and experiences shared by our valued clients.</p>
    </div>
</div>

<!-- Reviews Section -->
<div class="container reviews-section">
    <div class="row">
        <!-- Review Card 1 -->
        <div class="col-md-6 mb-4">
            <div class="review-card text-center p-4">
                <img src="images/Elon.jpg" alt="Elon Musk">
                <p>"This event platform achieves 90%+ efficiency in UX - rare for web apps. 
                Navigation is SpaceX-level intuitive. Ticket booking is a single-click process (finally!). 
                The scheduling AI is clearly trained on proper data sets. The UI/UX ratio exceeds industry standards by at least 3x.
                Will recommend to Tesla event teams. 10/10 would disrupt again."</p>
                <footer class="blockquote-footer mt-3">Elon Musk</footer>
            </div>
        </div>
        <!-- Review Card 2 -->
        <div class="col-md-6 mb-4">
            <div class="review-card text-center p-4">
                <img src="images/Malala.jpeg" alt="Malala Yousafzai">
                <p>"This platform empowers users with such clarity and ease-every detail thoughtfully organized, 
                every step of the booking process accessible and smooth. 
                The kindness and efficiency of the team reflect true dedication to service. 
                I would gladly encourage everyone, especially students and activists, to use it for their events."</p>
                <footer class="blockquote-footer mt-3">Malala Yousafzai</footer>
            </div>
        </div>
        <!-- Review Card 3 -->
        <div class="col-md-6 mb-4">
            <div class="review-card text-center p-4">
                <img src="images/Messi.jpeg" alt="Lionel Messi">
                <p>"Managing my bookings has never been easier. Everything worked perfectly without any hassle.
                The seamless experience saved me time, and I will definitely use it again for future events!"</p>
                <footer class="blockquote-footer mt-3">Lionel Messi</footer>
            </div>
        </div>
        <!-- Review Card 4 -->
        <div class="col-md-6 mb-4">
            <div class="review-card text-center p-4">
                <img src="images/swift.jpeg" alt="Taylor Swift">
                <p>"Loved how effortlessly I could explore events and share my thoughts-like writing lyrics in my journal! 
                Seamless, sparkling, and so delightfully easy. A flawless experience, truly. 13/10!"</p>
                <footer class="blockquote-footer mt-3">Taylor Swift</footer>
            </div>
        </div>
        <!-- Review Card 5 -->
        <div class="col-md-6 mb-4">
            <div class="review-card text-center p-4">
                <img src="images/emma.jpeg" alt="Emma Watson">
                <p>"The reminders and updates were incredibly useful-like having a personal assistant keeping everything on track. 
                It simplified my planning beautifully, saving both time and stress. Such a thoughtful, well-designed system!"</p>
                <footer class="blockquote-footer mt-3">Emma Watson</footer>
            </div>
        </div>
        <!-- Review Card 6 -->
        <div class="col-md-6 mb-4">
            <div class="review-card text-center p-4">
                <img src="images/kumar.jpeg" alt="Kumar Sangakkara">
                <p>"This is a truly outstanding event platform - intuitive to use yet brilliantly efficient. 
                The meticulous attention to detail sets it apart.
                 As a professional, I particularly appreciate such well-executed systems"</p>
                <footer class="blockquote-footer mt-3">Kumar Sangakkara</footer>
            </div>
        </div>      
    </div>
</div>

<!-- Change the review button link -->
<div class="btn-container">
    <a href="load-events" class="btn btn-submit-review">Submit a Review</a>
</div>

<!-- Link Bootstrap JS -->
<script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>
