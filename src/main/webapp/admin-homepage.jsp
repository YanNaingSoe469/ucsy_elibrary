<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Home</title>

        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet" >

        <!-- CSS Icon -->

        <link href="./accessories/img/logo-bg-removed.png" rel="icon" type="img/png" />

        <!-- Custom CSS -->
        <link href="./css/home.css" rel="stylesheet" type="text/css" />

        <!-- Google Font Icon -->
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />
    </head>
    <body>

        <nav class="navbar navbar-dark py-0 pe-5 fixed-top d-flex justify-content-end align-items-start z-0">
          <div class="">
            <form class="d-flex mt-3" action = "${pageContext.request.contextPath}/ExploreHandler" role="search"  method = "get">
            <input class="form-control me-2" type="search" placeholder="Search" name = "keyword"aria-label="Search">
            <button class="btn btn-dark" type="submit" name = "action" value = "search">Search</button>
        </form>
            <div class="offcanvas show offcanvas-start text-bg-dark rounded-end-5" style="width: 20%"  data-bs-scroll="true" data-bs-backdrop="false" tabindex="-1" id="offcanvasDarkNavbar" aria-labelledby="offcanvasDarkNavbarLabel">
              <div class="offcanvas-header d-flex justify-content-between p-4">
                <a href="${pageContext.request.contextPath}/ProfileHandler" class="d-flex align-items-center profiles text-decoration-none text-white" >
                    <div class="userImage rounded-circle me-3 overflow-hidden">
                            <img src="profilepics/${info.profileImg}" class="rounded-circle object-fit-cover" width="50px" height="50px" alt="user" />
                        </div>
                        <div class="details" style="font-size: 10px">
                            <p class="username p-0 m-0 fs-6">${info.name}</p>
                            <p class="email p-0 m-0 fs-6">${info.email}</p>
                        </div>
                </a>
              </div>
              <div class="offcanvas-body p-0 pt-3">
                <ul class="navbar-nav nav-pills justify-content-end flex-grow-1">
                  <li class="nav-item mb-3">
                    <a class="nav-link active bg-white bg-opacity-25 rounded-0 px-3 py-3 d-flex align-items-start" aria-current="page" href="#"><span class="material-symbols-outlined me-3" >home</span>Home</a>
                  </li>
                  
                  <li class="nav-item mb-3">
                    <a class="nav-link rounded-0 px-3 py-3 d-flex align-items-start" href="${pageContext.request.contextPath }/ExploreHandler?"><span class="material-symbols-outlined me-3">explore</span>Explore</a>
                  </li>
                  <li class="nav-item mb-3">
                    <a class="nav-link rounded-0 px-3 py-3 d-flex align-items-start" href="${pageContext.request.contextPath }/DashboardHandler?"><span class="material-symbols-outlined me-3">dashboard</span>Dashboard</a>
                  </li>
                  <li class="nav-item mb-3 position-absolute bottom-0">
                    <a class="nav-link rounded-0 px-3 py-3 d-flex align-items-start" href="${pageContext.request.contextPath}/LogoutHandler"><span class="material-symbols-outlined me-3">logout</span>Logout</a>
                  </li>
                </ul>
              </div>
            </div>
          </div>
        </nav>

        <div class=" z-3 position-absolute top-50 text-end abouts">

          <small class="m-0">Welcome to</small>
          <h1 class="m-0 mb-2">UCSY eLibrary</h1>
          <p>
            In 1971, it was founded as UCC, the university Computer Center.
            In 1988, it was established as an Institute of Computer Science 
            and Technology (ICST). On July 1, 1998, the Institute was changed to
            the University of Computer Studies, Yangon (UCSY).
          </p>

        </div>
        
        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js" ></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.min.js" ></script>
    </body>
</html>