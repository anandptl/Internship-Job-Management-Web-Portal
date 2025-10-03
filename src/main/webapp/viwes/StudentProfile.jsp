<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Student Profile | Zidio</title>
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

        <div class="container">
            <input type="checkbox" id="menu-toggle" hidden>
            <label for="menu-toggle" class="menu-btn"><i class="fas fa-bars"></i></label>

            <div class="sidebar">
                <div class="logo">
                    <img src="./image/Zidio_logo.svg" alt="Zidio Logo" />
                </div>
                <div class="nav">
                    <a href="/dashboard" class="button"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
                    <a href="/StudentProfile" class="button active"><i class="fas fa-user-graduate"></i> Manage
                        Profile</a>
                    <a href="/applyJob" class="button"><i class="fas fa-user-tie"></i> Apply for Job</a>
                    <a href="/myApplications" class="button"><i class="fas fa-briefcase"></i> My
                        Applications</a>
                    <a href="/status" class="button"><i class="fas fa-chart-line"></i> Status/Notifications</a>
                </div>
                <div><a href="/logout" class="logout-btn"><i class="fas fa-sign-out-alt"></i> Logout</a></div>
            </div>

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

                    <form id="profile-form" action="/updateProfile" method="post" enctype="multipart/form-data">
                        <h2>Basic Information</h2>
                        <div class="form-grid">
                            <div class="input-group">
                                <label for="fullname" class="required">Full Name</label>
                                <input type="text" id="fullname"
                                    value="${ student1.username}"
                                    required>
                            </div>
                            <div class="input-group">
                                <label for="email" class="required">Email Address</label>
                                <input type="email" id="email"
                                    value="${student1.email}" required>
                            </div>
                            <div class="input-group">
                                <label for="mobile" class="required">Mobile Number</label>
                                <input type="tel" id="mobile" name="mobile" value="${student.mobile}"
                                    pattern="[0-9]{10}" maxlength="10" required>
                            </div>
                        </div>

                        <h2>Professional Details</h2>
                        <div class="form-grid">
                            <div class="input-group">
                                <label for="resume" class="required">Resume</label>
                                <input type="url" id="resume" name="resumeFile" value="${student.resumeFile}" required>
                            </div>
                            <div class="input-group">
                                <label for="jobStatus" class="required">Current Job Status</label>
                                <select id="jobStatus" name="jobStatus" required>
                                    <option value="" disabled>Select your status</option>
                                    <option value="Fresher" ${student.jobStatus=='Fresher' ? 'selected' : '' }>
                                        Fresher</option>
                                    <option value="Employed" ${student.jobStatus=='Employed' ? 'selected' : '' }>
                                        Employed</option>
                                    <option value="Unemployed" ${student.jobStatus=='Unemployed' ? 'selected' : '' }>
                                        Unemployed</option>
                                    <option value="Self-employed" ${student.jobStatus=='Self-employed' ? 'selected' : ''
                                        }>Self-employed</option>
                                </select>
                            </div>
                            <div class="input-group">
                                <label for="designation">Current Role/Designation</label>
                                <input type="text" id="designation" name="designation" value="${student.designation}">
                            </div>
                            <div class="input-group">
                                <label for="experience">Experience (in years)</label>
                                <input type="number" id="experience" name="experience" value="${student.experience}"
                                    min="0" max="50" step="0.5">
                            </div>
                            <div class="input-group">
                                <label for="skills" class="required">Key Skills</label>
                                <input type="text" id="skills" name="skills" value="${student.skills}" required>
                            </div>
                        </div>

                        <h2>Education Details</h2>
                        <div class="form-grid">
                            <div class="input-group">
                                <label for="qualification" class="required">Highest Qualification</label>
                                <select id="qualification" name="qualification" required>
                                    <option value="" disabled>Select highest degree</option>
                                    <option value="High School" ${student.qualification=='High School' ?'selected':''}>
                                        High School</option>
                                    <option value="Diploma" ${student.qualification=='Diploma' ?'selected':''}>
                                        Diploma</option>
                                    <option value="Bachelor's Degree" ${student.qualification=="Bachelor's Degree"
                                        ?'selected':''}>Bachelor's
                                        Degree</option>
                                    <option value="Master's Degree" ${student.qualification=="Master's Degree"
                                        ?'selected':''}>Master's Degree</option>
                                    <option value="PhD" ${student.qualification=='PhD' ?'selected':''}>PhD
                                    </option>
                                    <option value="Other" ${student.qualification=='Other' ?'selected':''}>Other
                                    </option>
                                </select>
                            </div>
                            <div class="input-group">
                                <label for="specialization">Specialization</label>
                                <input type="text" id="specialization" name="specialization"
                                    value="${student.specialization}">
                            </div>
                            <div class="input-group">
                                <label for="institute">University/Institute</label>
                                <input type="text" id="institute" name="institute" value="${student.institute}">
                            </div>
                            <div class="input-group">
                                <label for="passingYear">Passing Year</label>
                                <input type="number" id="passingYear" name="passingYear" value="${student.passingYear}"
                                    min="1980" max="2099">
                            </div>
                        </div>

                        <h2>Job Preferences</h2>
                        <div class="form-grid">
                            <div class="input-group">
                                <label for="salary">Expected Salary</label>
                                <div style="display:flex;">
                                    <select name="currency">
                                        <option value="INR" ${student.currency=='INR' ?'selected':''}>&#8377;
                                        </option>
                                        <option value="USD" ${student.currency=='USD' ?'selected':''}>&#36;
                                        </option>
                                        <option value="EUR" ${student.currency=='EUR' ?'selected':''}>&#8364;
                                        </option>
                                    </select>
                                    <input type="text" id="salary" name="salary" value="${student.salary}"
                                        placeholder="e.g. 8.5">
                                    <select name="salaryUnit">
                                        <option value="LPA" ${student.salaryUnit=='LPA' ?'selected':''}>LPA
                                        </option>
                                        <option value="per month" ${student.salaryUnit=='per month' ?'selected':''}>per
                                            month</option>
                                    </select>
                                </div>
                            </div>
                            <div class="input-group">
                                <label for="jobType" class="required">Job Type</label>
                                <select id="jobType" name="jobType" required>
                                    <option value="" disabled>Select preferred type</option>
                                    <option value="Full-time" ${student.jobType=='Full-time' ?'selected':''}>
                                        Full-time</option>
                                    <option value="Part-time" ${student.jobType=='Part-time' ?'selected':''}>
                                        Part-time</option>
                                    <option value="Contract" ${student.jobType=='Contract' ?'selected':''}>
                                        Contract</option>
                                    <option value="Internship" ${student.jobType=='Internship' ?'selected':''}>
                                        Internship</option>
                                    <option value="Remote" ${student.jobType=='Remote' ?'selected':''}>Remote
                                    </option>
                                    <option value="Hybrid" ${student.jobType=='Hybrid' ?'selected':''}>Hybrid
                                    </option>
                                </select>
                            </div>
                        </div>

                        <h2>Additional Information</h2>
                        <div class="form-grid">
                            <div class="input-group">
                                <label for="profilePhoto" class="required">Profile Photo</label>
                                <div class="file-upload">

                                    <!-- Show existing photo if available -->
                                    <c:if test="${not empty student.profilePhoto}">
                                        <div class="file-info">Current File:${student.profilePhotoName}</div>
                                    </c:if>

                                    <!-- File input for new upload -->
                                    <input type="file" id="profilePhoto" name="file" accept="image/*">
                                    <label for="profilePhoto" class="file-upload-label">
                                        <i class="fas fa-camera"></i>
                                        <span>Upload Photo</span>
                                        <div class="file-info">JPG or PNG (Max 2MB)</div>
                                    </label>
                                </div>
                            </div>

                            <div class="input-group">
                                <label for="linkedin">LinkedIn Profile</label>
                                <input type="url" id="linkedin" name="linkedin" value="${student.linkedin}">
                            </div>
                            <div class="input-group">
                                <label for="github">GitHub Profile</label>
                                <input type="url" id="github" name="github" value="${student.github}">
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
        <!-- <script>
        document.addEventListener("DOMContentLoaded", function () {
            const current = window.location.pathname;
            document.querySelectorAll(".sidebar .nav a.button").forEach(link => {
                if (link.getAttribute("href") === current) {
                    link.classList.add("active");
                }
            });
        });
</script> -->
</body>

</html>