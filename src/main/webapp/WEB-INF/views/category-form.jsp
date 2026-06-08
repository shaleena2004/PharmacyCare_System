<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width,initial-scale=1.0">
  <title>${category.id == null ? 'New Category' : 'Edit Category'} • PharmaCare</title>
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
      max-width: 800px;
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
      background: linear-gradient(90deg, var(--primary-500), var(--primary-600));
    }

    .header-content {
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 2rem;
      flex-wrap: wrap;
    }

    .header-info h1 {
      font-size: 2rem;
      font-weight: 800;
      color: var(--gray-900);
      margin-bottom: 0.5rem;
      display: flex;
      align-items: center;
      gap: 0.75rem;
    }

    .header-subtitle {
      color: var(--gray-600);
      font-size: 1rem;
    }

    .form-container {
      background: white;
      border-radius: var(--radius-xl);
      padding: 2rem;
      box-shadow: var(--shadow-lg);
      border: 1px solid var(--gray-200);
    }

    .form-group {
      margin-bottom: 1.5rem;
    }

    .form-label {
      display: block;
      font-size: 0.875rem;
      font-weight: 600;
      color: var(--gray-700);
      margin-bottom: 0.5rem;
    }

    .form-label.required::after {
      content: ' *';
      color: var(--red-500);
    }

    .form-input, .form-select, .form-textarea {
      width: 100%;
      padding: 0.75rem 1rem;
      border: 2px solid var(--gray-300);
      border-radius: var(--radius-lg);
      font-size: 1rem;
      transition: all 0.3s ease;
      background: white;
    }

    .form-input:focus, .form-select:focus, .form-textarea:focus {
      outline: none;
      border-color: var(--primary-500);
      box-shadow: 0 0 0 3px rgb(79 70 229 / 0.1);
    }

    .form-textarea {
      min-height: 120px;
      resize: vertical;
    }

    .form-help {
      font-size: 0.75rem;
      color: var(--gray-500);
      margin-top: 0.25rem;
    }

    .form-error {
      font-size: 0.75rem;
      color: var(--red-500);
      margin-top: 0.25rem;
    }

    .form-actions {
      display: flex;
      gap: 1rem;
      justify-content: flex-end;
      margin-top: 2rem;
      padding-top: 2rem;
      border-top: 1px solid var(--gray-200);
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

    .btn-secondary {
      background: var(--gray-100);
      color: var(--gray-700);
      border: 1px solid var(--gray-300);
    }

    .btn-secondary:hover {
      background: var(--gray-200);
      transform: translateY(-2px);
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

    .form-row {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 1rem;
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

      .form-row {
        grid-template-columns: 1fr;
      }

      .form-actions {
        flex-direction: column;
      }
    }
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
            <i class="fas fa-${category.id == null ? 'plus' : 'edit'}"></i>
            ${category.id == null ? 'New Category' : 'Edit Category'}
          </h1>
          <p class="header-subtitle">
            ${category.id == null ? 'Create a new medicine category with disease and type information' : 'Update category information'}
          </p>
        </div>
      </div>
    </div>

    <div class="form-container">
      <form method="post" action="${pageContext.request.contextPath}/pharmacist/categories/${category.id == null ? 'create' : 'update/'}${category.id}">
        <div class="form-group">
          <label for="categoryName" class="form-label required">Category Name</label>
          <input type="text" id="categoryName" name="categoryName" class="form-input" 
                 value="${category.categoryName}" required maxlength="100">
          <div class="form-help">Enter a unique name for this category (2-100 characters)</div>
        </div>

        <div class="form-row">
          <div class="form-group">
            <label for="disease" class="form-label required">Disease</label>
            <input type="text" id="disease" name="disease" class="form-input" 
                   value="${category.disease}" required maxlength="100" 
                   list="diseaseOptions" autocomplete="off">
            <datalist id="diseaseOptions">
              <c:forEach var="disease" items="${allDiseases}">
                <option value="${disease}">
              </c:forEach>
            </datalist>
            <div class="form-help">Enter the disease this category treats</div>
          </div>

          <div class="form-group">
            <label for="medicineType" class="form-label required">Medicine Type</label>
            <input type="text" id="medicineType" name="medicineType" class="form-input" 
                   value="${category.medicineType}" required maxlength="50" 
                   list="typeOptions" autocomplete="off">
            <datalist id="typeOptions">
              <c:forEach var="type" items="${allMedicineTypes}">
                <option value="${type}">
              </c:forEach>
            </datalist>
            <div class="form-help">Enter the type of medicine (e.g., Tablet, Syrup)</div>
          </div>
        </div>

        <div class="form-group">
          <label for="description" class="form-label">Description</label>
          <textarea id="description" name="description" class="form-textarea" 
                    placeholder="Enter a detailed description of this category..." maxlength="500">${category.description}</textarea>
          <div class="form-help">Optional: Provide additional details about this category (max 500 characters)</div>
        </div>

        <div class="form-actions">
          <a href="${pageContext.request.contextPath}/pharmacist/categories" class="btn btn-secondary">
            <i class="fas fa-arrow-left"></i> Cancel
          </a>
          <button type="submit" class="btn btn-primary">
            <i class="fas fa-${category.id == null ? 'save' : 'check'}"></i>
            ${category.id == null ? 'Create Category' : 'Update Category'}
          </button>
        </div>
      </form>
    </div>
  </main>

  <script>
    document.addEventListener('DOMContentLoaded', function() {
      // Auto-resize textarea
      const textarea = document.getElementById('description');
      if (textarea) {
        textarea.addEventListener('input', function() {
          this.style.height = 'auto';
          this.style.height = this.scrollHeight + 'px';
        });
      }

      // Form validation
      const form = document.querySelector('form');
      if (form) {
        form.addEventListener('submit', function(e) {
          const categoryName = document.getElementById('categoryName').value.trim();
          const disease = document.getElementById('disease').value.trim();
          const medicineType = document.getElementById('medicineType').value.trim();

          if (!categoryName || categoryName.length < 2) {
            e.preventDefault();
            alert('Category name must be at least 2 characters long.');
            return;
          }

          if (!disease || disease.length < 2) {
            e.preventDefault();
            alert('Disease must be at least 2 characters long.');
            return;
          }

          if (!medicineType || medicineType.length < 2) {
            e.preventDefault();
            alert('Medicine type must be at least 2 characters long.');
            return;
          }
        });
      }

      // Character counters
      const inputs = document.querySelectorAll('input[maxlength], textarea[maxlength]');
      inputs.forEach(function(input) {
        const maxLength = input.getAttribute('maxlength');
        const helpText = input.parentNode.querySelector('.form-help');
        
        if (helpText && maxLength) {
          const counter = document.createElement('div');
          counter.className = 'form-help';
          counter.style.textAlign = 'right';
          counter.style.marginTop = '0.25rem';
          input.parentNode.appendChild(counter);

          function updateCounter() {
            const remaining = maxLength - input.value.length;
            counter.textContent = `${input.value.length}/${maxLength} characters`;
            counter.style.color = remaining < 20 ? 'var(--red-500)' : 'var(--gray-500)';
          }

          input.addEventListener('input', updateCounter);
          updateCounter();
        }
      });
    });
  </script>

</body>
</html>
