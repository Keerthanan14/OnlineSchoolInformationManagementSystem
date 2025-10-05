<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="navbar.jsp" />

<!DOCTYPE html>
<html>
<head>
    <title>Contact Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        :root {
            --primary-color: #2563eb;
            --hover-color: #1d4ed8;
            --success-color: #16a34a;
            --error-color: #dc2626;
        }

        .contact-section {
            margin-top: 100px;
            padding: 60px 0;
            background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
            min-height: 100vh;
        }

        .contact-card {
            box-shadow: 0 12px 24px rgba(0,0,0,0.1);
            border-radius: 20px;
            border: none;
            overflow: hidden;
            transition: transform 0.3s ease;
        }

        .contact-card:hover {
            transform: translateY(-5px);
        }

        .contact-image {
            background: linear-gradient(rgba(37, 99, 235, 0.9), rgba(37, 99, 235, 0.9)), 
                        url('https://images.unsplash.com/photo-1587560699334-bea93391dcef?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80');
            background-size: cover;
            background-position: center;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem;
        }

        .contact-info {
            color: white;
            text-align: center;
        }

        .info-item {
            margin: 1.5rem 0;
        }

        .info-item i {
            font-size: 1.5rem;
            margin-bottom: 0.5rem;
        }

        .form-header {
            text-align: center;
            margin-bottom: 2.5rem;
        }

        .form-header i {
            font-size: 2.5rem;
            color: var(--primary-color);
            background: #e0f2fe;
            padding: 1rem;
            border-radius: 50%;
            margin-bottom: 1rem;
        }

        .floating-label {
            position: relative;
            margin-bottom: 1.5rem;
        }

        .floating-label textarea {
            height: 150px;
            padding: 1rem;
            border: 2px solid #cbd5e1;
            border-radius: 10px;
            resize: none;
            transition: all 0.3s ease;
        }

        .floating-label textarea:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.2);
        }

        .char-counter {
            position: absolute;
            right: 10px;
            bottom: 10px;
            font-size: 0.875rem;
            color: #64748b;
        }

        .submit-btn {
            background: var(--primary-color);
            color: white;
            padding: 0.75rem 1.5rem;
            border-radius: 8px;
            font-weight: 600;
            transition: all 0.3s ease;
            width: 100%;
            border: none;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        .submit-btn:hover {
            background: var(--hover-color);
            transform: translateY(-2px);
        }

        .alert-custom {
            position: fixed;
            top: 100px;
            right: 20px;
            z-index: 1000;
            min-width: 300px;
            display: flex;
            align-items: center;
            gap: 1rem;
            border-radius: 10px;
            opacity: 0;
            transform: translateX(100%);
            animation: slideIn 0.3s ease forwards;
        }

        @keyframes slideIn {
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        @media (max-width: 768px) {
            .contact-image {
                min-height: 250px;
                border-radius: 20px 20px 0 0;
            }
        }
    </style>
</head>
<body>

<section class="contact-section">
    <!-- Animated Alerts -->
    <c:if test="${not empty success}">
        <div class="alert alert-success alert-custom" role="alert">
            <i class="bi bi-check-circle-fill"></i>
            <div>${success}</div>
        </div>
    </c:if>
    
    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-custom" role="alert">
            <i class="bi bi-x-circle-fill"></i>
            <div>${error}</div>
        </div>
    </c:if>

    <div class="container">
        <div class="contact-card">
            <div class="row g-0">
                <div class="col-md-5">
                    <div class="contact-image h-100">
                        <div class="contact-info">
                            <h3 class="mb-4">Get in Touch</h3>
                            <div class="info-item">
                                <i class="bi bi-geo-alt"></i>
                                <p>Jaffna Central School<br>123 College Road, Jaffna</p>
                            </div>
                            <div class="info-item">
                                <i class="bi bi-telephone"></i>
                                <p>+94 21 222 0000<br>Mon-Fri, 8AM - 4PM</p>
                            </div>
                            <div class="info-item">
                                <i class="bi bi-envelope"></i>
                                <p>contact@jaffnaschool.lk<br>admin@jaffnaschool.lk</p>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-7">
                    <div class="card-body p-5">
                        <div class="form-header">
                            <i class="bi bi-chat-dots"></i>
                            <h2 class="card-title mb-2">Contact Administrator</h2>
                            <p class="text-muted">We'll respond within 24 working hours</p>
                        </div>

                        <form action="contact" method="post" id="contactForm">
                        
                    	<div class="mb-4">
                            <label for="name" class="form-label"><i class="fas fa-user icon-box"></i>Your Name</label>
                            <input type="text" class="form-control" id="name" name="name" placeholder="Enter your name" required>
                        </div>

                        <div class="mb-4">
                            <label for="email" class="form-label"><i class="fas fa-envelope icon-box"></i>Your Email</label>
                            <input type="email" class="form-control" id="email" name="email" placeholder="Enter your email" required>
                        </div>
                            
                            <div class="floating-label">
                                <textarea 
                                    class="form-control" 
                                    id="message" 
                                    name="message"
                                    placeholder=" "
                                    maxlength="500"
                                ></textarea>
                                <label for="message" class="form-label">Your Message</label>
                                <div class="char-counter"><span id="charCount">0</span>/500</div>
                            </div>

                            <button type="submit" class="submit-btn">
                                Send Message
                                <i class="bi bi-send"></i>
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Footer -->
<jsp:include page="footer.jsp" />

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Character counter
    const textarea = document.getElementById('message');
    const charCount = document.getElementById('charCount');
    
    textarea.addEventListener('input', () => {
        charCount.textContent = textarea.value.length;
    });

    // Auto-hide alerts
    document.querySelectorAll('.alert-custom').forEach(alert => {
        setTimeout(() => {
            alert.style.transition = 'all 0.3s ease';
            alert.style.opacity = 0;
            setTimeout(() => alert.remove(), 300);
        }, 5000);
    });

    // Floating label functionality
    textarea.addEventListener('focus', () => {
        textarea.previousElementSibling.style.transform = 'translateY(-150%) scale(0.8)';
    });

    textarea.addEventListener('blur', () => {
        if (!textarea.value) {
            textarea.previousElementSibling.style.transform = '';
        }
    });

    // Initialize floating label if content exists
    if (textarea.value) {
        textarea.previousElementSibling.style.transform = 'translateY(-150%) scale(0.8)';
    }
</script>
</body>
</html>