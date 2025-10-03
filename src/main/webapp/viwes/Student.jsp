<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Student | Zidio</title>
	<link rel="icon" type="image/png" href="/image/Zidio_logo.svg" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0"> <!-- ✅ Mobile Responsive -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
	<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
	<link rel="stylesheet" href="/css/stu-recui.css">
</head>

<body>
    <!-- Hidden checkbox for toggle -->
    <input type="checkbox" id="menu-toggle" hidden>
    <label for="menu-toggle" class="menu-btn"><i class="fas fa-bars"></i></label>
	<label for="menu-toggle" class="overlay"></label>
	<script>
	    <c:if test="${not empty Successfull}">
	        Swal.fire({
	            icon: 'success',
	            title: 'Success',
	            text: '${Successfull}',
	            confirmButtonColor: '#3085d6',
	            timer: 3000,
	            timerProgressBar: true
	        });
	    </c:if>

	    <c:if test="${not empty Error}">
	        Swal.fire({
	            icon: 'error',
	            title: 'Error',
	            text: '${Error}',
	            confirmButtonColor: '#d33',
	            timer: 3000,
	            timerProgressBar: true
	        });
	    </c:if>
	</script>

	<%
		   if (session.getAttribute("loggedInUser") == null) {
		       response.sendRedirect(request.getContextPath() + "/login");
		       return;
		   }
		%>
    <!-- Sidebar -->
    <div class="sidebar">
        <aside style="flex:1; display:flex; flex-direction:column;">
            <div>
                <div class="logo">
                    <img src="./image/Zidio_logo.svg" alt="Zidio Logo" />
                </div>
                <nav>
					<a href="/dashboard" class="button active"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
					<a href="/StudentProfile"><i class="fas fa-user-graduate"></i> Manage Profile</a>
					<a href="/applyJob"><i class="fas fa-user-tie"></i> Apply for Job</a>
					<a href="/myApplications"><i class="fas fa-briefcase"></i> My Applications</a>
					<a href="/status"><i class="fas fa-chart-line"></i> Status/Notifications</a>
                </nav>
            </div>
            <a href="/logout" class="logout-btn"><i class="fas fa-sign-out-alt"></i> Logout</a>
        </aside>
    </div>

    <!-- Main content -->
    <main class="main-content">
        <div class="profile-card">
            <div class="text-center mb-4">
				<c:choose>
				    <c:when test="${not empty student1 and not empty student1.profilePhoto}">
				        <img src="/student/photo/${student1.id}" alt="Profile Picture" class="profile-pic">
				    </c:when>
				    <c:otherwise>
				        <img src="/image/man.svg" alt="Default Picture" class="profile-pic">
				    </c:otherwise>
				</c:choose>
                <!-- <img src="/image/man.svg" alt="Profile Picture" class="profile-pic"> -->
                <h3 class="mt-3">${student.username}</h3>
                <p class="text-muted">${student.email}</p>
				<div class="stats">
                    <div class="stat-box">
				    <i class="fas fa-briefcase"></i>
				        <h4>35</h4>
				        <p>Jobs Applied</p>
				    </div>
				    <div class="stat-box">
				    <i class="fas fa-users"></i>
				        <h4>120</h4>
				        <p>Applicants Rejected</p>
				    </div>
				    <div class="stat-box">
				        <i class="fas fa-check-circle"></i>
				        <h4>20</h4>
				        <p>Selected</p>
				    </div>
				</div>
            </div>
        </div>
    </main>

</body>
</html>
