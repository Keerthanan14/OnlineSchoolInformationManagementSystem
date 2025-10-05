<%@ page contentType="text/html;charset=UTF-8" %>
<jsp:include page="navbar.jsp" />

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us | Jaffna School</title>
    
    <!-- Bootstrap Latest Version -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Font Awesome Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        body {
            background-color: #f8f9fa;
        }

        /* Hero Section */
        .hero-section {
            background: url('https://source.unsplash.com/1600x900/?school,classroom,education') no-repeat center center/cover;
            height: 400px;
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: white;
        }

        .hero-section::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.6);
        }

        .hero-content {
            position: relative;
            z-index: 1;
        }

        .hero-content h1 {
            font-size: 2.5rem;
            font-weight: bold;
        }

        /* Content Margin */
        .content {
            margin-top: 100px;
        }

        /* Section Titles */
        .section-title {
            text-align: center;
            font-size: 2rem;
            font-weight: bold;
            margin-bottom: 20px;
            color: #333;
        }

        /* Cards */
        .info-card {
            transition: transform 0.3s ease-in-out, box-shadow 0.3s ease-in-out;
        }

        .info-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
        }

        /* Footer */
        .footer {
            background: #343a40;
            color: white;
            padding: 20px 0;
            text-align: center;
        }

        .footer a {
            color: #f8d210;
            text-decoration: none;
        }

        .footer a:hover {
            color: #ffba08;
        }
    </style>
</head>
<body>

<!-- Hero Section -->
<div class="hero-section">
    <div class="hero-content">
        <h1>Welcome to Jaffna School</h1>
        <p class="lead">A place of excellence in education and innovation</p>
    </div>
</div>

<!-- Main Content -->
<div class="container content">

    <!-- About Section -->
    <section class="py-5">
        <h2 class="section-title">About Our School</h2>
        <div class="row align-items-center">
            <div class="col-md-6">
                <img src="https://source.unsplash.com/600x400/?students,classroom" class="img-fluid rounded shadow" alt="School Image">
            </div>
            <div class="col-md-6">
                <p class="lead">
                    Jaffna School has been a leading educational institution in Sri Lanka, providing top-tier education 
                    to students for over 50 years. Our dedicated faculty, state-of-the-art facilities, and student-centric approach 
                    make us the best choice for academic excellence.
                </p>
                <p><i class="fas fa-check-circle text-success"></i> High-Quality Education</p>
                <p><i class="fas fa-check-circle text-success"></i> Expert Teachers</p>
                <p><i class="fas fa-check-circle text-success"></i> Advanced Learning Methods</p>
            </div>
        </div>
    </section>

    <!-- Mission & Vision -->
    <section class="py-5 bg-light">
        <h2 class="section-title">Our Mission & Vision</h2>
        <div class="row">
            <div class="col-md-6">
                <div class="card info-card shadow">
                    <div class="card-body text-center">
                        <i class="fas fa-bullseye fa-3x text-primary"></i>
                        <h4 class="mt-3">Our Mission</h4>
                        <p>To empower students with knowledge, creativity, and discipline to become global leaders.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="card info-card shadow">
                    <div class="card-body text-center">
                        <i class="fas fa-eye fa-3x text-warning"></i>
                        <h4 class="mt-3">Our Vision</h4>
                        <p>To be a center of academic excellence that nurtures responsible and innovative citizens.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Why Choose Us -->
    <section class="py-5">
        <h2 class="section-title">Why Choose Us?</h2>
        <div class="row text-center">
            <div class="col-md-4">
                <div class="card info-card shadow">
                    <div class="card-body">
                        <i class="fas fa-user-graduate fa-3x text-primary"></i>
                        <h5 class="mt-3">Experienced Faculty</h5>
                        <p>Our teachers are highly qualified and experienced in various fields of education.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card info-card shadow">
                    <div class="card-body">
                        <i class="fas fa-laptop-code fa-3x text-warning"></i>
                        <h5 class="mt-3">Modern Technology</h5>
                        <p>We use the latest tools and technologies to enhance the learning experience.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card info-card shadow">
                    <div class="card-body">
                        <i class="fas fa-award fa-3x text-success"></i>
                        <h5 class="mt-3">Proven Success</h5>
                        <p>Our students consistently achieve top results in national and international exams.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>
</div>

<!-- Footer -->
<jsp:include page="footer.jsp" />

</body>
</html>
