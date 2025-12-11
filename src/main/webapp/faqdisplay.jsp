<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<%@ page import="faqpackage.faqModel"%>
<%@ page import="java.util.*"%>
<%@ page import="faqpackage.faqcontroller"%>
<%@ page import="java.net.URLEncoder"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>FAQ Display</title>
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body style="background-color: #f8f9fa;">
	<div class="container mt-5 shadow p-4 bg-white rounded">
		<div class="d-flex justify-content-between align-items-center mb-4">
			<h2 class="text-primary fw-bold">Frequently Asked Questions</h2>
			<a href="faqinsert.jsp" class="btn btn-success btn-sm rounded-pill">+
				Add FAQ</a>
		</div>

		<input type="text" id="searchInput"
			class="form-control mb-4 shadow-sm rounded-pill px-3"
			placeholder="🔍 Search FAQs...">

		<div class="table-responsive">
			<table class="table table-bordered table-hover shadow-sm">
				<thead class="table-primary text-center">
					<tr>
						<th>ID</th>
						<th>Question</th>
						<th>Answer</th>
						<th>Category</th>
						<th>Published Date</th>
						<th>Actions</th>
					</tr>
				</thead>
				<tbody id="faqTableBody">
					<%
					List<faqModel> list = faqcontroller.getallfaq();
					for (faqModel faq : list) {
						String encodedQuestion = URLEncoder.encode(faq.getQuestion(), "UTF-8");
						String encodedAnswer = URLEncoder.encode(faq.getAnswer(), "UTF-8");
						String encodedCategory = URLEncoder.encode(faq.getCategory(), "UTF-8");
						String encodedDate = URLEncoder.encode(faq.getPublishedDate(), "UTF-8");
					%>
					<tr>
						<td><%=faq.getId()%></td>
						<td><%=faq.getQuestion()%></td>
						<td><%=faq.getAnswer()%></td>
						<td><%=faq.getCategory()%></td>
						<td><%=faq.getPublishedDate()%></td>
						<td class="text-center"><a
							href="faqupdate.jsp?id=<%=faq.getId()%>&question=<%=encodedQuestion%>&answer=<%=encodedAnswer%>&category=<%=encodedCategory%>&publishedDate=<%=encodedDate%>"
							class="btn btn-warning btn-sm me-1 rounded-pill">✏ Edit</a>

							<form action="FAQDeleteServlet" method="post"
								style="display: inline;" onsubmit="return confirmDelete(event);">
								<input type="hidden" name="id" value="<%=faq.getId()%>" />
								<button type="submit" class="btn btn-danger btn-sm rounded-pill">🗑
									Delete</button>
							</form></td>
					</tr>
					<%
					}
					%>
				</tbody>
			</table>
		</div>

		<div class="d-flex justify-content-center mt-4">
			<a href="display.jsp" class="btn btn-secondary btn-sm rounded-pill">⬅
				Back to Dashboard</a>
		</div>
	</div>

	<!-- SweetAlert Feedback Messages -->
	<c:choose>
		<c:when test="${param.msg == 'success'}">
			<script>
                Swal.fire({ icon: 'success', title: 'FAQ Inserted', text: 'FAQ added successfully!' });
            </script>
		</c:when>
		<c:when test="${param.msg == 'updated'}">
			<script>
                Swal.fire({ icon: 'success', title: 'FAQ Updated', text: 'Information updated successfully!' });
            </script>
		</c:when>
		<c:when test="${param.msg == 'deleted'}">
			<script>
                Swal.fire({ icon: 'success', title: 'FAQ Deleted', text: 'FAQ deleted successfully!' });
            </script>
		</c:when>
		<c:when test="${param.msg == 'updateerror'}">
			<script>
                Swal.fire({ icon: 'error', title: 'Update Failed', text: 'There was a problem updating the FAQ.' });
            </script>
		</c:when>
		<c:when test="${param.msg == 'deleteerror'}">
			<script>
                Swal.fire({ icon: 'error', title: 'Delete Failed', text: 'There was a problem deleting the FAQ.' });
            </script>
		</c:when>
	</c:choose>


	<script>
    function confirmDelete(event) {
        event.preventDefault();
        Swal.fire({
            title: 'Are you sure?',
            text: "Do you really want to delete this FAQ?",
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#d33',
            cancelButtonColor: '#3085d6',
            confirmButtonText: 'Yes, delete it!'
        }).then((result) => {
            if (result.isConfirmed) {
                event.target.submit();
            }
        });
        return false;
    }
    </script>

	<!-- FAQ Search Filter Script -->
	<script>
    let searchTimeout;
    function filterTable() {
        clearTimeout(searchTimeout);
        searchTimeout = setTimeout(() => {
            const input = document.getElementById("searchInput").value.toUpperCase();
            const tableBody = document.getElementById("faqTableBody");
            const rows = tableBody.getElementsByTagName("tr");
            let matchFound = false;

            for (let i = 0; i < rows.length; i++) {
                const cols = rows[i].getElementsByTagName("td");
                let rowHasMatch = false;

                for (let j = 0; j < cols.length - 1; j++) {
                    const txtValue = cols[j].textContent || cols[j].innerText;
                    if (txtValue.toUpperCase().indexOf(input) > -1) {
                        rowHasMatch = true;
                        break;
                    }
                }

                if (rowHasMatch) {
                    rows[i].style.display = "";
                    matchFound = true;
                } else {
                    rows[i].style.display = "none";
                }
            }

            if (!matchFound && input.length > 0) {
                Swal.fire({
                    icon: 'info',
                    title: 'No Match Found',
                    text: 'No FAQs match your search!'
                });
            }
        }, 300); 
    }

    document.getElementById("searchInput").addEventListener("input", filterTable);
    </script>
</body>
</html>