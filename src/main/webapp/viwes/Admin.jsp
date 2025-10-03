<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Admin Dashboard | Zidio</title>
	<link rel="icon" type="image/png" href="/image/Zidio_logo.svg" />
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="/css/admin.css">
	<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>

<body>
	<%
	   if (session.getAttribute("loggedInUser") == null) {
	       response.sendRedirect(request.getContextPath() + "/");
	       return;
	   }
	%> 

    <div class="container">
        <!-- Hidden checkbox for toggle -->
        <input type="checkbox" id="menu-toggle" hidden>
        <label for="menu-toggle" class="menu-btn"><i class="fas fa-bars"></i></label>

        <!-- Sidebar -->
        <div class="sidebar">
            <div class="logo">
                <img src="./image/Zidio_logo.svg" alt="Zidio Logo" />
            </div>

            <div class="nav">
                <a href="/admin/dashboard" class="button"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
                <a href="/admin/users" class="button"><i class="fas fa-user-graduate"></i> Manage Users</a>
                <a href="/admin/recruiters" class="button"><i class="fas fa-user-tie"></i> Manage Recruiters</a>
                <a href="/admin/jobs" class="button"><i class="fas fa-briefcase"></i> Manage Jobs</a>
                <a href="/admin/reports" class="button"><i class="fas fa-chart-line"></i> Reports</a>
                <a href="/admin/settings" class="button"><i class="fas fa-cog"></i> Settings</a>
            </div>

            <div>
                <a href="/logout" class="logout-btn"><i class="fas fa-sign-out-alt"></i> Logout</a>
            </div>
        </div>
        <!-- Main Content -->
        <main class="main-content">
		<section id="profile" class="content-section active">
			<script>
			    <c:if test="${not empty Successfull}">
			        Swal.fire({
			          icon: 'success',
			          title: 'Success',
			          text: '${Successfull}',
			          timer: 3000,
			          timerProgressBar: true,
			          confirmButtonColor: '#3085d6'
			        });
			    </c:if>
			    <c:if test="${not empty Error}">
			        Swal.fire({
			          icon: 'error',
			          title: 'Error',
			          text: '${Error}',
			          timer: 3000,
			          timerProgressBar: true,
			          confirmButtonColor: '#d33'
			        });
			    </c:if>
			</script>
            <!-- Stats Cards -->
			<section class="stats-cards">
			    <div class="card">
					<i class="fas fa-users"></i> 
			        <h3>Total Users</h3>
			        <p> ${totalUsers}</p>
			    </div>
			    <div class="card">
					<i class="fas fa-user-graduate"></i>
			        <h3>Students</h3>
			        <p> ${totalStudents}</p>
			    </div>
			    <div class="card">
					<i class="fas fa-user-tie"></i>
			        <h3>Recruiters</h3>
			        <p> ${totalRecruiters}</p>
			    </div>
			    <div class="card">
			        <h3>Total Jobs</h3>
			        <!-- <p th:text="${totalJobs}"></p> -->
			    </div>
			</section>

            <!-- Table Section -->
            <section class="table-section content-section">
                <h2>Recent Users</h2>
                <div class="table-container">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Role</th>
                                <th>Status</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>#1001</td>
                                <td>John Doe</td>
                                <td>john@example.com</td>
                                <td>User</td>
                                <td><span class="status active">Active</span></td>
                                <td><button class="action-btn">View</button></td>
                            </tr>
                            <tr>
                                <td>#1002</td>
                                <td>Sarah Lee</td>
                                <td>sarah@example.com</td>
                                <td>Recruiter</td>
                                <td><span class="status inactive">Inactive</span></td>
                                <td><button class="action-btn">View</button></td>
                            </tr>
                            <tr>
                                <td>#1003</td>
                                <td>Mark Taylor</td>
                                <td>mark@example.com</td>
                                <td>User</td>
                                <td><span class="status active">Active</span></td>
                                <td><button class="action-btn">View</button></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </section>
			</section>
        </main>
    </div>
</body>
</html>
