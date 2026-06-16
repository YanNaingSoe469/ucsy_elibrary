<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Profile</title>

        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet" >

        <!-- CSS Icon -->
        <link href="./accessories/img/logo-bg-removed.png" rel="icon" type="img/png" />

        <!-- Google Font Icon -->
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />

        <!-- Custom CSS -->
        <link href="./css/nav.css" rel="stylesheet" type="text/css" />
        <link href="./css/profile.css" rel="stylesheet" type="text/css" />

        
    </head>
    <body>
        <nav class="navbar navbar-dark h-100 p-0 d-flex position-fixed flex-column align-items-start text-bg-dark float-start rounded-end-5 overflow-hidden naverticals"  data-bs-scroll="true" data-bs-backdrop="false" tabindex="-1" aria-labelledby="offcanvasDarkNavbarLabel">
            <div class="offcanvas-body p-0 w-100">
                <ul class="navbar-nav nav-pills justify-content-end flex-grow-1">
                <li class="nav-link active bg-white bg-opacity-25 nav-item p-4 rounded-0">
                    <div class="d-flex align-items-center profiles" >
                        <div class="userImage me-3 overflow-hidden" >
                            <img src="profilepics/${info.profileImg}" class="rounded-circle object-fit-cover" style="width: 50px; height: 50px" alt="user" />
                        </div>
                        <div class="details" style="font-size: 10px">
                            <p class="username p-0 m-0 fs-6">${info.name}</p>
                            <p class="email p-0 m-0 fs-6">${info.email}</p>
                        </div>
                    </div>
                </li>
                <li class="nav-item">
                    <a class="nav-link rounded-0 px-3 py-3 d-flex align-items-start" href="${pageContext.request.contextPath}/admin-homepage.jsp"><span class="material-symbols-outlined me-3" >home</span>Home</a>
                </li>
                
                <li class="nav-item">
                    <a class="nav-link rounded-0 px-3 py-3 d-flex align-items-start" href="${pageContext.request.contextPath}/ExploreHandler?"><span class="material-symbols-outlined me-3">explore</span>Explore</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link rounded-0 px-3 py-3 d-flex align-items-start" href="${pageContext.request.contextPath }/DashboardHandler?"><span class="material-symbols-outlined me-3">dashboard</span>Dashboard</a>
                </li>
                <li class="nav-item mb-3 position-absolute bottom-0">
                    <a class="nav-link rounded-0 px-3 py-3 d-flex align-items-start" href="${pageContext.request.contextPath}/LogoutHandler"><span class="material-symbols-outlined me-3">logout</span>Logout</a>
                </li>
                </ul>
            </div>
        </nav>
        <nav class="float-end pb-3 px-5 d-flex justify-content-end align-items-start border-bottom border-4 z-0 navhorizontals">
            
            <form class="d-flex mt-3" action = "${pageContext.request.contextPath}/ExploreHandler" role="search"  method = "get">
            	<input class="form-control me-2" type="search" placeholder="Search" name = "keyword"aria-label="Search">
            	<button class="btn btn-dark" type="submit" name = "action" value = "search">Search</button>
        	</form>

        </nav>

        <div class="profile-content float-end d-flex flex-column justify-content-between px-5 mt-3">
            
            <h3 class="profile-title">${info.name}'s Profile</h3>

            <div class="contents d-flex">

                <form class=" w-50 d-flex flex-column justify-content-between px-3" action="${pageContext.request.contextPath }/ProfileHandler" method="post">

                    <div class="input-group">
                        <label class="input-group-text fw-bold py-4" for="username">Username</label>
                        <input type="text" name="username" id="username" class="form-control inputs" value="${info.name}" disabled />
                    </div>

                    <div class="input-group">
                        <label class="input-group-text fw-bold py-4">Email</label>
                        <input type="email" name="email" id="email" class="form-control inputs" value="${ info.email }" disabled />
                    </div>

                    <div class="input-group">
                        <label class="input-group-text fw-bold py-4">Password</label>
                        <input type="password" name="password" id="password" class="form-control inputs" value="${ info.password }" disabled />
                    </div>

                    <div class="input-group">
                        <label class="input-group-text fw-bold py-4">Contact Number</label>
                        <input type="text" name="contact" id="contact" class="form-control inputs" value="${ info.contactNo }" disabled />
                    </div>

                    <div class="btn-group">
                        <input type="button" name="btn" id="btn-edit" class="btn btn-dark rounded-3 py-3" value="Edit Profile" />
                        <input type="submit" name="btn" id="btn-update" class="btn btn-dark rounded-3 py-3" value="Update Profile" />
                    </div>

                </form>

                <div class="w-50 profile-img">

                    <div class="img-btn d-flex flex-column align-items-center p-4">

                        <img src="profilepics/${info.profileImg}" alt="user-image" class=" mb-4" id="profile-pic" />
                        
                        <form action="${pageContext.request.contextPath}/FileHandler" method="post" enctype="multipart/form-data">

                            <input type="file" name="profile_image" id="profileImg" class="form-control" accept="image/*" hidden/>

                            <input type="button" name="btn" id="upload" class="btn btn-dark" value="upload" />
                            <input type="submit" name="btn" id="save" class="btn btn-dark" value="Save" />

                        </form> 

                    </div>

                </div>

            </div>

        </div>

        
        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js" ></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.min.js" ></script>

        <script>

            const profileImg = document.getElementById("profileImg");
            const uploadBtn = document.getElementById("upload");
            const saveBtn = document.getElementById("save");
            const image = document.getElementById("profile-pic");
            const inputBoxes = document.querySelectorAll(".inputs");
            const editBtn = document.getElementById("btn-edit");
            const updateBtn = document.getElementById("btn-update");

            saveBtn.style.display = "none";
            updateBtn.style.display = "none";


            editBtn.addEventListener("click", function() {

                // console.log(inputBoxes);

                inputBoxes.forEach( (box) => {

                    console.log(box.disabled);

					console.log(box.type);
					
					if( box.type != "email" ) {
						
						box.disabled = false;
					}
					
					if(box.type == "password"){
						box.type = "text";
					}
                });

                updateBtn.style.display = "block";
                editBtn.style.display = "none";

            });

            uploadBtn.addEventListener("click", function() {

                profileImg.click();

                profileImg.onchange = function() {

                    image.src = URL.createObjectURL(profileImg.files[0]);

                    saveBtn.style.display = "block";
                    uploadBtn.style.display = "none";
                }
            });

        </script>
    </body>
</html>