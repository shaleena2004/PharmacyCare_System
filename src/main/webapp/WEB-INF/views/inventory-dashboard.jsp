<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Inventory Dashboard | PharmaCare Management</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            /* Modern Vibrant Palette */
            --primary-dark: #1e40af;
            --primary-medium: #3b82f6;
            --primary-light: #dbeafe;
            --primary-gradient: linear-gradient(135deg, #3b82f6, #1e40af);

            --secondary-dark: #059669;
            --secondary-medium: #10b981;
            --secondary-light: #d1fae5;

            --background-main: #f8fafc;
            --background-card: #ffffff;
            --background-subtle: #f1f5f9;

            --text-primary: #1e293b;
            --text-secondary: #475569;
            --text-muted: #94a3b8;

            --border-light: #e2e8f0;
            --border-medium: #cbd5e0;
            --border-dark: #94a3b8;

            --accent-blue: #3b82f6;
            --accent-teal: #14b8a6;
            --accent-amber: #f59e0b;
            --accent-red: #ef4444;
            --accent-purple: #8b5cf6;
            --accent-green: #10b981;

            --success-bg: #d1fae5;
            --success-text: #065f46;
            --success-border: #6ee7b7;

            --warning-bg: #fef3c7;
            --warning-text: #92400e;
            --warning-border: #fcd34d;

            --danger-bg: #fee2e2;
            --danger-text: #991b1b;
            --danger-border: #fca5a5;

            --info-bg: #dbeafe;
            --info-text: #1e40af;
            --info-border: #93c5fd;

            --shadow-subtle: 0 1px 3px rgba(0, 0, 0, 0.05);
            --shadow-card: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            --shadow-elevated: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
            --shadow-xl: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
            --shadow-focus: 0 0 0 3px rgba(59, 130, 246, 0.15);

            --radius-sm: 6px;
            --radius-md: 10px;
            --radius-lg: 14px;
            --radius-xl: 18px;
            --radius-2xl: 24px;

            --transition-fast: 0.15s cubic-bezier(0.4, 0, 0.2, 1);
            --transition-smooth: 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        /* Delete Confirmation Modal */
        .delete-modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            backdrop-filter: blur(4px);
            z-index: 9999;
            animation: fadeIn 0.3s ease;
        }

        .delete-modal.active {
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .modal-content {
            background: white;
            border-radius: var(--radius-2xl);
            padding: 2.5rem;
            max-width: 480px;
            width: 90%;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
            animation: slideUp 0.3s ease;
            position: relative;
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        @keyframes slideUp {
            from {
                transform: translateY(30px);
                opacity: 0;
            }
            to {
                transform: translateY(0);
                opacity: 1;
            }
        }

        .modal-icon {
            width: 64px;
            height: 64px;
            margin: 0 auto 1.5rem;
            background: linear-gradient(135deg, #fee2e2, #fecaca);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            color: #dc2626;
        }

        .modal-title {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--text-primary);
            margin-bottom: 0.75rem;
            text-align: center;
        }

        .modal-message {
            color: var(--text-secondary);
            text-align: center;
            margin-bottom: 2rem;
            line-height: 1.6;
        }

        .modal-actions {
            display: flex;
            gap: 1rem;
        }

        .modal-btn {
            flex: 1;
            padding: 0.875rem 1.5rem;
            border: none;
            border-radius: var(--radius-lg);
            font-weight: 600;
            font-size: 1rem;
            cursor: pointer;
            transition: var(--transition-smooth);
        }

        .modal-btn-cancel {
            background: white;
            color: var(--text-secondary);
            border: 2px solid var(--border-medium);
        }

        .modal-btn-cancel:hover {
            background: var(--background-subtle);
            border-color: var(--border-dark);
        }

        .modal-btn-delete {
            background: linear-gradient(135deg, #ef4444, #dc2626);
            color: white;
            box-shadow: 0 4px 12px rgba(239, 68, 68, 0.3);
        }

        .modal-btn-delete:hover {
            background: linear-gradient(135deg, #dc2626, #b91c1c);
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(239, 68, 68, 0.4);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
            background-color: var(--background-main);
            color: var(--text-primary);
            line-height: 1.6;
            font-weight: 400;
        }

        /* Header Navigation */
        .navbar {
            background: var(--primary-gradient);
            padding: 1.25rem 0;
            position: sticky;
            top: 0;
            z-index: 100;
            box-shadow: var(--shadow-elevated);
        }

        .navbar-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .nav-brand {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            font-size: 1.35rem;
            font-weight: 700;
            color: white;
            text-decoration: none;
        }

        .nav-brand i {
            font-size: 1.75rem;
            color: white;
            background: rgba(255, 255, 255, 0.2);
            width: 48px;
            height: 48px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: var(--radius-lg);
        }

        .nav-links {
            display: flex;
            gap: 0.5rem;
        }

        .nav-link {
            padding: 0.75rem 1.25rem;
            color: rgba(255, 255, 255, 0.9);
            text-decoration: none;
            border-radius: var(--radius-lg);
            font-weight: 500;
            font-size: 0.9375rem;
            transition: var(--transition-smooth);
            display: flex;
            align-items: center;
            gap: 0.5rem;
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .nav-link:hover {
            background: rgba(255, 255, 255, 0.25);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .nav-link.active {
            background: white;
            color: var(--primary-medium);
            font-weight: 600;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
        }

        /* Main Container */
        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 2rem;
        }

        /* Page Header */
        .page-header {
            background: white;
            border-radius: var(--radius-2xl);
            padding: 2.5rem;
            margin-bottom: 2rem;
            box-shadow: var(--shadow-xl);
            position: relative;
            overflow: hidden;
            border: 2px solid var(--border-light);
        }

        .page-header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 5px;
            background: linear-gradient(90deg, var(--accent-blue), var(--accent-teal), var(--accent-purple));
        }

        .page-title {
            font-size: 2.25rem;
            font-weight: 800;
            color: var(--text-primary);
            margin-bottom: 0.5rem;
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .page-title i {
            background: var(--primary-gradient);
            color: white;
            width: 56px;
            height: 56px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: var(--radius-xl);
            box-shadow: 0 8px 16px rgba(59, 130, 246, 0.3);
        }

        .page-title i {
            color: var(--secondary-medium);
        }

        .page-description {
            color: var(--text-secondary);
            font-size: 1rem;
            line-height: 1.5;
        }

        /* Alert Messages */
        .alert {
            padding: 1rem 1.5rem;
            border-radius: var(--radius-lg);
            margin-bottom: 2rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
            font-weight: 500;
        }

        .alert.success {
            background: #d4edda;
            border: 1px solid #c3e6cb;
            color: #155724;
        }

        .alert.error {
            background: #f8d7da;
            border: 1px solid #f5c6cb;
            color: #721c24;
        }

        /* Statistics Grid */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        .stat-card {
            background: white;
            border: 2px solid var(--border-light);
            border-radius: var(--radius-xl);
            padding: 1.75rem;
            box-shadow: var(--shadow-card);
            transition: var(--transition-smooth);
            position: relative;
            overflow: hidden;
        }

        .stat-card::before {
            content: '';
            position: absolute;
            left: 0;
            top: 0;
            bottom: 0;
            width: 5px;
        }

        .stat-card:nth-child(1)::before {
            background: linear-gradient(180deg, var(--accent-blue), var(--primary-dark));
        }

        .stat-card:nth-child(2)::before {
            background: linear-gradient(180deg, var(--accent-green), var(--secondary-dark));
        }

        .stat-card:nth-child(3)::before {
            background: linear-gradient(180deg, var(--accent-amber), #d97706);
        }

        .stat-card:nth-child(4)::before {
            background: linear-gradient(180deg, var(--accent-purple), #7c3aed);
        }

        .stat-card:hover {
            transform: translateY(-4px);
            box-shadow: var(--shadow-xl);
            border-color: currentColor;
        }

        .stat-card:nth-child(1):hover {
            border-color: var(--accent-blue);
        }

        .stat-card:nth-child(2):hover {
            border-color: var(--accent-green);
        }

        .stat-card:nth-child(3):hover {
            border-color: var(--accent-amber);
        }

        .stat-card:nth-child(4):hover {
            border-color: var(--accent-purple);
        }

        .stat-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1rem;
        }

        .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: var(--radius-lg);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.25rem;
        }

        .stat-icon.total {
            background: var(--secondary-light);
            color: var(--secondary-dark);
        }

        .stat-icon.low-stock {
            background: #fed7d7;
            color: var(--accent-red);
        }

        .stat-icon.categories {
            background: #bee3f8;
            color: var(--accent-blue);
        }

        .stat-icon.restock {
            background: #c6f6d5;
            color: var(--accent-teal);
        }

        .stat-title {
            font-size: 0.875rem;
            font-weight: 500;
            color: var(--text-muted);
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .stat-value {
            font-size: 2.5rem;
            font-weight: 800;
            color: var(--text-primary);
            line-height: 1;
            background: linear-gradient(135deg, var(--text-primary), var(--text-secondary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .stat-card:nth-child(1) .stat-value {
            background: linear-gradient(135deg, var(--accent-blue), var(--primary-dark));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .stat-card:nth-child(2) .stat-value {
            background: linear-gradient(135deg, var(--accent-green), var(--secondary-dark));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .stat-card:nth-child(3) .stat-value {
            background: linear-gradient(135deg, var(--accent-amber), #d97706);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .stat-card:nth-child(4) .stat-value {
            background: linear-gradient(135deg, var(--accent-purple), #7c3aed);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .stat-value.danger {
            color: var(--accent-red);
        }

        /* Search and Actions */
        .actions-bar {
            display: flex;
            gap: 1rem;
            margin-bottom: 2rem;
            align-items: center;
            flex-wrap: wrap;
        }

        .search-form {
            position: relative;
            flex: 1;
            min-width: 300px;
            display: flex;
            gap: 1rem;
        }

        .search-container {
            position: relative;
            flex: 1;
        }

        .search-input {
            width: 100%;
            padding: 1rem 1rem 1rem 3rem;
            border: 2px solid var(--border-medium);
            border-radius: var(--radius-lg);
            font-size: 0.875rem;
            background: var(--background-card);
            transition: var(--transition-fast);
            font-weight: 400;
        }

        .search-input:focus {
            outline: none;
            border-color: var(--accent-blue);
            box-shadow: var(--shadow-focus);
        }

        .search-icon {
            position: absolute;
            left: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: var(--text-muted);
            font-size: 1rem;
        }

        .btn {
            padding: 1rem 1.5rem;
            border: none;
            border-radius: var(--radius-md);
            font-weight: 500;
            font-size: 0.875rem;
            cursor: pointer;
            text-decoration: none;
            transition: var(--transition-smooth);
            display: flex;
            align-items: center;
            gap: 0.5rem;
            white-space: nowrap;
        }

        .btn-primary {
            background: var(--primary-dark);
            color: white;
        }

        .btn-primary:hover {
            background: var(--primary-medium);
            transform: translateY(-1px);
            box-shadow: var(--shadow-card);
        }

        .btn-secondary {
            background: var(--secondary-medium);
            color: white;
        }

        .btn-secondary:hover {
            background: var(--secondary-dark);
            transform: translateY(-1px);
            box-shadow: var(--shadow-card);
        }

        .btn-success {
            background: var(--accent-teal);
            color: white;
        }

        .btn-success:hover {
            background: #2c7a7b;
            transform: translateY(-1px);
            box-shadow: var(--shadow-card);
        }

        .btn-danger {
            background: var(--accent-red);
            color: white;
        }

        .btn-danger:hover {
            background: #c53030;
        }

        .btn-outline {
            background: transparent;
            border: 1px solid var(--border-medium);
            color: var(--text-secondary);
        }

        .btn-outline:hover {
            background: var(--background-subtle);
            border-color: var(--border-dark);
        }

        /* Medicine Grid */
        .content-grid {
            display: grid;
            grid-template-columns: 1fr 320px;
            gap: 2rem;
        }

        @media (max-width: 1200px) {
            .content-grid {
                grid-template-columns: 1fr;
            }
        }

        .medicine-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 1.5rem;
        }

        @media (max-width: 768px) {
            .medicine-grid {
                grid-template-columns: 1fr;
            }
        }

        .medicine-card {
            background: var(--background-card);
            border: 1px solid var(--border-light);
            border-radius: var(--radius-lg);
            padding: 1.5rem;
            box-shadow: var(--shadow-card);
            transition: var(--transition-smooth);
            position: relative;
        }

        .medicine-card:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-elevated);
            border-color: var(--border-medium);
        }

        .medicine-card.low-stock {
            border-left: 4px solid var(--accent-red);
            background: #fffbfb;
        }

        .medicine-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 1rem;
        }

        .medicine-name {
            font-size: 1.125rem;
            font-weight: 600;
            color: var(--text-primary);
            margin-bottom: 0.25rem;
        }

        .medicine-category {
            display: inline-block;
            background: var(--background-subtle);
            color: var(--text-secondary);
            padding: 0.25rem 0.75rem;
            border-radius: var(--radius-sm);
            font-size: 0.75rem;
            font-weight: 500;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .medicine-type {
            background: var(--secondary-light);
            color: var(--secondary-dark);
            padding: 0.5rem 1rem;
            border-radius: var(--radius-md);
            font-size: 0.875rem;
            font-weight: 500;
        }

        .medicine-details {
            margin: 1rem 0;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0.5rem 0;
            border-bottom: 1px solid var(--border-light);
        }

        .detail-row:last-child {
            border-bottom: none;
        }

        .detail-label {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            font-size: 0.875rem;
            color: var(--text-secondary);
            font-weight: 500;
        }

        .detail-label i {
            width: 16px;
            color: var(--text-muted);
        }

        .detail-value {
            font-size: 0.875rem;
            font-weight: 500;
            color: var(--text-primary);
        }

        .detail-value.price {
            font-weight: 600;
            color: var(--accent-blue);
        }

        .detail-value.stock-low {
            color: var(--accent-red);
            font-weight: 600;
        }

        .detail-value.stock-good {
            color: var(--accent-teal);
            font-weight: 600;
        }

        .medicine-actions {
            display: flex;
            gap: 0.75rem;
            margin-top: 1.5rem;
            padding-top: 1rem;
            border-top: 1px solid var(--border-light);
        }

        .btn-sm {
            padding: 0.5rem 1rem;
            font-size: 0.75rem;
            flex: 1;
        }

        /* Sidebar */
        .sidebar {
            display: flex;
            flex-direction: column;
            gap: 1.5rem;
        }

        .sidebar-card {
            background: var(--background-card);
            border: 1px solid var(--border-light);
            border-radius: var(--radius-lg);
            padding: 1.5rem;
            box-shadow: var(--shadow-card);
        }

        .sidebar-title {
            font-size: 1rem;
            font-weight: 600;
            color: var(--text-primary);
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .alert-list {
            list-style: none;
            margin: 0;
            padding: 0;
        }

        .alert-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0.75rem 0;
            border-bottom: 1px solid var(--border-light);
        }

        .alert-item:last-child {
            border-bottom: none;
        }

        .alert-info {
            display: flex;
            flex-direction: column;
        }

        .alert-name {
            font-size: 0.875rem;
            font-weight: 500;
            color: var(--text-primary);
        }

        .alert-status {
            font-size: 0.75rem;
            color: var(--text-muted);
        }

        .alert-badge {
            background: var(--accent-red);
            color: white;
            padding: 0.25rem 0.5rem;
            border-radius: var(--radius-sm);
            font-size: 0.75rem;
            font-weight: 600;
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 4rem 2rem;
            color: var(--text-muted);
            background: var(--background-card);
            border: 1px solid var(--border-light);
            border-radius: var(--radius-lg);
        }

        .empty-icon {
            font-size: 3rem;
            color: var(--text-muted);
            margin-bottom: 1rem;
            opacity: 0.5;
        }

        .empty-title {
            font-size: 1.25rem;
            font-weight: 600;
            color: var(--text-secondary);
            margin-bottom: 0.5rem;
        }

        .empty-description {
            margin-bottom: 2rem;
        }

        /* Search Results */
        .search-results-info {
            background: var(--background-card);
            border: 1px solid var(--border-light);
            border-radius: var(--radius-lg);
            padding: 1rem 1.5rem;
            margin-bottom: 1.5rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .search-results-text {
            color: var(--text-secondary);
            font-size: 0.875rem;
        }

        .clear-search {
            color: var(--accent-blue);
            text-decoration: none;
            font-size: 0.875rem;
            font-weight: 500;
        }

        .clear-search:hover {
            text-decoration: underline;
        }

        /* Notification */
        .notification {
            position: fixed;
            bottom: 2rem;
            right: 2rem;
            background: var(--background-card);
            border: 1px solid var(--border-medium);
            border-radius: var(--radius-lg);
            padding: 1rem 1.5rem;
            box-shadow: var(--shadow-elevated);
            display: none;
            align-items: center;
            gap: 0.75rem;
            z-index: 1000;
            max-width: 400px;
        }

        .notification.show {
            display: flex;
            animation: slideInRight 0.3s ease;
        }

        .notification.success {
            border-left: 4px solid var(--accent-teal);
        }

        .notification.error {
            border-left: 4px solid var(--accent-red);
        }

        @keyframes slideInRight {
            from {
                transform: translateX(100%);
                opacity: 0;
            }
            to {
                transform: translateX(0);
                opacity: 1;
            }
        }

        /* DEBUG STYLES */
        .debug-info {
            background: #fff3cd;
            border: 1px solid #ffc107;
            padding: 1rem;
            margin: 1rem 0;
            border-radius: var(--radius-md);
            font-family: monospace;
            font-size: 0.875rem;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .container {
                padding: 1rem;
            }

            .navbar-container {
                padding: 0 1rem;
                flex-direction: column;
                gap: 1rem;
            }

            .nav-links {
                justify-content: center;
                flex-wrap: wrap;
            }

            .actions-bar {
                flex-direction: column;
                align-items: stretch;
            }

            .search-form {
                min-width: auto;
                flex-direction: column;
            }

            .stats-grid {
                grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            }

            .page-header {
                padding: 1.5rem;
            }

            .page-title {
                font-size: 1.5rem;
            }
        }

        /* Focus and Accessibility */
        .btn:focus,
        .search-input:focus,
        .nav-link:focus {
            outline: 2px solid var(--accent-blue);
            outline-offset: 2px;
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar">
        <div class="navbar-container">
            <a href="#" class="nav-brand">
                <i class="fas fa-capsules"></i>
                Inventory Manager
            </a>
            <div class="nav-links">
                <c:if test="${fn:toLowerCase(sessionScope.userRole) == 'admin'}">
                    <a href="${pageContext.request.contextPath}/admin/dashboard" class="nav-link">
                        <i class="fas fa-arrow-left"></i>
                        Back to Admin Dashboard
                    </a>
                </c:if>
                <a href="${pageContext.request.contextPath}/inventory/dashboard" class="nav-link active">
                    <i class="fas fa-boxes"></i>
                    Inventory
                </a>
                <a href="${pageContext.request.contextPath}/inventory/add-stock" class="nav-link">
                    <i class="fas fa-plus"></i>
                    Add Medicine
                </a>
                <a href="${pageContext.request.contextPath}/logout" class="nav-link">
                    <i class="fas fa-sign-out-alt"></i>
                    Logout
                </a>
            </div>
        </div>
    </nav>

    <!-- Main Container -->
    <div class="container">
        <!-- Page Header -->
        <div class="page-header">
            <h1 class="page-title">
                <i class="fas fa-boxes"></i>
                Inventory Dashboard
            </h1>
            <p class="page-description">
                Monitor your pharmaceutical inventory, track stock levels, and manage medicine information efficiently.
                Keep your pharmacy well-stocked to serve patients effectively.
            </p>
        </div>

        <!-- Alert Messages -->
        <c:if test="${not empty success}">
            <div class="alert success">
                <i class="fas fa-check-circle"></i>
                <span>${success}</span>
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="alert error">
                <i class="fas fa-exclamation-circle"></i>
                <span>${error}</span>
            </div>
        </c:if>

        <!-- DEBUG INFO (Remove this in production) -->


        <!-- Statistics -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-icon total">
                        <i class="fas fa-prescription-bottle"></i>
                    </div>
                </div>
                <div class="stat-title">Total Medicines</div>
                <div class="stat-value">${medicines != null ? medicines.size() : 0}</div>
            </div>

            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-icon low-stock">
                        <i class="fas fa-exclamation-triangle"></i>
                    </div>
                </div>
                <div class="stat-title">Low Stock Alerts</div>
                <div class="stat-value danger">${lowStockItems != null ? lowStockItems.size() : 0}</div>
            </div>

            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-icon categories">
                        <i class="fas fa-tags"></i>
                    </div>
                </div>
                <div class="stat-title">Categories</div>
                <div class="stat-value">${totalCategories != null ? totalCategories : 0}</div>
            </div>

            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-icon restock">
                        <i class="fas fa-sync"></i>
                    </div>
                </div>
                <div class="stat-title">Recently Restocked</div>
                <div class="stat-value">${recentRestock != null ? recentRestock : 0}</div>
            </div>
        </div>

        <!-- Actions Bar -->
        <div class="actions-bar">
            <form class="search-form" method="get" action="${pageContext.request.contextPath}/inventory/dashboard">
                <div class="search-container">
                    <i class="fas fa-search search-icon"></i>
                    <input type="text"
                           name="search"
                           class="search-input"
                           placeholder="Search medicines, companies, categories..."
                           value="${param.search}">
                </div>
                <button type="submit" class="btn btn-primary">
                    <i class="fas fa-search"></i>
                    Search
                </button>
            </form>
            <a href="${pageContext.request.contextPath}/inventory/add-stock" class="btn btn-secondary">
                <i class="fas fa-plus"></i>
                Add Medicine
            </a>
            <a href="${pageContext.request.contextPath}/inventory/dashboard?refresh=true" class="btn btn-info">
                <i class="fas fa-sync-alt"></i>
                Refresh Data
            </a>
        </div>

        <!-- Search Results Info -->
        <c:if test="${param.search != null && not empty param.search}">
            <div class="search-results-info">
                <span class="search-results-text">
                    <i class="fas fa-search"></i>
                    Search results for "<strong>${param.search}</strong>"
                    (${medicines != null ? medicines.size() : 0} found)
                </span>
                <a href="${pageContext.request.contextPath}/inventory/dashboard" class="clear-search">
                    <i class="fas fa-times"></i> Clear Search
                </a>
            </div>
        </c:if>

        <!-- Content Grid -->
        <div class="content-grid">
            <!-- Main Content -->
            <div class="main-content">
                <c:choose>
                    <c:when test="${medicines != null && medicines.size() > 0}">
                        <div class="medicine-grid">
                            <c:forEach items="${medicines}" var="medicine" varStatus="status">
                                <div class="medicine-card ${(medicine.quantity != null && medicine.minimumStock != null && medicine.quantity <= medicine.minimumStock) ? 'low-stock' : ''}">
                                    <div class="medicine-header">
                                        <div>
                                            <h3 class="medicine-name">
                                                <c:choose>
                                                    <c:when test="${not empty medicine.name}">
                                                        ${medicine.name}
                                                    </c:when>
                                                    <c:otherwise>
                                                        Medicine #${medicine.id}
                                                    </c:otherwise>
                                                </c:choose>
                                            </h3>
                                            <span class="medicine-category">
                                                <c:choose>
                                                    <c:when test="${not empty medicine.category}">
                                                        ${medicine.category}
                                                    </c:when>
                                                    <c:otherwise>
                                                        Uncategorized
                                                    </c:otherwise>
                                                </c:choose>
                                            </span>
                                        </div>
                                        <div class="medicine-type">
                                            <c:choose>
                                                <c:when test="${not empty medicine.type}">
                                                    ${medicine.type}
                                                </c:when>
                                                <c:otherwise>
                                                    Medicine
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>

                                    <div class="medicine-details">
                                        <div class="detail-row">
                                            <div class="detail-label">
                                                <i class="fas fa-building"></i>
                                                Company
                                            </div>
                                            <div class="detail-value">
                                                <c:choose>
                                                    <c:when test="${not empty medicine.company}">
                                                        ${medicine.company}
                                                    </c:when>
                                                    <c:otherwise>
                                                        Unknown
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                        </div>
                                        <div class="detail-row">
                                            <div class="detail-label">
                                                <i class="fas fa-dollar-sign"></i>
                                                Price
                                            </div>
                                            <div class="detail-value price">
                                                Rs. <c:choose>
                                                        <c:when test="${medicine.price != null}">
                                                            <fmt:formatNumber value="${medicine.price}" pattern="#,##0.00"/>
                                                        </c:when>
                                                        <c:otherwise>
                                                            0.00
                                                        </c:otherwise>
                                                    </c:choose>
                                            </div>
                                        </div>
                                        <div class="detail-row">
                                            <div class="detail-label">
                                                <i class="fas fa-calendar"></i>
                                                Expiry Date
                                            </div>
                                            <div class="detail-value">
                                                <c:choose>
                                                    <c:when test="${medicine.expiryDate != null}">
                                                        ${medicine.expiryDate}
                                                    </c:when>
                                                    <c:otherwise>
                                                        Not specified
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                        </div>
                                        <div class="detail-row">
                                            <div class="detail-label">
                                                <i class="fas fa-boxes"></i>
                                                Current Stock
                                            </div>
                                            <div class="detail-value ${(medicine.quantity != null && medicine.minimumStock != null && medicine.quantity <= medicine.minimumStock) ? 'stock-low' : 'stock-good'}">
                                                <c:choose>
                                                    <c:when test="${medicine.quantity != null}">
                                                        ${medicine.quantity} units
                                                    </c:when>
                                                    <c:otherwise>
                                                        0 units
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                        </div>
                                        <div class="detail-row">
                                            <div class="detail-label">
                                                <i class="fas fa-layer-group"></i>
                                                Minimum Stock
                                            </div>
                                            <div class="detail-value">
                                                <c:choose>
                                                    <c:when test="${medicine.minimumStock != null}">
                                                        ${medicine.minimumStock} units
                                                    </c:when>
                                                    <c:otherwise>
                                                        0 units
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="medicine-actions">
                                        <form action="${pageContext.request.contextPath}/inventory/restock/${medicine.id}" method="post" style="flex: 1;">
                                            <div style="display: flex; flex-direction: column; gap: 5px; margin-bottom: 5px;">
                                                <input type="number" name="quantity" placeholder="Quantity" min="1" required 
                                                       style="padding: 5px; border: 1px solid #ddd; border-radius: 3px; font-size: 12px;">
                                                <input type="number" name="price" placeholder="New Price (optional)" min="0" step="0.01"
                                                       style="padding: 5px; border: 1px solid #ddd; border-radius: 3px; font-size: 12px;">
                                            </div>
                                            <button type="submit" class="btn btn-success btn-sm" style="width: 100%;">
                                                <i class="fas fa-plus"></i>
                                                Restock
                                            </button>
                                        </form>
                                        <form action="${pageContext.request.contextPath}/inventory/delete/${medicine.id}"
                                              method="post"
                                              style="flex: 1;"
                                              id="deleteForm-${medicine.id}">
                                            <button type="button" class="btn btn-danger btn-sm" style="width: 100%;" onclick="showDeleteModal('${medicine.id}', '${medicine.name}')">
                                                <i class="fas fa-trash"></i>
                                                Delete
                                            </button>
                                        </form>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="empty-state">
                            <div class="empty-icon">
                                <i class="fas fa-box-open"></i>
                            </div>
                            <h2 class="empty-title">
                                <c:choose>
                                    <c:when test="${param.search != null && not empty param.search}">
                                        No Results Found
                                    </c:when>
                                    <c:otherwise>
                                        No Medicines Found
                                    </c:otherwise>
                                </c:choose>
                            </h2>
                            <p class="empty-description">
                                <c:choose>
                                    <c:when test="${param.search != null && not empty param.search}">
                                        No medicines found matching "${param.search}". Try different keywords or check spelling.
                                    </c:when>
                                    <c:otherwise>
                                        Your inventory appears to be empty. Start by adding some medicines to get started.
                                    </c:otherwise>
                                </c:choose>
                            </p>
                            <c:choose>
                                <c:when test="${param.search != null && not empty param.search}">
                                    <a href="${pageContext.request.contextPath}/inventory/dashboard" class="btn btn-primary">
                                        <i class="fas fa-arrow-left"></i>
                                        View All Medicines
                                    </a>
                                </c:when>
                                <c:otherwise>
                                    <a href="${pageContext.request.contextPath}/inventory/add-stock" class="btn btn-primary">
                                        <i class="fas fa-plus"></i>
                                        Add First Medicine
                                    </a>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- Sidebar -->
            <div class="sidebar">
                <!-- Low Stock Alerts -->
                <div class="sidebar-card">
                    <h2 class="sidebar-title">
                        <i class="fas fa-exclamation-triangle"></i>
                        Low Stock Alerts
                    </h2>
                    <c:choose>
                        <c:when test="${lowStockItems != null && lowStockItems.size() > 0}">
                            <ul class="alert-list">
                                <c:forEach items="${lowStockItems}" var="item">
                                    <li class="alert-item">
                                        <div class="alert-info">
                                            <span class="alert-name">${item.name}</span>
                                            <span class="alert-status">Min: ${item.minimumStock != null ? item.minimumStock : 0} units</span>
                                        </div>
                                        <span class="alert-badge">${item.quantity != null ? item.quantity : 0} left</span>
                                    </li>
                                </c:forEach>
                            </ul>
                        </c:when>
                        <c:otherwise>
                            <p style="color: var(--text-muted); font-size: 0.875rem; font-style: italic;">
                                All medicines are adequately stocked.
                            </p>
                        </c:otherwise>
                    </c:choose>
                </div>

            </div>
        </div>
    </div>

    <!-- Notification -->
    <div id="notification" class="notification">
        <i id="notification-icon" class="fas"></i>
        <span id="notification-message"></span>
    </div>

    <script>
        // Notification system
        function showNotification(message, type) {
            var notification = document.getElementById('notification');
            var icon = document.getElementById('notification-icon');
            var messageEl = document.getElementById('notification-message');

            notification.className = 'notification ' + type;

            var iconClass = 'fas ' + (type === 'success' ? 'fa-check-circle' : 'fa-exclamation-circle');
            icon.className = iconClass;
            messageEl.textContent = message;

            notification.classList.add('show');

            setTimeout(function() {
                notification.classList.remove('show');
            }, 4000);
        }

        // Show notifications if present
        <c:if test="${not empty success}">
            showNotification("${success}", 'success');
        </c:if>
        <c:if test="${not empty error}">
            showNotification("${error}", 'error');
        </c:if>

        // Keyboard shortcuts
        document.addEventListener('keydown', function(e) {
            // Ctrl/Cmd + K to focus search
            if ((e.ctrlKey || e.metaKey) && e.key === 'k') {
                e.preventDefault();
                document.querySelector('.search-input').focus();
            }
        });

        // Auto-submit search after typing pause (optional)
        var searchTimeout;
        var searchInput = document.querySelector('.search-input');
        if (searchInput) {
            searchInput.addEventListener('input', function() {
                clearTimeout(searchTimeout);
                var form = this.closest('form');
                var self = this;
                searchTimeout = setTimeout(function() {
                    if (self.value.length > 2 || self.value.length === 0) {
                        form.submit();
                    }
                }, 1000); // Increased delay to 1 second
            });

            // Enter key support for search
            searchInput.addEventListener('keypress', function(e) {
                if (e.key === 'Enter') {
                    e.preventDefault();
                    this.closest('form').submit();
                }
            });
        }

        // Delete Modal Functions
        let currentDeleteForm = null;

        function showDeleteModal(medicineId, medicineName) {
            currentDeleteForm = document.getElementById('deleteForm-' + medicineId);
            document.getElementById('deleteModal').classList.add('active');
            document.getElementById('deleteMedicineName').textContent = medicineName;
            document.body.style.overflow = 'hidden';
        }

        function closeDeleteModal() {
            document.getElementById('deleteModal').classList.remove('active');
            document.body.style.overflow = 'auto';
            currentDeleteForm = null;
        }

        function confirmDelete() {
            if (currentDeleteForm) {
                currentDeleteForm.submit();
            }
        }

        // Close modal on outside click
        document.addEventListener('click', function(e) {
            if (e.target.classList.contains('delete-modal')) {
                closeDeleteModal();
            }
        });

        // Close modal on ESC key
        document.addEventListener('keydown', function(e) {
            if (e.key === 'Escape') {
                closeDeleteModal();
            }
        });
    </script>

    <!-- Delete Confirmation Modal -->
    <div id="deleteModal" class="delete-modal">
        <div class="modal-content">
            <div class="modal-icon">
                <i class="fas fa-exclamation-triangle"></i>
            </div>
            <h2 class="modal-title">Delete Medicine?</h2>
            <p class="modal-message">
                Are you sure you want to delete <strong id="deleteMedicineName"></strong>? This action cannot be undone and will permanently remove this medicine from your inventory.
            </p>
            <div class="modal-actions">
                <button type="button" class="modal-btn modal-btn-cancel" onclick="closeDeleteModal()">
                    <i class="fas fa-times"></i> Cancel
                </button>
                <button type="button" class="modal-btn modal-btn-delete" onclick="confirmDelete()">
                    <i class="fas fa-trash"></i> Delete Medicine
                </button>
            </div>
        </div>
    </div>
</body>
</html>
