<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width,initial-scale=1.0">
  <title>Medicine Details • PharmaCare</title>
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
      max-width: 1200px;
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

    .medicine-details-container {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 2rem;
      margin-bottom: 2rem;
    }

    .medicine-info-card {
      background: white;
      border-radius: var(--radius-xl);
      padding: 2rem;
      box-shadow: var(--shadow-lg);
      border: 1px solid var(--gray-200);
    }

    .medicine-header {
      display: flex;
      align-items: center;
      gap: 1.5rem;
      margin-bottom: 2rem;
      padding-bottom: 1.5rem;
      border-bottom: 1px solid var(--gray-200);
    }

    .medicine-icon {
      width: 80px;
      height: 80px;
      background: linear-gradient(135deg, var(--primary-500), var(--primary-600));
      border-radius: var(--radius-xl);
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 2rem;
      color: white;
      box-shadow: var(--shadow-md);
    }

    .medicine-basic-info h2 {
      font-size: 1.875rem;
      font-weight: 800;
      color: var(--gray-900);
      margin-bottom: 0.5rem;
    }

    .medicine-company {
      font-size: 1.125rem;
      color: var(--gray-600);
      margin-bottom: 0.5rem;
    }

    .medicine-type {
      display: inline-block;
      padding: 0.375rem 0.875rem;
      background: var(--primary-100);
      color: var(--primary-700);
      border-radius: 9999px;
      font-size: 0.875rem;
      font-weight: 600;
    }

    .info-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 1.5rem;
    }

    .info-item {
      display: flex;
      flex-direction: column;
    }

    .info-label {
      font-size: 0.875rem;
      font-weight: 600;
      color: var(--gray-500);
      text-transform: uppercase;
      letter-spacing: 0.05em;
      margin-bottom: 0.5rem;
    }

    .info-value {
      font-size: 1.125rem;
      font-weight: 600;
      color: var(--gray-900);
    }

    .price-value {
      color: var(--primary-600);
      font-size: 1.5rem;
      font-weight: 800;
    }

    .stock-status {
      display: inline-flex;
      align-items: center;
      gap: 0.5rem;
      padding: 0.5rem 1rem;
      border-radius: 9999px;
      font-weight: 600;
      font-size: 0.875rem;
    }

    .stock-high {
      background: var(--green-100);
      color: var(--green-600);
    }

    .stock-medium {
      background: var(--yellow-100);
      color: var(--yellow-600);
    }

    .stock-low {
      background: var(--red-100);
      color: var(--red-600);
    }

    .stock-out {
      background: var(--gray-100);
      color: var(--gray-600);
    }

    .category-info-card {
      background: white;
      border-radius: var(--radius-xl);
      padding: 2rem;
      box-shadow: var(--shadow-lg);
      border: 1px solid var(--gray-200);
    }

    .category-header {
      display: flex;
      align-items: center;
      gap: 1rem;
      margin-bottom: 1.5rem;
    }

    .category-icon {
      width: 48px;
      height: 48px;
      background: var(--primary-100);
      border-radius: var(--radius-lg);
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.25rem;
      color: var(--primary-600);
    }

    .category-title {
      font-size: 1.25rem;
      font-weight: 700;
      color: var(--gray-900);
    }

    .category-details {
      background: var(--gray-50);
      border-radius: var(--radius-lg);
      padding: 1.5rem;
    }

    .category-item {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 0.75rem 0;
      border-bottom: 1px solid var(--gray-200);
    }

    .category-item:last-child {
      border-bottom: none;
    }

    .category-item-label {
      font-weight: 600;
      color: var(--gray-700);
    }

    .category-item-value {
      color: var(--gray-900);
    }

    .actions-section {
      background: white;
      border-radius: var(--radius-xl);
      padding: 2rem;
      box-shadow: var(--shadow-lg);
      border: 1px solid var(--gray-200);
    }

    .actions-title {
      font-size: 1.25rem;
      font-weight: 700;
      color: var(--gray-900);
      margin-bottom: 1.5rem;
      display: flex;
      align-items: center;
      gap: 0.75rem;
    }

    .actions-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
      gap: 1rem;
    }

    .action-btn {
      display: flex;
      align-items: center;
      gap: 0.75rem;
      padding: 1rem 1.5rem;
      border: 2px solid var(--gray-200);
      border-radius: var(--radius-lg);
      text-decoration: none;
      color: var(--gray-700);
      font-weight: 600;
      transition: all 0.3s ease;
      background: white;
    }

    .action-btn:hover {
      border-color: var(--primary-300);
      background: var(--primary-50);
      color: var(--primary-600);
      transform: translateY(-2px);
      box-shadow: var(--shadow-md);
    }

    .action-btn.primary {
      background: linear-gradient(135deg, var(--primary-500), var(--primary-600));
      border-color: var(--primary-600);
      color: white;
    }

    .action-btn.primary:hover {
      background: linear-gradient(135deg, var(--primary-600), var(--primary-700));
      border-color: var(--primary-700);
    }

    .action-btn.warning {
      background: linear-gradient(135deg, var(--yellow-500), var(--yellow-600));
      border-color: var(--yellow-600);
      color: white;
    }

    .action-btn.warning:hover {
      background: linear-gradient(135deg, var(--yellow-600), var(--yellow-700));
      border-color: var(--yellow-700);
    }

    .action-btn.danger {
      background: linear-gradient(135deg, var(--red-500), var(--red-600));
      border-color: var(--red-600);
      color: white;
    }

    .action-btn.danger:hover {
      background: linear-gradient(135deg, var(--red-600), var(--red-700));
      border-color: var(--red-700);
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

      .medicine-details-container {
        grid-template-columns: 1fr;
      }

      .info-grid {
        grid-template-columns: 1fr;
      }

      .actions-grid {
        grid-template-columns: 1fr;
      }

      .header-content {
        flex-direction: column;
        align-items: flex-start;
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
        <a href="${pageContext.request.contextPath}/pharmacist/categories">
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
            <i class="fas fa-pills"></i>
            Medicine Details
          </h1>
          <p class="header-subtitle">Complete information about ${medicine.name}</p>
        </div>
        <div class="header-actions">
          <a href="${pageContext.request.contextPath}/pharmacist/medicine-inventory" class="btn btn-secondary">
            <i class="fas fa-arrow-left"></i> Back to Inventory
          </a>
        </div>
      </div>
    </div>

    <div class="medicine-details-container">
      <!-- Medicine Information -->
      <div class="medicine-info-card">
        <div class="medicine-header">
          <div class="medicine-icon">
            <i class="fas fa-${medicine.type == 'Tablet' ? 'pills' :
                             medicine.type == 'Syrup' ? 'flask' :
                             medicine.type == 'Injection' ? 'syringe' :
                             medicine.type == 'Capsule' ? 'capsules' :
                             medicine.type == 'Cream' ? 'hand-holding-medical' :
                             medicine.type == 'Drops' ? 'eye-dropper' : 'pills'}"></i>
          </div>
          <div class="medicine-basic-info">
            <h2>${medicine.name}</h2>
            <div class="medicine-company">${medicine.company}</div>
            <span class="medicine-type">${medicine.type}</span>
          </div>
        </div>

        <div class="info-grid">
          <div class="info-item">
            <div class="info-label">Medicine ID</div>
            <div class="info-value">#${medicine.id}</div>
          </div>

          <div class="info-item">
            <div class="info-label">Price</div>
            <div class="info-value price-value">Rs. ${medicine.price}</div>
          </div>

          <div class="info-item">
            <div class="info-label">Current Stock</div>
            <div class="info-value">
              <c:choose>
                <c:when test="${medicine.quantity > medicine.minimumStock * 2}">
                  <span class="stock-status stock-high">
                    <i class="fas fa-check-circle"></i>
                    High Stock (${medicine.quantity} units)
                  </span>
                </c:when>
                <c:when test="${medicine.quantity > medicine.minimumStock}">
                  <span class="stock-status stock-medium">
                    <i class="fas fa-exclamation-triangle"></i>
                    Medium Stock (${medicine.quantity} units)
                  </span>
                </c:when>
                <c:when test="${medicine.quantity > 0}">
                  <span class="stock-status stock-low">
                    <i class="fas fa-exclamation-circle"></i>
                    Low Stock (${medicine.quantity} units)
                  </span>
                </c:when>
                <c:otherwise>
                  <span class="stock-status stock-out">
                    <i class="fas fa-times-circle"></i>
                    Out of Stock
                  </span>
                </c:otherwise>
              </c:choose>
            </div>
          </div>

          <div class="info-item">
            <div class="info-label">Minimum Stock</div>
            <div class="info-value">${medicine.minimumStock} units</div>
          </div>

          <div class="info-item">
            <div class="info-label">Expiry Date</div>
            <div class="info-value">
              <c:choose>
                <c:when test="${not empty medicine.expiryDate}">
                  ${medicine.expiryDate}
                </c:when>
                <c:otherwise>
                  Not specified
                </c:otherwise>
              </c:choose>
            </div>
          </div>

          <div class="info-item">
            <div class="info-label">Category</div>
            <div class="info-value">
              <c:choose>
                <c:when test="${not empty medicine.category}">
                  <span class="medicine-type">${medicine.category}</span>
                </c:when>
                <c:otherwise>
                  <span style="color: var(--gray-500);">Uncategorized</span>
                </c:otherwise>
              </c:choose>
            </div>
          </div>
        </div>
      </div>

      <!-- Category Information -->
      <div class="category-info-card">
        <div class="category-header">
          <div class="category-icon">
            <i class="fas fa-tags"></i>
          </div>
          <div class="category-title">Category Information</div>
        </div>

        <div class="category-details">
          <div class="category-item">
            <div class="category-item-label">Category Name</div>
            <div class="category-item-value">
              <c:choose>
                <c:when test="${not empty medicine.category}">
                  ${medicine.category}
                </c:when>
                <c:otherwise>
                  <span style="color: var(--gray-500);">Not assigned</span>
                </c:otherwise>
              </c:choose>
            </div>
          </div>

          <div class="category-item">
            <div class="category-item-label">Medicine Type</div>
            <div class="category-item-value">${medicine.type}</div>
          </div>

          <div class="category-item">
            <div class="category-item-label">Company</div>
            <div class="category-item-value">${medicine.company}</div>
          </div>

          <div class="category-item">
            <div class="category-item-label">Stock Status</div>
            <div class="category-item-value">
              <c:choose>
                <c:when test="${medicine.quantity > medicine.minimumStock * 2}">
                  <span style="color: var(--green-600); font-weight: 600;">Well Stocked</span>
                </c:when>
                <c:when test="${medicine.quantity > medicine.minimumStock}">
                  <span style="color: var(--yellow-600); font-weight: 600;">Adequate Stock</span>
                </c:when>
                <c:when test="${medicine.quantity > 0}">
                  <span style="color: var(--red-600); font-weight: 600;">Low Stock</span>
                </c:when>
                <c:otherwise>
                  <span style="color: var(--gray-600); font-weight: 600;">Out of Stock</span>
                </c:otherwise>
              </c:choose>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Actions Section -->
    <div class="actions-section">
      <h3 class="actions-title">
        <i class="fas fa-tools"></i>
        Available Actions
      </h3>

      <div class="actions-grid">
        <a href="${pageContext.request.contextPath}/pharmacist/medicine-inventory/update-category/${medicine.id}" 
           class="action-btn primary">
          <i class="fas fa-edit"></i>
          <div>
            <div style="font-weight: 700;">Update Category</div>
            <div style="font-size: 0.875rem; opacity: 0.8;">Change medicine category</div>
          </div>
        </a>

        <a href="${pageContext.request.contextPath}/pharmacist/medicine-inventory" 
           class="action-btn">
          <i class="fas fa-warehouse"></i>
          <div>
            <div style="font-weight: 700;">Back to Inventory</div>
            <div style="font-size: 0.875rem; opacity: 0.8;">Return to medicine list</div>
          </div>
        </a>

        <a href="${pageContext.request.contextPath}/pharmacist/categories" 
           class="action-btn">
          <i class="fas fa-tags"></i>
          <div>
            <div style="font-weight: 700;">Manage Categories</div>
            <div style="font-size: 0.875rem; opacity: 0.8;">Create or edit categories</div>
          </div>
        </a>

        <a href="${pageContext.request.contextPath}/pharmacist/new-prescription" 
           class="action-btn">
          <i class="fas fa-prescription-bottle-medical"></i>
          <div>
            <div style="font-weight: 700;">Create Prescription</div>
            <div style="font-size: 0.875rem; opacity: 0.8;">Use this medicine in prescription</div>
          </div>
        </a>
      </div>
    </div>
  </main>

  <script>
    document.addEventListener('DOMContentLoaded', function() {
      // Auto-hide alerts
      const alerts = document.querySelectorAll('.alert');
      alerts.forEach(function(alert) {
        setTimeout(function() {
          alert.style.opacity = '0';
          alert.style.transform = 'translateY(-10px)';
          setTimeout(function() {
            alert.remove();
          }, 300);
        }, 5000);
      });

      // Add smooth animations
      const cards = document.querySelectorAll('.medicine-info-card, .category-info-card, .actions-section');
      cards.forEach(function(card, index) {
        card.style.opacity = '0';
        card.style.transform = 'translateY(20px)';
        card.style.transition = 'all 0.6s ease';
        
        setTimeout(function() {
          card.style.opacity = '1';
          card.style.transform = 'translateY(0)';
        }, index * 100);
      });
    });
  </script>

</body>
</html>
