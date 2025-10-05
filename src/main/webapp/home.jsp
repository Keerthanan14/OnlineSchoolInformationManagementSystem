<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!-- Include Navbar -->
<jsp:include page="navbar.jsp" />
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!-- Include Navbar -->
<jsp:include page="navbar.jsp" />
<jsp:include page="sidebar.jsp" />

<% 
    if(session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home - School Management System</title>

    <!-- Include FullCalendar CSS -->
    <link href="https://cdn.jsdelivr.net/npm/fullcalendar@3.10.2/dist/fullcalendar.min.css" rel="stylesheet">

    <!-- Include jQuery -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

    <!-- CSS Styling -->
    <style>


        .homeContainer {
            width: 100%;
            margin: auto;
            padding: 20px;
        }

        /* Hero Section */
        .hero {
            width: 100%;
            height: 400px;
            display: flex;
            margin-top: 73px;
            align-items: center;
            justify-content: center;
            color: white;
            text-align: center;
            font-size: 28px;
            font-weight: bold;
            text-shadow: 2px 2px 5px rgba(0, 0, 0, 0.5);
            position: relative;
            overflow: hidden;
        }

        /* Hide images until transition starts */
        .hero img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            position: absolute;
            top: 0;
            left: 0;
            z-index: -1;
            opacity: 0;
            transition: opacity 1s ease-in-out;
        }

        /* Active class for showing images */
        .hero img.active {
            opacity: 1;
        }

        /* Grid Layout */
        .grid-container {
            display: grid;
            grid-template-columns: 2fr 1fr;
            grid-template-rows: auto auto;
            gap: 20px;
            margin-top: 20px;
        }

        .box {
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
        }

        /* Message & Notification */
        .messages {
            grid-column: 1;
            grid-row: 1;
        }

        /* Upcoming Events */
        .events {
            grid-column: 2;
            grid-row: 1 / 3;
            /* Adjust the calendar size here */
            width: 100%;
            /* Set the height of the calendar */
        }

        /* Announcements */
        .announcements {
            grid-column: 1;
            grid-row: 2;
        }

        /* Headings */
        .box h3 {
            margin-top: 0;
            color: #25253a;
            border-bottom: 2px solid #f8c517;
            padding-bottom: 10px;
        }

        /* Hover Styling for Events */
        .fc-event:hover {
            background-color: #f8c517; /* Highlight event on hover */
            cursor: pointer;
        }

        /* Event Details */
        .event-details {
            position: absolute;
            background: rgba(0, 0, 0, 0.7);
            color: white;
            padding: 10px;
            border-radius: 5px;
            display: none;
            z-index: 10;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .grid-container {
                display: flex;
                flex-direction: column;
            }

            /* Adjust FullCalendar size for small screens */
            .events {
                height: 300px;
            }
        }
    </style>
</head>
<body>

<div class="content">
<!-- Hero Section -->
<div class="hero" id="hero">
    <img alt="Hero Image" src="img/hero1.jpg" id="heroImage1" class="active">
    <img alt="Hero Image" src="img/hero2.jpeg" id="heroImage2">
    <img alt="Hero Image" src="img/hero3.jpeg" id="heroImage3">
    <img alt="Hero Image" src="img/login.jpg" id="heroImage4">
    Welcome to the School Management System
</div>

<div class="homeContainer">
    <div class="grid-container">
        <!-- Message & Notification -->
        <div class="box messages">
            <h3>Messages & Notifications</h3>
            <p>No new messages at the moment.</p>
        </div>

        <!-- Upcoming Events -->
        <div class="box events">
            <h3>Upcoming Events</h3>
            <div id="calendar"></div>
        </div>

        <!-- Announcements -->
        <div class="box announcements">
            <h3>Announcements</h3>
            <p>School will remain closed on April 1st for maintenance.</p>
        </div>
    </div>
</div>

</div>

<!-- FullCalendar Scripts -->
<script src="https://cdn.jsdelivr.net/npm/moment@2.29.1/moment.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/fullcalendar@3.10.2/dist/fullcalendar.min.js"></script>

<script>
    // Image array to rotate
    const heroImages = [
        'heroImage1',
        'heroImage2',
        'heroImage3',
        'heroImage4'
    ];

    let currentImageIndex = 0;
    
    // Function to change the image
    function changeHeroImage() {
        // Remove active class from the current image
        document.getElementById(heroImages[currentImageIndex]).classList.remove("active");

        // Move to the next image in the array
        currentImageIndex = (currentImageIndex + 1) % heroImages.length;

        // Add active class to the next image
        document.getElementById(heroImages[currentImageIndex]).classList.add("active");
    }

    // Change image every 10 seconds
    setInterval(changeHeroImage, 10000);

    // Initial image setup
    changeHeroImage();

    // Initialize FullCalendar for upcoming events
    $(document).ready(function() {
        $('#calendar').fullCalendar({
            header: {
                left: 'prev,next today',
                right: 'title'
            },
            contentHeight: 'auto',  // Make calendar content height automatic
            height: 'auto',         // Allow the calendar to take the full height of its container
            events: [
                {
                    title: 'Science Fair',
                    start: '2025-03-15',
                    end: '2025-03-15',
                    description: 'An exciting science fair showcasing student projects!'
                },
                {
                    title: 'Parent-Teacher Meeting',
                    start: '2025-03-20',
                    end: '2025-03-20',
                    description: 'A meeting to discuss student progress and concerns.'
                },
                {
                    title: 'Annual Sports Day',
                    start: '2025-03-25',
                    end: '2025-03-25',
                    description: 'Annual event where students participate in various sports activities.'
                }
            ],
            eventMouseover: function(event, jsEvent, view) {
                // Show the event details on hover
                const eventDetails = $('<div class="event-details"></div>').text(event.description);
                $('body').append(eventDetails);
                eventDetails.css({
                    left: jsEvent.pageX + 5,
                    top: jsEvent.pageY + 5
                }).fadeIn();
            },
            eventMouseout: function(event, jsEvent, view) {
                // Remove the event details when mouse leaves
                $('.event-details').remove();
            }
        });
    });
</script>

</body>
</html>

