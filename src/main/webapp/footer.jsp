<%@ page contentType="text/html;charset=UTF-8" %>


<!-- External CSS -->
<style>
    /* Footer Styling */
    .footer {
        background: linear-gradient(135deg, #1a1a2e, #16213e);
        color: #ffffff;
        padding: 50px 0;
        font-family: 'Poppins', sans-serif;
    }
    .footer h5 {
        font-size: 20px;
        font-weight: bold;
        margin-bottom: 20px;
        position: relative;
    }
    .footer h5::after {
        content: "";
        display: block;
        width: 50px;
        height: 3px;
    
        margin-top: 5px;
    }
    .footer p, .footer a {
        font-size: 16px;
        color: #d1d1d1;
    }
    .footer a:hover {
        color: #ffcc00;
        text-decoration: none;
    }
    .footer-links ul {
        list-style: none;
        padding: 0;
    }
    .footer-links ul li {
        padding: 5px 0;
    }
    .footer-links ul li a {
        text-decoration: none;
        transition: all 0.3s ease;
    }
    .footer-social .social-icons {
        margin-top: 10px;
    }
    .footer-social .social-icon {
        display: inline-block;
        width: 40px;
        height: 40px;
        line-height: 40px;
        text-align: center;
        border-radius: 50%;
        background: #ffcc00;
        color: #16213e;
        font-size: 20px;
        margin-right: 10px;
        transition: all 0.3s ease;
    }
    .footer-social .social-icon:hover {
        background: #ffffff;
        color: #ffcc00;
        transform: scale(1.1);
    }
    hr {
        background-color: #fff;
        height: 2px;
        border: none;
        margin-top: 30px;
    }
</style>

<!-- FontAwesome Icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<!-- Footer Section -->
<footer class="footer">
    <div class="container">
        <div class="row">
            <!-- About School -->
            <div class="col-lg-4 col-md-6 footer-about">
                <h5>About Jaffna School</h5>
                <p>Providing high-quality education for over 50 years with a commitment to excellence.</p>
                <p><i class="fas fa-map-marker-alt"></i> Jaffna, Sri Lanka</p>
                <p><i class="fas fa-envelope"></i> info@jaffnaschool.lk</p>
                <p><i class="fas fa-phone"></i> +94 77 123 4567</p>
            </div>

            <!-- Quick Links -->
            <div class="col-lg-2 col-md-6 footer-links">
                <h5>Quick Links</h5>
                <ul>
                    <li><a href="index.jsp">Home</a></li>
                    <li><a href="about.jsp">About Us</a></li>
                    <li><a href="courses.jsp">Courses</a></li>
                    <li><a href="contact.jsp">Contact</a></li>
                </ul>
            </div>

            <!-- Useful Links -->
            <div class="col-lg-2 col-md-6 footer-links">
                <h5>Resources</h5>
                <ul>
                    <li><a href="#">Library</a></li>
                    <li><a href="#">E-Learning</a></li>
                    <li><a href="#">Student Portal</a></li>
                    <li><a href="#">Faculty</a></li>
                </ul>
            </div>

            <!-- Social Media -->
            <div class="col-lg-4 col-md-6 footer-social">
                <h5>Follow Us</h5>
                <div class="social-icons">
                    <a href="https://facebook.com" class="social-icon"><i class="fab fa-facebook-f"></i></a>
                    <a href="https://twitter.com" class="social-icon"><i class="fab fa-twitter"></i></a>
                    <a href="https://instagram.com" class="social-icon"><i class="fab fa-instagram"></i></a>
                    <a href="https://linkedin.com" class="social-icon"><i class="fab fa-linkedin-in"></i></a>
                </div>
            </div>
        </div>

        <hr>

        <!-- Copyright & Developed By -->
        <div class="row">
            <div class="col text-center">
                <p>&copy; 2025 Jaffna School. All Rights Reserved.</p>
                <p>Designed & Developed by <a href="#">404 Squad</a></p>
            </div>
        </div>
    </div>
</footer>
