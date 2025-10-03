<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Recruiter Profile | Zidio</title>
    <link rel="icon" type="image/png" href="/image/Zidio_logo.svg" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="/css/StudentProfile.css">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>

<body>
    <% if (session.getAttribute("loggedInUser")==null) { 
        response.sendRedirect(request.getContextPath() + "/login" ); 
		return;
    } %>
	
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
	
    <div class="container">
        <input type="checkbox" id="menu-toggle" hidden>
        <label for="menu-toggle" class="menu-btn"><i class="fas fa-bars"></i></label>

        <div class="sidebar">
            <div class="logo">
            <img src="./image/Zidio_logo.svg" alt="Zidio Logo" />
            </div>
            <div class="nav">
                <a href="/Recruiterdashboard" class="button"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
                <a href="/RecruiterProfile" class="button active"><i class="fas fa-user-graduate"></i> Manage Profile</a>
                <a href="" class="button"><i class="fas fa-user-tie"></i>Post Jobs</a>
                <a href="" class="button"><i class="fas fa-briefcase"></i>Applications</a>
                <a href="" class="button"><i class="fas fa-chart-line"></i> Reports</button></a>
            </div>
                <div><a href="/logout" class="logout-btn"><i class="fas fa-sign-out-alt"></i> Logout</a></div>
        </div>

        <main class="main-content">
        <section id="profile" class="content-section active">
			
        <form id="profile-form" action="/updateRecrProfile" method="post" enctype="multipart/form-data">

                        <!-- Basic Information -->
                        <h2>Basic Information</h2>
                        <div class="form-grid">
                            <div class="input-group">
                                <label for="fullname" class="required">Full Name</label>
                                <input type="text" id="fullname" name="username" value="${recruiter.username}" required>
                            </div>

                            <div class="input-group">
                                <label for="email" class="required">Email Address</label>
                                <input type="email" id="email" name="email" value="${recruiter.email}" required>
                            </div>

                            <div class="input-group">
                                <label for="mobile" class="required">Mobile Number</label>
                                <input type="tel" id="mobile" name="mobile" value="${recruiter1.mobile}"
                                    pattern="[0-9]{10}" maxlength="10" required>
                            </div>

                            <div class="input-group">
                                <label for="profilePhoto" class="required">Profile Photo</label>
                                <div class="file-upload">
                                    <c:if test="${not empty recruiter1.profilePhoto}">
                                        <div class="file-info">Current File: ${recruiter1.profilePhotoName}</div>
                                    </c:if>
                                    <input type="file" id="profilePhoto" name="file" accept="image/*">
                                </div>
                            </div>
                        </div>

                        <!-- Company Information -->
                        <h2>Company Information</h2>
                        <div class="form-grid">
                            <div class="input-group">
                                <label for="companyName" class="required">Company Name</label>
                                <input type="text" id="companyName" name="companyName" value="${recruiter1.companyName}"
                                    required>
                            </div>
                            <div class="input-group">
                                <label for="companyWebsite">Company Website</label>
                                <input type="url" id="companyWebsite" name="companyWebsite"
                                    value="${recruiter1.companyWebsite}">
                            </div>
                            <div class="input-group">
                                <label for="companyAddress">Company Address</label>
                                <textarea id="companyAddress" name="companyAddress"
                                    rows="3">${recruiter1.companyAddress}</textarea>
                            </div>
                            <div class="input-group">
                                <label for="industryType" class="required">Industry Type</label>
                                <select id="industryType" name="industryType" required>
                                    <option value="IT" ${recruiter1.industryType=='IT' ? 'selected' : '' }>IT</option>
                                    <option value="Finance" ${recruiter1.industryType=='Finance' ? 'selected' : '' }>
                                        Finance</option>
                                    <option value="Healthcare" ${recruiter1.industryType=='Healthcare' ? 'selected' : ''
                                        }>Healthcare</option>
                                    <option value="Manufacturing" ${recruiter1.industryType=='Manufacturing'
                                        ? 'selected' : '' }>Manufacturing</option>
                                    <option value="Education" ${recruiter1.industryType=='Education' ? 'selected' : ''
                                        }>Education</option>
                                    <option value="Other" ${recruiter1.industryType=='Other' ? 'selected' : '' }>Other
                                    </option>
                                </select>
                            </div>
                        </div>

                        <!-- Social -->
                        <h2>Social & Branding</h2>
                        <div class="form-grid">
                            <div class="input-group">
                                <label for="linkedinProfile">LinkedIn Profile</label>
                                <input type="url" id="linkedinProfile" name="linkedinProfile"
                                    value="${recruiter1.linkedinProfile}">
                            </div>
                            <div class="input-group">
                                <label for="companyLinkedIn">Company LinkedIn Page</label>
                                <input type="url" id="companyLinkedIn" name="companyLinkedIn"
                                    value="${recruiter1.companyLinkedIn}">
                            </div>
                        </div>

                        <div class="mt-4" style="text-align: center;">
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-save"></i> Save Profile
                            </button>
                        </div>
                    </form>

                </section>
            </main>
        </div>
</body>

</html>