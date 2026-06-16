<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet" >

    <!-- CSS Icon -->
    <link href="./accessories/img/logo-bg-removed.png" rel="icon" type="img/png" />

    <!-- Google Font Icon -->
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />

    <!-- Fontawesome Icon -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" />

    <!-- Custom CSS -->
    <link href="./css/nav.css" rel="stylesheet" type="text/css" />
    <link href="./css/dashboard.css" rel="stylesheet" type="text/css" />

</head>
<body>

    <nav class="navbar navbar-dark h-100 p-0 d-flex flex-column align-items-start text-bg-dark float-start rounded-end-5 position-fixed overflow-hidden naverticals"  data-bs-scroll="true" data-bs-backdrop="false" tabindex="-1" aria-labelledby="offcanvasDarkNavbarLabel">
        <div class="offcanvas-body p-0 w-100">
            <ul class="navbar-nav nav-pills justify-content-end flex-grow-1">
                <li class="nav-item p-4 rounded-0">
                    <a href="${pageContext.request.contextPath}/ProfileHandler" class="d-flex align-items-center profiles text-decoration-none text-white" >
                        <div class="userImage rounded-circle me-3 overflow-hidden">
                                <img src="profilepics/${info.profileImg}" class="rounded-circle object-fit-cover" width="50px" height="50px" alt="user" />
                            </div>
                            <div class="details" style="font-size: 10px">
                                <p class="username p-0 m-0 fs-6">${info.name}</p>
                                <p class="email p-0 m-0 fs-6">${info.email}</p>
                            </div>
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link rounded-0 px-3 py-3 d-flex align-items-start" aria-current="page" href="${pageContext.request.contextPath }/admin-homepage.jsp"><span class="material-symbols-outlined me-3" >home</span>Home</a>
                </li>
                
                <li class="nav-item">
                    <a class="nav-link rounded-0 px-3 py-3 d-flex align-items-start" href="${pageContext.request.contextPath }/ExploreHandler?"><span class="material-symbols-outlined me-3">explore</span>Explore</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link active bg-white bg-opacity-25 bg-opacity-25  rounded-0 px-3 py-3 d-flex align-items-start" href="#"><span class="material-symbols-outlined me-3">dashboard</span>Dashboard</a>
                </li>
                <li class="nav-item mb-3 position-absolute bottom-0">
                    <a class="nav-link rounded-0 px-3 py-3 d-flex align-items-start" href="${pageContext.request.contextPath }/LogoutHandler"><span class="material-symbols-outlined me-3">logout</span>Logout</a>
                </li>
            </ul>
        </div>
    </nav>

    <nav id="top" class="float-end pb-3 px-5 d-flex justify-content-end align-items-start border-bottom border-4 z-0 navhorizontals">
            
        <form class="d-flex mt-3" role="search">
            <input class="form-control me-2" type="search" placeholder="Search" aria-label="Search">
            <button class="btn btn-dark" type="submit">Search</button>
        </form>

    </nav>

    <div class="float-end px-5 mt-3 dashboard-content">

        <h1 class="">Admin Dashboard</h1>

        <div class="status-content d-flex justify-content-start mb-5">

            <div class="book-status rounded-3 p-3 me-3 shadow-lg" style="width: 150px">

                <h3 class="m-0 mb-3">${ bookCount }</h3>

                <p class="m-0">
                    <i class="fa-solid fa-book"></i>
                    Books
                </p>

            </div>

            <div class="user-status rounded-3 p-3 me-3 shadow-lg" style="width: 150px" role="button" data-bs-target="#userList" data-bs-toggle="modal" >

                <h3 class="m-0 mb-3">${ userCount }</h3>

                <p class="m-0">
                    <i class="fa-solid fa-users"></i>
                    Users
                </p>

            </div>

            <div id="userList" class="modal modal-lg fade">

                <div class="modal-dialog modal-dialog-centered">

                    <div class="modal-content">

                        <div class="modal-header">

                            <h3>User List</h3>

                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" ></button>

                        </div>

                        <div class="modal-body" style="max-height: 300px">

                            <div class="overflow-y-scroll" style="max-height: 250px">

                                <table class="table table-striped">

                                    <thead class="">
                                        <tr>
                                            <th scope="col">Id</th>
                                            <th scope="col">Name</th>
                                            <th scope="col">Email</th>
                                            <th scope="col">Contact</th>
                                            <th scope="col">Role</th>
                                        </tr>
                                    </thead>
    
                                    <tbody>
										<core:forEach items="${ userList }" var="user">
											<tr>
	                                            <td scope="row">${ user.id }</td>
	                                            <td>${ user.name }</td>
	                                            <td>${ user.email }</td>
	                                            <td>${ user.contactNo }</td>
	                                            <td>${ user.role }</td>
	                                        </tr>
										</core:forEach>
                                   	</tbody>
    
                                </table>

                            </div>

                        </div>

                    </div>

                </div>

            </div>

        </div>

        <div class="bookList-content w-100 p-5 d-flex flex-column mb-5 rounded-5" style="max-height: 600px">

            <h2 class="text-center mb-3">Book List</h2>

            <div class="action-content">

                <button type="button" class="btn btn-dark mb-3" data-bs-toggle="modal" data-bs-target="#addBookModal">Add Book</button>

                <div class="modal modal-lg fade" id="addBookModal">

                    <div class="modal-dialog modal-dialog-centered">
                    
                        <div class="modal-content">

                            <form action="${ pageContext.request.contextPath }/DashboardHandler" method="post" enctype="multipart/form-data">

                                <div class="modal-header">

                                    <h1 class="modal-title fs-3">Add New Book</h1>
    
                                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
    
                                </div>
    
                                <div class="modal-body d-flex">

                                    <div class="img-btn d-flex flex-column align-items-center p-4 book-cover">

                                        <img src="bookcovers/default.jpg" alt="" class="border border-3 rounded-3 mb-4 object-fit-cover" id="profile-pic" style="width: 200px; height: 300px" />
                                      
                
                                            <input type="file" name="bookcover" id="profileImg" class="form-control" accept="image/*" hidden/>
                
                                            <input type="button" name="btn" id="upload" class="btn btn-dark" value="upload" />
              
                
                                    </div>
    
                                    <div class="info-form">

                                        <div class="form-floating mb-2">

                                            <input type="text" name="title" id="title" class="form-control" placeholder="Book Title" required />
                                            <label for="title">Book Title</label>
    
                                        </div>
    
                                        <div class="form-floating mb-2">
    
                                            <input type="text" name="author" id="author" class="form-control" placeholder="Author" />
                                            <label for="author">Author</label>
    
                                        </div>
    
                                        <div class="form-floating mb-2">
    
                                            <input type="text" name="publisher" id="publisher" class="form-control" placeholder="Publisher" />
                                            <label for="publisher">Publisher</label>
    
                                        </div>
                                        
                                        <div class="form-floating mb-2">
    
                                            <input type="text" name="link" id="downloadLink" class="form-control" placeholder="Download Link" required />
                                            <label for="downloadLink">Download Link</label>
    
                                        </div>
    
                                        <div class="form-floating mb-2">
    
                                            <textarea type="textarea" name="description" id="description" class="form-control" placeholder="Description" rows="20" cols="500" ></textarea>
                                            <label for="description">Book Description</label>
    
                                        </div>
    
                                        <div class="form-floating mb-2">
    
                                            <select name="category" id="category" class="form-select" aria-label="Choose Category" required>
                                            	<option selected disabled >Choose Category</option>
                                            	<core:forEach items="${ categoryList }" var="category">
                                                		<option value="${ category.title }">${ category.title }</option>
                                                </core:forEach>
                                            </select>
    
                                            <label for="category">Category</label>
    
                                        </div>
    
                                        <div class="form-floating mb-2">
    
                                            <select name="publishYear" id="publishYear" class="form-select" required>
                                                <option selected disabled>Choose Publish Year</option>
                                            </select>
                                            <label for="publishYear">Published at</label>
    
                                        </div>

                                        <div class="modal-footer">
                                            <button type="reset" class="btn btn-danger">Reset</button>
                                            <button type="submit" name="action" class="btn btn-dark ms-3" value="addBook">Done</button>
                                        </div>
                                    </div>
                                    
                                </div>

                            </form>

                        </div>

                    </div>

                </div>

                <button type="button" class="btn btn-dark mb-3" data-bs-toggle="modal" data-bs-target="#addCategory">Add Category</button>

                <div class="modal fade" id="addCategory">

                    <div class="modal-dialog modal-dialog-centered">
                    
                        <div class="modal-content">

                            <form action="${ pageContext.request.contextPath }/DashboardHandler" method="post">

                                <div class="modal-header">

                                    <h1 class="modal-title fs-3">Add New Category</h1>
    
                                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onclick="deleteMessage()"></button>
    
                                </div>
    
                                <div class="modal-body">
                                
                                		<p id="categorySuccessMsg" class="text-${ alert }">${ MSG }</p>

                                        <div class="form-floating mb-2">

                                            <input type="text" name="categoryName" id="categoryName" class="form-control" placeholder="Category Name" required/>
                                            <label for="categoryName">Category Name</label>
    
                                        </div>
                                </div>

                                <div class="modal-footer">
                                    <button type="submit" name="action" class="btn btn-dark" value="addCategory">Add</button>
                                    <button type="button" class="btn btn-info" data-bs-toggle="modal" data-bs-target="#categoryList">List</button>
                                </div>

                            </form>

                        </div>

                    </div>

                </div>
				
				<div class="modal fade" id="categoryList">
				
					<div class="modal-dialog modal-dialog-centered">
					
						<div class="modal-content">
							
							<div class="modal-header">
								
								<h3>Category List</h3>
								
								<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
							
							</div>
							
							<div class="modal-body" style="max-height: 300px">

                            	<div class="overflow-y-scroll" style="max-height: 250px">
                            		
                            		<ul class="list-group list-group-flush">
                            			
                            			<core:forEach items="${ categoryList }" var="category">
                            				<li class="list-group-item d-flex justify-content-between">${ category.title }
                            				<a href="${pageContext.request.contextPath}/DashboardHandler?action=categoryDel&name=${ category.title }" class="btn btn-danger" >Delete</a>
                            				</li>
                            			</core:forEach>
                            			
                            		</ul>
                            	
                            	</div>
								
							</div>
							
							<div class="modal-footer">
								
								<button type="button" class="btn btn-dark" data-bs-toggle="modal" data-bs-target="#addCategory" >Add Category</button>
							
							</div>
						</div>
					
					</div>
				
				</div>

            </div>

            <div class=" overflow-y-scroll bookList-table" style="width: 100%; max-height: inherit">

                <table class="table table-striped table-hover text-center">

                    <thead class="position-sticky top-0 start-0">
                        <tr>
                            <th>ID</th>
                            <th>Title</th>
                            <th>Author</th>
                            <th>Publisher</th>
                            <th>Publish Year</th>
                            <th>Category</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
    
                    <tbody>

                        
                        <core:forEach items="${ bookList }" var="book">
                        
                        	<tr>
	                            <td>${ book.id }</td>
	                            <td style="max-width: 300px" >${ book.title }</td>
	                            <td style="max-width: 150px" >${ book.author }</td>
	                            <td>${ book.publisher }</td>
	                            <td>${ book.publishYear }</td>
	                            <td>${ book.category }</td>
	                            <td>
	                                <a href="#" class="btn btn-dark" data-bs-toggle="modal" data-bs-target="#${ book.id }">Edit</a>
	                                <a href="${ pageContext.request.contextPath }/DashboardHandler?action=delBook&id=${book.id}" class="btn btn-danger">Delete</a>
	                            </td>
	                        </tr>
	                        
	                        <div id="${ book.id }" class="modal modal-lg fade">
	                        	
	                        	<div class="modal-dialog modal-dialog-centered">
	                        	
	                        		<div class="modal-content">
	                        		
	                        		<form action="${ pageContext.request.contextPath }/DashboardHandler" method="post">
	                        			
	                        			<div class="modal-header">
	                        			
	                        				<h3>Edit Book Detail</h3>
	                        				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
	                        					
	                        			</div>
	                        			

		                                <div class="modal-body d-flex">
		
		                                    <div class="img-btn d-flex flex-column align-items-center p-4 book-cover">
		
		                                        <img src="${pageContext.request.contextPath }/bookcovers/${ book.cover }" alt="" class="border border-3 rounded-3 mb-4 object-fit-cover" id="profile-pic" style="width: 200px; height: 300px" />
		                                        
		                                     
		                
		                                            <input type="file" name="profile_image" id="profileImg" class="form-control" accept="image/*" hidden/>
		                
		                                            <input type="button" name="btn" id="upload" class="btn btn-dark" value="upload" />
		                
		                 
		                
		                                    </div>
		    
		                                    <div class="info-form">
		
		                                        <div class="form-floating mb-2">
		
		                                            <input type="text" name="title" id="title" class="form-control" placeholder="Book Title" value="${ book.title }" />
		                                            <label for="title">Book Title</label>
		    
		                                        </div>
		    
		                                        <div class="form-floating mb-2">
		    
		                                            <input type="text" name="author" id="author" class="form-control" placeholder="Author" value="${ book.author }" />
		                                            <label for="author">Author</label>
		    
		                                        </div>
		    
		                                        <div class="form-floating mb-2">
		    
		                                            <input type="text" name="publisher" id="publisher" class="form-control" placeholder="Publisher" value="${ book.publisher }" />
		                                            <label for="publisher">Publisher</label>
		    
		                                        </div>
		    
		                                        <div class="form-floating mb-2">
		    
		                                            <textarea type="textarea" name="description" id="description" class="form-control" placeholder="Description" rows="1000" cols="500" style="min-height: 200px" >${ book.description }</textarea>
		                                            <label for="description">Book Description</label>
		    
		                                        </div>
		    
		                                        <div class="form-floating mb-2">
		    
		                                            <select name="category" id="category" class="form-select" aria-label="Choose Category" >
		                                                <option disabled selected>Choose Category</option>
		                                                
		                                                <core:forEach items="${ categoryList }" var="category">
		                                                	
		                                                	<core:choose>
		                                                		<core:when  test="${ category.title == book.category }" >
		                                                			<option selected value="${ category.title }">${ category.title }</option>
		                                                		</core:when>
		                                                		<core:otherwise>
		                                                			<option value="${ category.title }">${ category.title }</option>
		                                                		</core:otherwise>
		                                                	</core:choose>
		                                                </core:forEach>
		                                                
		                                            </select>
		    
		                                            <label for="category">Category</label>
		    
		                                        </div>
		    
		                                        <div class="form-floating mb-2">
		    
		                                            <select name="publishYear" id="publishYear" class="form-select publishYearInputs">
		                                                <option selected disabled>Choose Publish Year</option>
		                                                <core:forEach begin="2000" end="2023" var="year">
		                                                	<core:choose>
		                                                		<core:when  test="${ book.publishYear == year }" >
		                                                			<option selected value="${ year }">${ year }</option>
		                                                		</core:when>
		                                                		<core:otherwise>
		                                                			<option value="${ year }">${ year }</option>
		                                                		</core:otherwise>
		                                                	</core:choose>
		                                                </core:forEach>
		                                            </select>
		                                            <label for="publishYear">Published at</label>
		    
		                                        </div>

                                                <div class="form-floating mb-2">
		    
		                                            <input type="text" name="link" id="link" class="form-control" placeholder="Download Link" value="${ book.link }" />
		                                            <label for="publisher">Download Link</label>
		    
		                                        </div>

												<input type="hidden" name="id" value="${book.id}" />
		
		                                        <div class="modal-footer">
		                                            <button type="submit" name="action" class="btn btn-dark ms-3" value="editBook" >Done</button>
		                                        </div>
		                                    </div>
		                                    
		                                </div>
		                                
		                                </form>
	                        			
	                        		</div>
	                        	
	                        	</div>
	                        
	                        </div>
                        
                        </core:forEach>
                        
                    </tbody>
    
                </table>

            </div>

        </div>

    </div>

    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js" integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.min.js" integrity="sha384-Rx+T1VzGupg4BHQYs2gCW9It+akI2MM/mndMCy36UVfodzcJcF0GGLxZIzObiEfa" crossorigin="anonymous"></script>
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script>
    
        const publishYear = document.querySelector("#publishYear");
        const publishYearInputs = document.querySelectorAll(".publishYearInputs");
        const uploadBtn = document.getElementById("upload");
        const profileImg = document.getElementById("profileImg");
        const image = document.getElementById("profile-pic");
        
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

        uploadBtn.addEventListener("click", function() {

            profileImg.click();

            profileImg.onchange = function() {

                image.src = URL.createObjectURL(profileImg.files[0]);

            }
        });
        
        
        
        function deleteMessage() {
        	
        	document.getElementById("categorySuccessMsg").textContent= "";
        }
        
        
        
        // console.log(optionElement);
    
    </script>

</body>
</html>