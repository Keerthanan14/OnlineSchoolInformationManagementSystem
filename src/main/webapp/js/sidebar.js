
    document.getElementById("profilePhoto").onerror = function() {
        this.src = "img/User.jpg";
    };

        document.getElementById("sidebarToggle").addEventListener("click", function () {
            let sidebar = document.getElementById("sidebar");
            let button = document.getElementById("sidebarToggle");
            let content = document.querySelector(".content");
			
			
            sidebar.classList.toggle("active"); // Toggle sidebar

            if (sidebar.classList.contains("active")) {
                button.style.left = "204px";  // Move button right when sidebar opens
                button.style.borderRadius = "0 0 0 15px";
                content.style.marginLeft = "250px";  // Move content
				content.style.padding = "0";  
				
            } else {
                button.style.left = "0px";  // Move button back when sidebar closes
                content.style.marginLeft = "0px";  // Reset content margin
                button.style.borderRadius = "0 0 15px 0";
				content.style.padding = "25px";  
				
            }
        });
    


