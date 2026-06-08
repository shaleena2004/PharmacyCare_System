<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width,initial-scale=1.0">
  <title>Category Management • PharmaCare</title>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

  <style>
    :root {
      --primary-500: #4f46e5;
      --primary-600: #4338ca;
      --primary-700: #3730a3;
      --primary-50: #eef2ff;
      --primary-100: #e0e7ff;

      --green-50: #f0fdf4;
      --green-100: #dcfce7;
      --green-500: #22c55e;
      --green-600: #16a34a;

      --blue-50: #eff6ff;
      --blue-100: #dbeafe;
      --blue-500: #3b82f6;
      --blue-600: #2563eb;

      --yellow-50: #fffbeb;
      --yellow-100: #fef3c7;
      --yellow-500: #f59e0b;
      --yellow-600: #d97706;

      --red-50: #fef2f2;
      --red-100: #fee2e2;
      --red-500: #ef4444;
      --red-600: #dc2626;

      --gray-50: #f9fafb;
      --gray-100: #f3f4f6;
      --gray-200: #e5e7eb;
      --gray-300: #d1d5db;
      --gray-400: #9ca3af;
      --gray-500: #6b7280;
      --gray-600: #4b5563;
      --gray-700: #374151;
      --gray-800: #1f2937;
      --gray-900: #111827;

      --shadow-sm: 0 1px 2px 0 rgb(0 0 0 / 0.05);
      --shadow-md: 0 4px 6px -1px rgb(0 0 0 / 0.1);
      --shadow-lg: 0 10px 15px -3px rgb(0 0 0 / 0.1);
      --shadow-xl: 0 20px 25px -5px rgb(0 0 0 / 0.1);

      --radius-sm: 6px;
      --radius-md: 8px;
      --radius-lg: 12px;
      --radius-xl: 16px;
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    body {
      font-family: 'Inter', system-ui, -apple-system, sans-serif;
      background: var(--gray-50);
      color: var(--gray-900);
      line-height: 1.6;
    }

    .header {
      background: white;
      border-bottom: 1px solid var(--gray-200);
      padding: 1rem 0;
      position: sticky;
      top: 0;
      z-index: 50;
      box-shadow: var(--shadow-sm);
    }

    .nav-container {
      max-width: 1400px;
      margin: 0 auto;
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 0 2rem;
    }

    .logo {
      font-size: 1.5rem;
      font-weight: 800;
      color: var(--primary-600);
      display: flex;
      align-items: center;
      gap: 0.5rem;
    }

    .nav-links {
      display: flex;
      gap: 2rem;
    }

    .nav-links a {
      color: var(--gray-600);
      text-decoration: none;
      font-weight: 500;
      padding: 0.75rem 1.25rem;
      border-radius: var(--radius-lg);
      transition: all 0.3s ease;
      display: flex;
      align-items: center;
      gap: 0.5rem;
    }

    .nav-links a:hover {
      background: var(--primary-50);
      color: var(--primary-600);
      transform: translateY(-2px);
    }

    .nav-links a.active {
      background: var(--primary-100);
      color: var(--primary-700);
      font-weight: 600;
    }

    .main-container {
      max-width: 1400px;
      margin: 0 auto;
      padding: 2rem;
    }

    .page-header {
      background: white;
      border-radius: var(--radius-xl);
      padding: 2rem;
      box-shadow: var(--shadow-lg);
      border: 1px solid var(--gray-200);
      margin-bottom: 2rem;
      position: relative;
      overflow: hidden;
    }

    .page-header::before {
      content: '';
      position: absolute;
      top: 0;
      left: 0;
      right: 0;
      height: 4px;
      background: linear-gradient(90deg, var(--primary-500), var(--blue-500));
    }

    .header-content {
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 2rem;
      flex-wrap: wrap;
    }

    .header-info h1 {
      font-size: 2.25rem;
      font-weight: 800;
      color: var(--gray-900);
      margin-bottom: 0.5rem;
      display: flex;
      align-items: center;
      gap: 0.75rem;
    }

    .header-subtitle {
      color: var(--gray-600);
      font-size: 1.125rem;
    }

    .header-actions {
      display: flex;
      gap: 1rem;
      align-items: center;
    }

    .stats-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
      gap: 1.5rem;
      margin-bottom: 2rem;
    }

    .stat-card {
      background: white;
      border-radius: var(--radius-xl);
      padding: 1.5rem;
      box-shadow: var(--shadow-md);
      border: 1px solid var(--gray-200);
      transition: all 0.3s ease;
    }

    .stat-card:hover {
      transform: translateY(-4px);
      box-shadow: var(--shadow-xl);
    }

    .stat-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 1rem;
    }

    .stat-title {
      font-size: 0.875rem;
      font-weight: 600;
      color: var(--gray-600);
      text-transform: uppercase;
      letter-spacing: 0.05em;
    }

    .stat-icon {
      width: 40px;
      height: 40px;
      border-radius: var(--radius-lg);
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.125rem;
      color: white;
    }

    .stat-icon.active { background: linear-gradient(135deg, var(--green-500), var(--green-600)); }
    .stat-icon.inactive { background: linear-gradient(135deg, var(--yellow-500), var(--yellow-600)); }
    .stat-icon.total { background: linear-gradient(135deg, var(--primary-500), var(--primary-600)); }

    .stat-value {
      font-size: 2rem;
      font-weight: 800;
      color: var(--gray-900);
    }

    .filters-section {
      background: white;
      border-radius: var(--radius-xl);
      padding: 1.5rem;
      box-shadow: var(--shadow-md);
      border: 1px solid var(--gray-200);
      margin-bottom: 2rem;
    }

    .filters-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 1.5rem;
    }

    .filters-title {
      font-size: 1.125rem;
      font-weight: 600;
      color: var(--gray-900);
      display: flex;
      align-items: center;
      gap: 0.5rem;
    }

    .filters-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
      gap: 1rem;
      align-items: end;
    }

    .filter-group {
      display: flex;
      flex-direction: column;
    }

    .filter-label {
      font-size: 0.875rem;
      font-weight: 500;
      color: var(--gray-700);
      margin-bottom: 0.5rem;
    }

    .filter-input, .filter-select {
      padding: 0.75rem 1rem;
      border: 2px solid var(--gray-300);
      border-radius: var(--radius-lg);
      font-size: 1rem;
      transition: all 0.3s ease;
      background: white;
    }

    .filter-input:focus, .filter-select:focus {
      outline: none;
      border-color: var(--primary-500);
      box-shadow: 0 0 0 3px rgb(79 70 229 / 0.1);
    }

    .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 0.5rem;
      padding: 0.75rem 1.5rem;
      border: none;
      border-radius: var(--radius-lg);
      font-weight: 600;
      font-size: 0.875rem;
      cursor: pointer;
      transition: all 0.3s ease;
      text-decoration: none;
      white-space: nowrap;
    }

    .btn-primary {
      background: linear-gradient(135deg, var(--primary-500), var(--primary-600));
      color: white;
      box-shadow: var(--shadow-sm);
    }

    .btn-primary:hover {
      background: linear-gradient(135deg, var(--primary-600), var(--primary-700));
      transform: translateY(-2px);
      box-shadow: var(--shadow-lg);
    }

    .btn-success {
      background: linear-gradient(135deg, var(--green-500), var(--green-600));
      color: white;
    }

    .btn-warning {
      background: linear-gradient(135deg, var(--yellow-500), var(--yellow-600));
      color: white;
    }

    .btn-danger {
      background: linear-gradient(135deg, var(--red-500), var(--red-600));
      color: white;
    }

    .btn-sm {
      padding: 0.5rem 1rem;
      font-size: 0.75rem;
    }

    .categories-container {
      background: white;
      border-radius: var(--radius-xl);
      box-shadow: var(--shadow-lg);
      border: 1px solid var(--gray-200);
      overflow: hidden;
    }

    .container-header {
      padding: 1.5rem 2rem;
      border-bottom: 1px solid var(--gray-200);
      background: var(--gray-50);
    }

    .container-title {
      font-size: 1.25rem;
      font-weight: 700;
      color: var(--gray-900);
      display: flex;
      align-items: center;
      gap: 0.5rem;
    }

    .categories-list {
      max-height: 800px;
      overflow-y: auto;
    }

    .category-item {
      padding: 1.5rem 2rem;
      border-bottom: 1px solid var(--gray-100);
      transition: all 0.3s ease;
      position: relative;
    }

    .category-item:hover {
      background: var(--gray-50);
    }

    .category-item:last-child {
      border-bottom: none;
    }

    .category-header {
      display: flex;
      justify-content: space-between;
      align-items: flex-start;
      margin-bottom: 1rem;
    }

    .category-info h3 {
      font-size: 1.25rem;
      font-weight: 700;
      color: var(--gray-900);
      margin-bottom: 0.5rem;
    }

    .category-meta {
      display: flex;
      gap: 2rem;
      font-size: 0.875rem;
      color: var(--gray-600);
    }

    .category-meta span {
      display: flex;
      align-items: center;
      gap: 0.5rem;
    }

    .status-badge {
      padding: 0.375rem 0.875rem;
      border-radius: 9999px;
      font-size: 0.75rem;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: 0.05em;
    }

    .status-active {
      background: var(--green-100);
      color: var(--green-600);
    }

    .status-inactive {
      background: var(--yellow-100);
      color: var(--yellow-600);
    }

    .category-description {
      margin-top: 1rem;
      padding: 1rem;
      background: var(--gray-50);
      border-radius: var(--radius-lg);
      font-size: 0.875rem;
      color: var(--gray-700);
      line-height: 1.6;
    }

    .category-actions {
      display: flex;
      gap: 0.5rem;
      margin-top: 1rem;
    }

    .empty-state {
      text-align: center;
      padding: 4rem 2rem;
      color: var(--gray-500);
    }

    .empty-icon {
      width: 80px;
      height: 80px;
      background: var(--gray-100);
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 2rem;
      color: var(--gray-400);
      margin: 0 auto 1.5rem;
    }

    .empty-title {
      font-size: 1.5rem;
      font-weight: 700;
      color: var(--gray-700);
      margin-bottom: 0.5rem;
    }

    .empty-message {
      font-size: 1rem;
      color: var(--gray-500);
      margin-bottom: 2rem;
    }

    .alert {
      padding: 1rem 1.5rem;
      border-radius: var(--radius-lg);
      margin-bottom: 1.5rem;
      display: flex;
      align-items: center;
      gap: 0.75rem;
      font-weight: 500;
      box-shadow: var(--shadow-sm);
    }

    .alert-success {
      background: var(--green-50);
      border: 1px solid var(--green-200);
      color: var(--green-800);
    }

    .alert-error {
      background: var(--red-50);
      border: 1px solid var(--red-200);
      color: var(--red-800);
    }

    @media (max-width: 768px) {
      .main-container {
        padding: 1rem;
      }

      .nav-container {
        padding: 0 1rem;
        flex-direction: column;
        gap: 1rem;
      }

      .nav-links {
        flex-wrap: wrap;
        justify-content: center;
      }

      .stats-grid {
        grid-template-columns: 1fr;
      }

      .filters-grid {
        grid-template-columns: 1fr;
      }

      .category-header {
        flex-direction: column;
        align-items: flex-start;
        gap: 1rem;
      }

      .category-meta {
        flex-direction: column;
        gap: 0.5rem;
      }

      .category-actions {
        flex-wrap: wrap;
      }
    }

    /* Delete Modal */
    .delete-modal{display:none;position:fixed;top:0;left:0;width:100%;height:100%;background:rgba(0,0,0,0.5);backdrop-filter:blur(4px);z-index:9999;}
    .delete-modal.active{display:flex;align-items:center;justify-content:center;animation:fadeIn 0.3s ease;}
    .modal-content{background:white;border-radius:20px;padding:2.5rem;max-width:480px;width:90%;box-shadow:0 25px 50px -12px rgba(0,0,0,0.25);animation:slideUp 0.3s ease;}
    @keyframes fadeIn{from{opacity:0}to{opacity:1}}
    @keyframes slideUp{from{transform:translateY(30px);opacity:0}to{transform:translateY(0);opacity:1}}
    .modal-icon{width:64px;height:64px;margin:0 auto 1.5rem;background:linear-gradient(135deg,#fee2e2,#fecaca);border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:2rem;color:#dc2626;}
    .modal-title{font-size:1.5rem;font-weight:700;margin-bottom:0.75rem;text-align:center;}
    .modal-message{color:#4b5563;text-align:center;margin-bottom:2rem;line-height:1.6;}
    .modal-actions{display:flex;gap:1rem;}
    .modal-btn{flex:1;padding:0.875rem 1.5rem;border:none;border-radius:12px;font-weight:600;font-size:1rem;cursor:pointer;transition:all 0.3s ease;}
    .modal-btn-cancel{background:white;color:#4b5563;border:2px solid #d1d5db;}
    .modal-btn-cancel:hover{background:#f3f4f6;}
    .modal-btn-delete{background:linear-gradient(135deg,#ef4444,#dc2626);color:white;box-shadow:0 4px 12px rgba(239,68,68,0.3);}
    .modal-btn-delete:hover{transform:translateY(-2px);box-shadow:0 8px 20px rgba(239,68,68,0.4);}
  </style>
</head>
<body>

  <header class="header">
    <div class="nav-container">
      <div class="logo">
        <i class="fas fa-pills"></i>
        PharmaCare
      </div>
      <nav class="nav-links">
        <a href="${pageContext.request.contextPath}/pharmacist/dashboard">
          <i class="fas fa-home"></i> Dashboard
        </a>
        <a href="${pageContext.request.contextPath}/pharmacist/medicine-inventory">
          <i class="fas fa-warehouse"></i> Medicine Inventory
        </a>
        <a href="${pageContext.request.contextPath}/pharmacist/categories" class="active">
          <i class="fas fa-tags"></i> Category Management
        </a>
        <a href="${pageContext.request.contextPath}/pharmacist/prescriptions">
          <i class="fas fa-list-alt"></i> Prescriptions
        </a>
        <a href="${pageContext.request.contextPath}/logout">
          <i class="fas fa-sign-out-alt"></i> Logout
        </a>
      </nav>
    </div>
  </header>

  <main class="main-container">
    <!-- Success/Error Messages -->
    <c:if test="${not empty success}">
      <div class="alert alert-success">
        <i class="fas fa-check-circle"></i>
        <span>${success}</span>
      </div>
    </c:if>

    <c:if test="${not empty error}">
      <div class="alert alert-error">
        <i class="fas fa-exclamation-circle"></i>
        <span>${error}</span>
      </div>
    </c:if>

    <div class="page-header">
      <div class="header-content">
        <div class="header-info">
          <h1>
            <i class="fas fa-tags"></i>
            Category Management
          </h1>
          <p class="header-subtitle">Manage medicine categories, diseases, and types</p>
        </div>
        <div class="header-actions">
          <a href="${pageContext.request.contextPath}/pharmacist/categories/new" class="btn btn-primary">
            <i class="fas fa-plus"></i> New Category
          </a>
        </div>
      </div>
    </div>

    <div class="stats-grid">
      <div class="stat-card">
        <div class="stat-header">
          <div class="stat-title">Active Categories</div>
          <div class="stat-icon active">
            <i class="fas fa-check-circle"></i>
          </div>
        </div>
        <div class="stat-value">${activeCount}</div>
      </div>

      <div class="stat-card">
        <div class="stat-header">
          <div class="stat-title">Inactive Categories</div>
          <div class="stat-icon inactive">
            <i class="fas fa-pause-circle"></i>
          </div>
        </div>
        <div class="stat-value">${inactiveCount}</div>
      </div>

      <div class="stat-card">
        <div class="stat-header">
          <div class="stat-title">Total Categories</div>
          <div class="stat-icon total">
            <i class="fas fa-tags"></i>
          </div>
        </div>
        <div class="stat-value">${activeCount + inactiveCount}</div>
      </div>
    </div>

    <div class="filters-section">
      <div class="filters-header">
        <h2 class="filters-title">
          <i class="fas fa-filter"></i>
          Filter & Search
        </h2>
      </div>
      <form class="filters-grid" method="get">
        <div class="filter-group">
          <label class="filter-label">Search</label>
          <input type="text" name="search" class="filter-input"
                 placeholder="Category name, disease, or type..."
                 value="${param.search}">
        </div>
        <div class="filter-group">
          <label class="filter-label">Disease</label>
          <select name="disease" class="filter-select">
            <option value="">All Diseases</option>
            <c:forEach var="disease" items="${allDiseases}">
              <option value="${disease}" ${param.disease == disease ? 'selected' : ''}>${disease}</option>
            </c:forEach>
          </select>
        </div>
        <div class="filter-group">
          <label class="filter-label">Medicine Type</label>
          <select name="medicineType" class="filter-select">
            <option value="">All Types</option>
            <c:forEach var="type" items="${allMedicineTypes}">
              <option value="${type}" ${param.medicineType == type ? 'selected' : ''}>${type}</option>
            </c:forEach>
          </select>
        </div>
        <div class="filter-group">
          <label class="filter-label">Status</label>
          <select name="status" class="filter-select">
            <option value="">All Status</option>
            <option value="active" ${param.status == 'active' ? 'selected' : ''}>Active</option>
            <option value="inactive" ${param.status == 'inactive' ? 'selected' : ''}>Inactive</option>
          </select>
        </div>
        <div class="filter-group" style="align-self: end;">
          <button type="submit" class="btn btn-primary">
            <i class="fas fa-search"></i> Search
          </button>
        </div>
      </form>
    </div>

    <div class="categories-container">
      <div class="container-header">
        <h2 class="container-title">
          <i class="fas fa-list"></i>
          Categories
        </h2>
      </div>

      <c:choose>
        <c:when test="${empty categories}">
          <div class="empty-state">
            <div class="empty-icon">
              <i class="fas fa-tags"></i>
            </div>
            <h3 class="empty-title">No Categories Found</h3>
            <p class="empty-message">
              No categories match your current filters. Try adjusting your search criteria or create a new category.
            </p>
            <a href="${pageContext.request.contextPath}/pharmacist/categories/new" class="btn btn-primary">
              <i class="fas fa-plus"></i> Create First Category
            </a>
          </div>
        </c:when>
        <c:otherwise>
          <div class="categories-list">
            <c:forEach var="category" items="${categories}">
              <div class="category-item">
                <div class="category-header">
                  <div class="category-info">
                    <h3>${category.categoryName}</h3>
                    <div class="category-meta">
                      <span>
                        <i class="fas fa-disease"></i>
                        <strong>Disease:</strong> ${category.disease}
                      </span>
                      <span>
                        <i class="fas fa-pills"></i>
                        <strong>Type:</strong> ${category.medicineType}
                      </span>
                      <span>
                        <i class="fas fa-calendar"></i>
                        <strong>Created:</strong> ${category.formattedCreatedDate}
                      </span>
                    </div>
                  </div>
                  <div class="status-badge status-${category.isActive ? 'active' : 'inactive'}">
                    ${category.isActive ? 'Active' : 'Inactive'}
                  </div>
                </div>

                <c:if test="${not empty category.description}">
                  <div class="category-description">
                    <strong>Description:</strong> ${category.description}
                  </div>
                </c:if>

                <div class="category-actions">
                  <a href="${pageContext.request.contextPath}/pharmacist/categories/edit/${category.id}" class="btn btn-primary btn-sm">
                    <i class="fas fa-edit"></i> Edit
                  </a>
                  
                  <c:choose>
                    <c:when test="${category.isActive}">
                      <form method="post" action="${pageContext.request.contextPath}/pharmacist/categories/deactivate/${category.id}" style="display: inline;">
                        <button type="submit" class="btn btn-warning btn-sm">
                          <i class="fas fa-pause"></i> Deactivate
                        </button>
                      </form>
                    </c:when>
                    <c:otherwise>
                      <form method="post" action="${pageContext.request.contextPath}/pharmacist/categories/activate/${category.id}" style="display: inline;">
                        <button type="submit" class="btn btn-success btn-sm">
                          <i class="fas fa-play"></i> Activate
                        </button>
                      </form>
                    </c:otherwise>
                  </c:choose>

                  <form method="post" action="${pageContext.request.contextPath}/pharmacist/categories/delete/${category.id}" 
                        style="display: inline;" 
                        id="deleteForm-${category.id}">
                    <button type="button" class="btn btn-danger btn-sm" onclick="showDeleteModal(${category.id}, '${category.categoryName}')">
                      <i class="fas fa-trash"></i> Delete
                    </button>
                  </form>
                </div>
              </div>
            </c:forEach>
          </div>
        </c:otherwise>
      </c:choose>
    </div>
  </main>

  <script>
    document.querySelectorAll('.filter-select').forEach(function(select) {
      select.addEventListener('change', function() {
        this.form.submit();
      });
    });

    document.addEventListener('DOMContentLoaded', function() {
      var cards = document.querySelectorAll('.category-item, .stat-card');
      var observer = new IntersectionObserver(function(entries) {
        entries.forEach(function(entry) {
          if (entry.isIntersecting) {
            entry.target.style.opacity = '1';
            entry.target.style.transform = 'translateY(0)';
          }
        });
      }, { threshold: 0.1 });

      cards.forEach(function(card) {
        card.style.opacity = '0';
        card.style.transform = 'translateY(20px)';
        card.style.transition = 'all 0.6s ease';
        observer.observe(card);
      });
    });

    var searchInput = document.querySelector('input[name="search"]');
    var searchTimeout;

    if (searchInput) {
      searchInput.addEventListener('input', function() {
        clearTimeout(searchTimeout);
        var self = this;
        searchTimeout = setTimeout(function() {
          if (self.value.length > 2 || self.value.length === 0) {
            self.form.submit();
          }
        }, 500);
      });
    }

    // Delete Modal
    let currentDeleteForm=null;
    function showDeleteModal(id,name){
      currentDeleteForm=document.getElementById('deleteForm-'+id);
      document.getElementById('deleteCategoryName').textContent=name;
      document.getElementById('deleteModal').classList.add('active');
      document.body.style.overflow='hidden';
    }
    function closeDeleteModal(){
      document.getElementById('deleteModal').classList.remove('active');
      document.body.style.overflow='auto';
      currentDeleteForm=null;
    }
    function confirmDelete(){
      if(currentDeleteForm){currentDeleteForm.submit();}
    }
    document.addEventListener('click',function(e){
      if(e.target.classList.contains('delete-modal')){closeDeleteModal();}
    });
    document.addEventListener('keydown',function(e){
      if(e.key==='Escape'){closeDeleteModal();}
    });
  </script>

  <!-- Delete Modal -->
  <div id="deleteModal" class="delete-modal">
    <div class="modal-content">
      <div class="modal-icon"><i class="fas fa-exclamation-triangle"></i></div>
      <h2 class="modal-title">Delete Category?</h2>
      <p class="modal-message">
        Are you sure you want to delete category "<strong id="deleteCategoryName"></strong>"?
        <br><br>
        <span style="color:#dc2626;font-weight:600;">This action cannot be undone!</span>
      </p>
      <div class="modal-actions">
        <button type="button" class="modal-btn modal-btn-cancel" onclick="closeDeleteModal()">
          <i class="fas fa-times"></i> Cancel
        </button>
        <button type="button" class="modal-btn modal-btn-delete" onclick="confirmDelete()">
          <i class="fas fa-trash"></i> Delete Category
        </button>
      </div>
    </div>
  </div>

</body>
</html>
