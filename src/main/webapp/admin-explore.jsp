<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Explore</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet" >

    <!-- CSS Icon -->
    <link href="./accessories/img/logo-bg-removed.png" rel="icon" type="img/png" />

    <!-- Google Font Icon -->
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />

    <!-- Custom CSS -->
    <link href="./css/nav.css" rel="stylesheet" type="text/css" />
    <link href="./css/explore.css" rel="stylesheet" type="text/css" />

</head>
<body>

    <nav class="navbar navbar-dark h-100 p-0 d-flex position-fixed flex-column align-items-start text-bg-dark float-start rounded-end-5 overflow-hidden naverticals"  data-bs-scroll="true" data-bs-backdrop="false" tabindex="-1" aria-labelledby="offcanvasDarkNavbarLabel">
            <div class="offcanvas-body p-0 w-100">
                <ul class="navbar-nav nav-pills justify-content-end flex-grow-1">
                <li class="nav-link nav-item p-4 rounded-0">
                    <a href="${pageContext.request.contextPath }/ProfileHandler" class="text-white text-decoration-none d-flex align-items-center profiles" >
                        <div class="userImage me-3 overflow-hidden" >
                            <img src="profilepics/${info.profileImg}" class="rounded-circle object-fit-cover" style="width: 50px; height: 50px" alt="user" />
                        </div>
                        <div class="details" style="font-size: 10px">
                            <p class="username p-0 m-0 fs-6">${info.name}</p>
                            <p class="email p-0 m-0 fs-6">${info.email}</p>
                        </div>
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link rounded-0 px-3 py-3 d-flex align-items-start" href="${pageContext.request.contextPath}/admin-homepage.jsp"><span class="material-symbols-outlined me-3" >home</span>Home</a>
                </li>
            
                <li class="nav-item">
                    <a class="nav-link active bg-white bg-opacity-25 rounded-0 px-3 py-3 d-flex align-items-start" href="${pageContext.request.contextPath}/ExploreHandler?"><span class="material-symbols-outlined me-3">explore</span>Explore</a>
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

    <div class="explore-content float-end px-5 mt-3">

        <div class="action-container mb-3">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <form action="${pageContext.request.contextPath}/ExploreHandler?action=filter" method="get">
                            <div class="modal-header">
                                <h1 class="modal-title fs-5" id="staticBackdropLabel">Filter By</h1>
                            </div>
                            <div class="modal-body">
                                <div class="form-group d-flex justify-content-start flex-wrap">
                                
                                    <div class="input-group mb-5 me-3" style="width: 20rem">
                                        <label class="input-group-text bg-dark text-white">Author</label>
                                        <select name="author" class="form-select">
                                            <option disabled selected>Choose Author</option>
                                            <c:forEach items = "${authorinfo}" var = "author">
                                            	<option value = "${author}">${author}</option>
                                            </c:forEach>
                                        </select>
                                    </div>

                                    <div class="input-group mb-5 me-3" style="width: 20rem">
                                        <label class="input-group-text bg-dark text-white">Publisher</label>
                                        <select name="publisher" class="form-select">
                                            <option disabled selected>Choose Publisher</option>
                                            <c:forEach items = "${publisherinfo}" var = "publisher">
                                            	<option value = "${publisher}">${publisher}</option>
                                            </c:forEach>
                                        </select>
                                    </div>

                                    <div class="input-group mb-5 me-3" style="width: 20rem">
                                        <label class="input-group-text bg-dark text-white">Category</label>
                                        <select name="category" class="form-select">
                                            <option disabled selected>Choose Category</option>
                                            <c:forEach items = "${categoryinfo}" var = "category">
                                            	<option value = "${category}">${category}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                    
                                    <div class="input-group mb-5 me-3" style="width: 20rem">
                                    	<label class="input-group-text bg-dark text-white">Published at</label>
                                    	<select name="publishYear" id="publishYear" class="form-select">
                                    		<option selected disabled>Choose Publish Year</option>
                                    		<c:forEach items = "${yearinfo}" var = "year">
                                            	<option value = "${year}">${year}</option>
                                            </c:forEach>
                                    	</select>
                                    </div>
                                </div>
                            </div>
                            <div class="modal-footer">
                                <button type="reset" class="btn btn-danger">Reset</button>
                                <button type="submit" name = "action" class="btn btn-dark ms-3" value = "filter">Done</button>
                            </div>
                        </form>
                    </div>
                </div>

        </div>

        <div class="book-container d-flex flex-wrap justify-content-start">
			<c:forEach items="${booklist}" var = "book">
				<div class="card-container me-5 mb-5" role="button">
	                <div class="card">
	                    <div class="card-body" style="width: 11rem; height: 15rem">
	                        <img src="bookcovers/${book.cover}" class="card-img-top h-100" alt="bookCover" data-bs-toggle="modal" data-bs-target="#${ book.id }"/>
	                        <div class="modal fade" id="${ book.id }" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-labelledby="staticBackdropLabel" aria-hidden="true">
	                            <div class="modal-dialog modal-lg modal-dialog-centered">
	                              <div class="modal-content">
	                                <div class="modal-header">
	                                    <h5 class="modal-title">Book Detail</h5>
	                                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
	                                </div>
	                                <div class="modal-body d-flex">
	                                    <img src="bookcovers/${book.cover }" class="bookCover" Width="15rem" height="400px" alt="bookCover" style="width: 15rem" />
	                                    <div class="contents px-3 d-flex flex-column">
	    
	                                        <h3 class="mb-3">${book.title}</h3>
	    
	                                        <h5 class="mb-3">${book.author}</h5>
	                                        <h6 class="mb-3">Published by <i class="text-secondary">${book.publisher}</i></h6>
	                                        <h6 class="mb-3">${book.publishYear}</h6>
	    
	                                        <p>
	                                            ${book.description}
	                                        </p>
	    
	                                        <small>#${book.category}</small>
	    
	                                        <br/>
	                                    </div>
	                                </div>
	                                <div class="modal-footer">
	                                    <a href="${book.link}" class="btn btn-danger border border-3 rounded-pill shadow-lg fw-bold">Read Now</a>
	                                </div>
	                              </div>
	                            </div>
	                        </div>
	                    </div>
	                </div>
            	</div>
			</c:forEach>
            
    	</div>
            

    

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js" ></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.min.js" ></script>
    
    <script>
    
    	publishYear = document.querySelector("#publishYear");
    	
    	console.log(publishYear);
    	
    	let currentYear = new Date().getFullYear();
    	
    	// console.log(currentYear);
    	
    	
    	for( let idx = currentYear; idx >= 2000; idx--) {
    		
    		let optionElement = document.createElement("option");
    		let optionText = document.createTextNode(idx);
    		
    		optionElement.append(optionText);
    		
    		optionElement.value = idx;
    		
    		publishYear.appendChild(optionElement);
    		
    	}
    	
    	// console.log(optionElement);
    
    </script>
</body>
</html>