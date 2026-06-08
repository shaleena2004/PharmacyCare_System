<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cashier Dashboard – PharmaCare</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary-500: #059669;
            --primary-600: #047857;
            --primary-700: #065f46;
            --primary-50: #ecfdf5;
            --primary-100: #d1fae5;

            --secondary-500: #3b82f6;
            --secondary-600: #2563eb;
            --secondary-700: #1d4ed8;
            --secondary-50: #eff6ff;
            --secondary-100: #dbeafe;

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

            --success-50: #f0fdf4;
            --success-500: #22c55e;
            --success-600: #16a34a;
            --success-100: #dcfce7;

            --warning-50: #fffbeb;
            --warning-500: #f59e0b;
            --warning-600: #d97706;
            --warning-100: #fef3c7;

            --danger-50: #fef2f2;
            --danger-500: #ef4444;
            --danger-600: #dc2626;
            --danger-100: #fee2e2;
            --danger-700: #b91c1c;

            --gold-500: #fbbf24;
            --gold-600: #f59e0b;
            --gold-700: #d97706;
            --gold-50: #fffbeb;
            --gold-100: #fef3c7;

            --shadow-sm: 0 1px 2px 0 rgb(0 0 0 / 0.05);
            --shadow-md: 0 4px 6px -1px rgb(0 0 0 / 0.1);
            --shadow-lg: 0 10px 15px -3px rgb(0 0 0 / 0.1);
            --shadow-xl: 0 20px 25px -5px rgb(0 0 0 / 0.1);
            --shadow-2xl: 0 25px 50px -12px rgb(0 0 0 / 0.25);

            --radius-sm: 6px;
            --radius-md: 8px;
            --radius-lg: 12px;
            --radius-xl: 16px;
            --radius-2xl: 20px;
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
            color: var(--gray-900);
            margin-bottom: 0.75rem;
            text-align: center;
        }

        .modal-message {
            color: var(--gray-700);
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
            transition: all 0.3s ease;
        }

        .modal-btn-cancel {
            background: white;
            color: var(--gray-700);
            border: 2px solid var(--gray-300);
        }

        .modal-btn-cancel:hover {
            background: var(--gray-100);
            border-color: var(--gray-400);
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
            font-family: 'Inter', system-ui, -apple-system, sans-serif;
            background: var(--gray-50);
            color: var(--gray-900);
            line-height: 1.6;
        }

        /* Header */
        .header {
            background: linear-gradient(135deg, var(--secondary-600) 0%, var(--secondary-700) 100%);
            box-shadow: 0 4px 12px rgba(37, 99, 235, 0.2);
            position: sticky;
            top: 0;
            z-index: 50;
        }

        .header-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 1.25rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            text-decoration: none;
            color: white;
            font-weight: 800;
            font-size: 1.35rem;
            transition: transform 0.3s ease;
        }

        .brand:hover {
            transform: translateX(4px);
        }

        .brand-icon {
            width: 48px;
            height: 48px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: var(--radius-lg);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.35rem;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .user-avatar {
            width: 42px;
            height: 42px;
            background: rgba(255, 255, 255, 0.95);
            color: var(--secondary-700);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 0.95rem;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }

        .user-details {
            color: rgba(255, 255, 255, 0.95);
        }

        .user-details div:first-child {
            font-weight: 600;
            font-size: 0.9375rem;
        }

        .user-details div:last-child {
            font-size: 0.8125rem;
            color: rgba(255, 255, 255, 0.8);
        }

        .logout-btn {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.75rem 1.25rem;
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(10px);
            color: white;
            border: 1.5px solid rgba(255, 255, 255, 0.3);
            border-radius: var(--radius-lg);
            font-weight: 600;
            font-size: 0.875rem;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
        }

        .logout-btn:hover {
            background: rgba(255, 255, 255, 0.25);
            border-color: rgba(255, 255, 255, 0.5);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
        }

        /* Main Container */
        .main-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 2rem;
            display: grid;
            grid-template-columns: 1fr 400px;
            gap: 2rem;
        }

        /* Left Panel */
        .left-panel {
            display: flex;
            flex-direction: column;
            gap: 1.5rem;
        }

        /* Page Header */
        .page-header {
            background: linear-gradient(135deg, var(--secondary-50) 0%, var(--secondary-100) 50%, #dbeafe 100%);
            border-radius: var(--radius-2xl);
            padding: 3rem 2rem;
            box-shadow: 0 10px 30px rgba(37, 99, 235, 0.12);
            border: 1px solid rgba(37, 99, 235, 0.15);
            position: relative;
            overflow: hidden;
        }

        .page-header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 5px;
            background: linear-gradient(90deg, var(--secondary-500), var(--secondary-600), var(--secondary-700));
            box-shadow: 0 2px 8px rgba(37, 99, 235, 0.3);
        }

        .header-content {
            text-align: center;
        }

        .page-title {
            font-size: 2.25rem;
            font-weight: 800;
            background: linear-gradient(135deg, var(--secondary-700), var(--secondary-600));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 0.75rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 1rem;
        }

        .page-title i {
            background: linear-gradient(135deg, var(--secondary-600), var(--secondary-500));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            font-size: 2.5rem;
            animation: pulse 2s ease-in-out infinite;
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.1); }
        }

        .page-subtitle {
            color: var(--gray-700);
            font-size: 1.125rem;
            font-weight: 500;
        }

        /* Search Section */
        .search-section {
            background: white;
            border-radius: var(--radius-xl);
            padding: 2rem;
            box-shadow: var(--shadow-md);
            border: 1px solid var(--gray-200);
        }

        .search-title {
            font-size: 1.25rem;
            font-weight: 700;
            color: var(--gray-900);
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .search-form {
            display: flex;
            gap: 1rem;
            margin-bottom: 1.5rem;
        }

        .search-input-container {
            flex: 1;
            position: relative;
        }

        .search-input {
            width: 100%;
            padding: 1rem 1.5rem 1rem 3rem;
            border: 2px solid var(--gray-300);
            border-radius: var(--radius-lg);
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        .search-input:focus {
            outline: none;
            border-color: var(--primary-500);
            box-shadow: 0 0 0 3px rgb(5 150 105 / 0.1);
        }

        .search-icon {
            position: absolute;
            left: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: var(--gray-400);
            font-size: 1.125rem;
            transition: all 0.3s ease;
        }

        .search-icon.searching {
            animation: spin 1s linear infinite;
            color: var(--primary-500);
        }

        @keyframes spin {
            from { transform: translateY(-50%) rotate(0deg); }
            to { transform: translateY(-50%) rotate(360deg); }
        }

        /* Toast Notification Styles */
        .toast-container {
            position: fixed;
            top: 2rem;
            right: 2rem;
            z-index: 10000;
            display: flex;
            flex-direction: column;
            gap: 1rem;
            pointer-events: none;
        }

        .toast {
            background: white;
            padding: 1rem 1.5rem;
            border-radius: var(--radius-lg);
            box-shadow: var(--shadow-2xl);
            display: flex;
            align-items: center;
            gap: 1rem;
            min-width: 320px;
            max-width: 400px;
            pointer-events: all;
            border-left: 4px solid;
            animation: slideInRight 0.4s cubic-bezier(0.68, -0.55, 0.265, 1.55);
            transition: all 0.3s ease;
        }

        .toast.hiding {
            animation: slideOutRight 0.3s ease forwards;
        }

        .toast.success {
            border-color: var(--primary-500);
        }

        .toast.error {
            border-color: var(--danger-500);
        }

        .toast.warning {
            border-color: var(--warning-500);
        }

        .toast.info {
            border-color: var(--secondary-500);
        }

        .toast-icon {
            font-size: 1.5rem;
            flex-shrink: 0;
        }

        .toast.success .toast-icon {
            color: var(--primary-500);
        }

        .toast.error .toast-icon {
            color: var(--danger-500);
        }

        .toast.warning .toast-icon {
            color: var(--warning-500);
        }

        .toast.info .toast-icon {
            color: var(--secondary-500);
        }

        .toast-content {
            flex: 1;
        }

        .toast-title {
            font-weight: 600;
            color: var(--gray-900);
            margin-bottom: 0.25rem;
            font-size: 0.9rem;
        }

        .toast-message {
            color: var(--gray-600);
            font-size: 0.875rem;
        }

        .toast-close {
            background: none;
            border: none;
            color: var(--gray-400);
            cursor: pointer;
            padding: 0.25rem;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: var(--radius-sm);
            transition: all 0.2s ease;
        }

        .toast-close:hover {
            background: var(--gray-100);
            color: var(--gray-600);
        }

        @keyframes slideInRight {
            from {
                transform: translateX(120%);
                opacity: 0;
            }
            to {
                transform: translateX(0);
                opacity: 1;
            }
        }

        @keyframes slideOutRight {
            from {
                transform: translateX(0);
                opacity: 1;
            }
            to {
                transform: translateX(120%);
                opacity: 0;
            }
        }

        .search-btn {
            padding: 1.125rem 2.25rem;
            background: linear-gradient(135deg, var(--secondary-600), var(--secondary-700));
            color: white;
            border: none;
            border-radius: var(--radius-xl);
            font-weight: 700;
            font-size: 1rem;
            cursor: pointer;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            display: flex;
            align-items: center;
            gap: 0.625rem;
            white-space: nowrap;
            box-shadow: 0 4px 12px rgba(37, 99, 235, 0.25);
        }

        .search-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(37, 99, 235, 0.35);
            background: linear-gradient(135deg, var(--secondary-700), #1e40af);
        }

        .search-btn:active {
            transform: translateY(-1px);
        }

        /* Patient Results */
        .patients-list {
            max-height: 400px;
            overflow-y: auto;
        }

        .patient-card {
            background: white;
            border: 2px solid var(--gray-200);
            border-radius: var(--radius-xl);
            padding: 1.75rem;
            margin-bottom: 1rem;
            cursor: pointer;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            position: relative;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
        }

        .patient-card::before {
            content: '';
            position: absolute;
            left: 0;
            top: 0;
            bottom: 0;
            width: 5px;
            background: linear-gradient(180deg, var(--secondary-600), var(--secondary-500));
            border-radius: var(--radius-xl) 0 0 var(--radius-xl);
            opacity: 0;
            transition: opacity 0.3s ease;
        }

        .patient-card:hover {
            border-color: var(--secondary-400);
            background: linear-gradient(135deg, var(--secondary-50), white);
            transform: translateX(8px);
            box-shadow: 0 8px 24px rgba(37, 99, 235, 0.12);
        }

        .patient-card:hover::before {
            opacity: 1;
        }

        .patient-card.selected {
            border-color: var(--secondary-600);
            background: var(--secondary-50);
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }

        .patient-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 1rem;
        }

        .patient-info h3 {
            font-size: 1.125rem;
            font-weight: 700;
            color: var(--gray-900);
            margin-bottom: 0.25rem;
        }

        .patient-phone {
            font-size: 0.875rem;
            color: var(--gray-600);
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .premium-badge {
            background: linear-gradient(135deg, var(--gold-500), var(--gold-600));
            color: white;
            padding: 0.375rem 0.875rem;
            border-radius: 9999px;
            font-size: 0.75rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            display: flex;
            align-items: center;
            gap: 0.375rem;
        }

        .patient-details {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 1rem;
            background: white;
            padding: 1rem;
            border-radius: var(--radius-md);
            border: 1px solid var(--gray-200);
        }

        .detail-item {
            text-align: center;
        }

        .detail-label {
            font-size: 0.75rem;
            color: var(--gray-500);
            text-transform: uppercase;
            letter-spacing: 0.05em;
            font-weight: 600;
            margin-bottom: 0.25rem;
        }

        .detail-value {
            font-size: 1rem;
            font-weight: 600;
            color: var(--gray-900);
        }

        .points-value {
            color: var(--gold-600);
        }

        /* Billing Panel */
        .billing-panel {
            position: sticky;
            top: 100px;
            height: fit-content;
        }

        .billing-card {
            background: white;
            border-radius: var(--radius-2xl);
            box-shadow: var(--shadow-xl);
            border: 1px solid var(--gray-200);
            overflow: hidden;
            position: relative;
        }

        .billing-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, var(--secondary-500), var(--primary-500));
        }

        .billing-header {
            background: var(--gray-50);
            padding: 1.5rem 2rem;
            border-bottom: 2px solid var(--gray-200);
        }

        .billing-title {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--gray-900);
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .billing-body {
            padding: 2rem;
        }

        /* Selected Patient Display */
        .selected-patient {
            background: var(--primary-50);
            border: 2px solid var(--primary-200);
            border-radius: var(--radius-lg);
            padding: 1.5rem;
            margin-bottom: 2rem;
            text-align: center;
        }

        .selected-patient h3 {
            font-size: 1.25rem;
            font-weight: 700;
            color: var(--primary-700);
            margin-bottom: 0.5rem;
        }

        .patient-summary {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
            margin-top: 1rem;
        }

        .summary-item {
            background: white;
            padding: 1rem;
            border-radius: var(--radius-md);
            border: 1px solid var(--primary-200);
        }

        /* Prescription Items */
        .prescription-items {
            margin-bottom: 2rem;
        }

        .section-title {
            font-size: 1.125rem;
            font-weight: 600;
            color: var(--gray-900);
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .prescription-list {
            max-height: 200px;
            overflow-y: auto;
        }

        .prescription-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1.25rem;
            background: linear-gradient(135deg, var(--warning-50), #fffef5);
            border: 2px solid var(--warning-200);
            border-left: 4px solid var(--warning-500);
            border-radius: var(--radius-lg);
            margin-bottom: 0.75rem;
            transition: all 0.3s ease;
            box-shadow: 0 2px 6px rgba(245, 158, 11, 0.08);
        }

        .prescription-item:hover {
            background: linear-gradient(135deg, white, var(--warning-50));
            border-left-width: 6px;
            transform: translateX(4px);
            box-shadow: 0 4px 12px rgba(245, 158, 11, 0.15);
        }

        .medicine-info {
            flex: 1;
        }

        .medicine-name {
            font-weight: 600;
            color: var(--gray-900);
            margin-bottom: 0.25rem;
        }

        .medicine-details {
            font-size: 0.875rem;
            color: var(--gray-600);
        }

        .quantity-controls {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            margin-bottom: 0.25rem;
        }

        .quantity-controls label {
            font-size: 0.875rem;
            font-weight: 500;
            color: var(--gray-700);
        }

        .quantity-input {
            width: 60px;
            padding: 0.25rem 0.5rem;
            border: 1px solid var(--gray-300);
            border-radius: var(--radius-sm);
            font-size: 0.875rem;
            text-align: center;
        }

        .quantity-input:focus {
            outline: none;
            border-color: var(--primary-500);
            box-shadow: 0 0 0 2px var(--primary-100);
        }

        .medicine-meta {
            font-size: 0.75rem;
            color: var(--gray-500);
        }

        .item-actions {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .item-price {
            font-weight: 700;
            color: var(--primary-600);
        }

        .btn-delete-item {
            background: linear-gradient(135deg, var(--danger-500), var(--danger-600));
            color: white;
            border: none;
            border-radius: var(--radius-md);
            padding: 0.625rem;
            cursor: pointer;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            display: flex;
            align-items: center;
            justify-content: center;
            width: 36px;
            height: 36px;
            box-shadow: 0 2px 6px rgba(239, 68, 68, 0.2);
        }

        .btn-delete-item:hover {
            background: linear-gradient(135deg, var(--danger-600), var(--danger-700));
            transform: scale(1.1) rotate(5deg);
            box-shadow: 0 4px 12px rgba(239, 68, 68, 0.3);
        }

        .btn-delete-item:active {
            transform: scale(0.95);
        }

        /* Membership Section */
        .membership-section {
            background: linear-gradient(135deg, var(--gold-50), #fffef5);
            border: 2px solid var(--gold-300);
            border-radius: var(--radius-xl);
            padding: 2rem;
            margin-bottom: 2rem;
            box-shadow: 0 4px 12px rgba(251, 191, 36, 0.12);
            position: relative;
            overflow: hidden;
        }

        .membership-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, var(--gold-500), var(--gold-600));
        }

        .membership-header {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            margin-bottom: 1rem;
        }

        .membership-icon {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, var(--gold-500), var(--gold-600));
            border-radius: var(--radius-lg);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.125rem;
        }

        .membership-title {
            font-size: 1.125rem;
            font-weight: 700;
            color: var(--gold-700);
        }

        .membership-toggle {
            display: flex;
            align-items: flex-start;
            gap: 1rem;
            padding: 1rem;
            background: white;
            border-radius: var(--radius-md);
            border: 2px solid var(--gold-300);
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .membership-toggle:hover {
            border-color: var(--gold-500);
        }

        .membership-toggle input[type="checkbox"] {
            width: 20px;
            height: 20px;
            accent-color: var(--gold-500);
            margin-top: 0.25rem;
        }

        .membership-toggle label {
            cursor: pointer;
            line-height: 1.4;
        }

        /* Points Section */
        .points-section {
            background: var(--primary-50);
            border: 2px solid var(--primary-200);
            border-radius: var(--radius-lg);
            padding: 1.5rem;
            margin-bottom: 2rem;
        }

        .points-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1rem;
        }

        .available-points {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--gold-600);
        }

        .points-converter {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-bottom: 1rem;
        }

        .points-input {
            flex: 1;
            padding: 0.75rem;
            border: 2px solid var(--primary-300);
            border-radius: var(--radius-md);
            font-size: 1rem;
        }

        .points-input:focus {
            outline: none;
            border-color: var(--primary-500);
        }

        .conversion-rate {
            font-size: 0.875rem;
            color: #d97706;
            font-weight: 600;
            text-align: center;
            background: linear-gradient(135deg, #fef3c7, #fde68a);
            padding: 0.75rem;
            border-radius: var(--radius-md);
            border: 2px solid #f59e0b;
            box-shadow: 0 0 0 0 rgba(245, 158, 11, 0.7);
            animation: pulseGlow 2s ease-in-out infinite;
            position: relative;
            overflow: hidden;
        }

        .conversion-rate::before {
            content: '!';
            margin-right: 0.5rem;
            font-size: 1rem;
            font-weight: bold;
            animation: wobble 1s ease-in-out infinite;
            display: inline-block;
        }

        .conversion-rate::after {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: linear-gradient(
                90deg,
                transparent,
                rgba(255, 255, 255, 0.3),
                transparent
            );
            animation: shine 3s ease-in-out infinite;
        }

        @keyframes pulseGlow {
            0%, 100% {
                box-shadow: 0 0 0 0 rgba(245, 158, 11, 0.7);
                transform: scale(1);
            }
            50% {
                box-shadow: 0 0 0 8px rgba(245, 158, 11, 0);
                transform: scale(1.02);
            }
        }

        @keyframes wobble {
            0%, 100% {
                transform: rotate(0deg);
            }
            25% {
                transform: rotate(-10deg);
            }
            75% {
                transform: rotate(10deg);
            }
        }

        @keyframes shine {
            0% {
                transform: translateX(-100%) translateY(-100%) rotate(45deg);
            }
            100% {
                transform: translateX(100%) translateY(100%) rotate(45deg);
            }
        }

        .conversion-rate:hover {
            animation: none;
            background: linear-gradient(135deg, #fde68a, #fbbf24);
            border-color: #d97706;
            transform: scale(1.05);
            transition: all 0.3s ease;
        }

        .conversion-rate:hover::after {
            animation: none;
        }

        /* Bill Summary */
        .bill-summary {
            background: linear-gradient(135deg, #fafafa, white);
            border: 2px solid var(--gray-200);
            border-radius: var(--radius-xl);
            padding: 2rem;
            margin-bottom: 2rem;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.06);
        }

        .bill-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0.75rem 0;
            border-bottom: 1px solid var(--gray-200);
        }

        .bill-row:last-child {
            border-bottom: none;
            font-size: 1.35rem;
            font-weight: 800;
            background: linear-gradient(135deg, var(--secondary-50), var(--secondary-100));
            margin: 1.5rem -2rem -2rem;
            padding: 1.25rem 2rem;
            border-radius: 0 0 var(--radius-xl) var(--radius-xl);
            background: linear-gradient(135deg, var(--secondary-700), var(--secondary-600));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .bill-label {
            color: var(--gray-700);
            font-weight: 500;
        }

        .bill-value {
            font-weight: 600;
            color: var(--gray-900);
        }

        .discount-value {
            color: var(--success-600);
        }

        /* Payment Method */
        .payment-method {
            margin-bottom: 2rem;
        }

        .payment-options {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
        }

        .payment-option {
            padding: 1.25rem;
            border: 2px solid var(--gray-300);
            border-radius: var(--radius-xl);
            cursor: pointer;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            text-align: center;
            background: white;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.04);
        }

        .payment-option:hover {
            border-color: var(--secondary-400);
            background: linear-gradient(135deg, var(--secondary-50), white);
            transform: translateY(-3px);
            box-shadow: 0 6px 16px rgba(59, 130, 246, 0.12);
        }

        .payment-option.selected {
            border-color: var(--secondary-500);
            background: linear-gradient(135deg, var(--secondary-100), var(--secondary-50));
            color: var(--secondary-700);
            box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1), 0 4px 12px rgba(59, 130, 246, 0.15);
        }

        .payment-icon {
            font-size: 1.5rem;
            margin-bottom: 0.5rem;
        }

        .payment-label {
            font-weight: 600;
        }

        /* POS ID Section */
        .pos-id-section {
            margin-bottom: 2rem;
            animation: slideDown 0.3s ease-out;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .pos-id-input {
            width: 100%;
            padding: 1rem 1.25rem;
            border: 2px solid var(--gray-300);
            border-radius: var(--radius-lg);
            font-size: 1rem;
            font-weight: 500;
            transition: all 0.3s ease;
            background: white;
            color: var(--neutral-800);
        }

        .pos-id-input:focus {
            outline: none;
            border-color: var(--secondary-500);
            box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
            background: var(--secondary-50);
        }

        .pos-id-input::placeholder {
            color: var(--neutral-400);
        }

        .pos-id-hint {
            display: block;
            margin-top: 0.5rem;
            color: var(--neutral-500);
            font-size: 0.875rem;
            font-style: italic;
        }

        /* Process Payment Button */
        .process-payment {
            width: 100%;
            padding: 1.5rem;
            background: linear-gradient(135deg, var(--success-500), var(--success-600));
            color: white;
            border: none;
            border-radius: var(--radius-xl);
            font-size: 1.25rem;
            font-weight: 800;
            cursor: pointer;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.875rem;
            box-shadow: 0 4px 14px rgba(34, 197, 94, 0.25);
            position: relative;
            overflow: hidden;
        }

        .process-payment::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            width: 0;
            height: 0;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.2);
            transform: translate(-50%, -50%);
            transition: width 0.6s, height 0.6s;
        }

        .process-payment:hover::before {
            width: 300px;
            height: 300px;
        }

        .process-payment:hover:not(:disabled) {
            transform: translateY(-3px);
            box-shadow: 0 8px 24px rgba(34, 197, 94, 0.35);
        }

        .process-payment:active:not(:disabled) {
            transform: translateY(-1px);
        }

        .process-payment:disabled {
            background: linear-gradient(135deg, var(--gray-400), var(--gray-500));
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
        }

        /* Success Modal */
        .success-modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.7);
            backdrop-filter: blur(8px);
            z-index: 10000;
            align-items: center;
            justify-content: center;
        }

        .success-modal.show {
            display: flex;
        }

        .success-modal-content {
            background: white;
            border-radius: var(--radius-2xl);
            padding: 3rem 2rem;
            max-width: 500px;
            width: 90%;
            text-align: center;
            box-shadow: var(--shadow-2xl);
            animation: slideUp 0.4s ease-out;
            position: relative;
            overflow: hidden;
        }

        .success-modal-content::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 6px;
            background: linear-gradient(90deg, var(--success-500), var(--primary-500));
        }

        .success-icon {
            width: 100px;
            height: 100px;
            background: linear-gradient(135deg, var(--success-100), var(--success-200));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 2rem;
            color: var(--success-600);
            font-size: 3rem;
            animation: checkmark 0.8s ease-out;
        }

        .success-title {
            font-size: 2rem;
            font-weight: 800;
            color: var(--gray-900);
            margin-bottom: 1rem;
        }

        .success-message {
            font-size: 1.125rem;
            color: var(--gray-600);
            margin-bottom: 2rem;
            line-height: 1.6;
        }

        .receipt-info {
            background: var(--gray-50);
            border-radius: var(--radius-lg);
            padding: 1.5rem;
            margin-bottom: 2rem;
            border: 1px solid var(--gray-200);
        }

        .receipt-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0.5rem 0;
            border-bottom: 1px solid var(--gray-200);
        }

        .receipt-item:last-child {
            border-bottom: none;
            font-weight: 700;
        }

        .close-modal-btn {
            width: 100%;
            padding: 1rem 2rem;
            background: var(--primary-500);
            color: white;
            border: none;
            border-radius: var(--radius-lg);
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .close-modal-btn:hover {
            background: var(--primary-600);
        }

        /* Debug Link */
        .debug-link {
            background: var(--warning-50);
            border: 1px solid var(--warning-200);
            border-radius: var(--radius-md);
            padding: 1rem;
            margin-top: 1rem;
            text-align: center;
        }

        .debug-link a {
            color: var(--warning-600);
            text-decoration: none;
            font-weight: 500;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        .debug-link a:hover {
            text-decoration: underline;
        }

        /* Loading States */
        .loading-spinner {
            display: none;
            width: 20px;
            height: 20px;
            border: 2px solid transparent;
            border-top: 2px solid currentColor;
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

        @keyframes slideUp {
            from {
                transform: translateY(50px);
                opacity: 0;
            }
            to {
                transform: translateY(0);
                opacity: 1;
            }
        }

        @keyframes checkmark {
            0% { transform: scale(0); }
            50% { transform: scale(1.2); }
            100% { transform: scale(1); }
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 3rem 1rem;
            color: var(--gray-500);
        }

        .empty-icon {
            font-size: 3rem;
            margin-bottom: 1rem;
            color: var(--gray-300);
        }

        /* Recent Transactions Section */
        .recent-transactions-section {
            background: white;
            border-radius: var(--radius-xl);
            padding: 2rem;
            box-shadow: var(--shadow-md);
            border: 1px solid var(--gray-200);
        }

        .transactions-list {
            max-height: 400px;
            overflow-y: auto;
        }

        .transaction-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem;
            background: var(--gray-50);
            border: 1px solid var(--gray-200);
            border-radius: var(--radius-md);
            margin-bottom: 0.5rem;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .transaction-item:hover {
            border-color: var(--primary-300);
            background: var(--primary-50);
            transform: translateY(-1px);
        }

        .transaction-info {
            flex: 1;
        }

        .transaction-patient {
            font-weight: 600;
            color: var(--gray-900);
            margin-bottom: 0.25rem;
        }

        .transaction-details {
            font-size: 0.875rem;
            color: var(--gray-600);
            display: flex;
            gap: 1rem;
        }

        .transaction-amount {
            font-weight: 700;
            color: var(--primary-600);
            font-size: 1.125rem;
        }

        .transaction-actions {
            display: flex;
            gap: 0.5rem;
        }

        .view-bill-btn {
            padding: 0.5rem 1rem;
            background: var(--secondary-500);
            color: white;
            border: none;
            border-radius: var(--radius-md);
            font-size: 0.875rem;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .view-bill-btn:hover {
            background: var(--secondary-600);
            transform: translateY(-1px);
        }


        /* Bill Modal Styles */
        .bill-modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
            padding-bottom: 1rem;
            border-bottom: 2px solid var(--gray-200);
        }

        .close-bill-modal-btn {
            background: var(--danger-500);
            color: white;
            border: none;
            border-radius: var(--radius-md);
            width: 40px;
            height: 40px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .close-bill-modal-btn:hover {
            background: var(--danger-600);
        }

        .bill-details {
            background: var(--gray-50);
            border-radius: var(--radius-lg);
            padding: 1.5rem;
            margin-bottom: 2rem;
            border: 1px solid var(--gray-200);
        }

        .bill-detail-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0.75rem 0;
            border-bottom: 1px solid var(--gray-200);
        }

        .bill-detail-row:last-child {
            border-bottom: none;
            font-weight: 700;
            font-size: 1.125rem;
            background: var(--primary-50);
            margin: 1rem -1.5rem -1.5rem;
            padding: 1rem 1.5rem;
            border-radius: 0 0 var(--radius-lg) var(--radius-lg);
            color: var(--primary-700);
        }

        .bill-actions {
            display: flex;
            gap: 1rem;
            justify-content: center;
        }

        .print-bill-btn {
            padding: 1rem 2rem;
            background: linear-gradient(135deg, var(--primary-500), var(--primary-600));
            color: white;
            border: none;
            border-radius: var(--radius-lg);
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .print-bill-btn:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-lg);
        }

        /* Print Styles */
        @media print {
            body * {
                visibility: hidden;
            }
            .printable-bill, .printable-bill * {
                visibility: visible;
            }
            .printable-bill {
                position: absolute;
                left: 0;
                top: 0;
                width: 100%;
            }
            .bill-actions {
                display: none;
            }
        }

        /* Responsive Design */
        @media (max-width: 1024px) {
            .main-container {
                grid-template-columns: 1fr;
                padding: 1rem;
                gap: 1.5rem;
            }

            .billing-panel {
                position: static;
            }
        }

        @media (max-width: 768px) {
            .search-form {
                flex-direction: column;
            }

            .patient-details {
                grid-template-columns: 1fr;
            }

            .patient-summary {
                grid-template-columns: 1fr;
            }

            .payment-options {
                grid-template-columns: 1fr;
            }

            .user-info {
                gap: 0.5rem;
            }

            .logout-btn span {
                display: none;
            }

            .logout-btn {
                padding: 0.75rem;
                min-width: auto;
            }
        }
    </style>
</head>

<body>
    <!-- Header -->
    <header class="header">
        <div class="header-container">
            <a href="${pageContext.request.contextPath}/cashier/dashboard" class="brand">
                <div class="brand-icon">
                    <i class="fas fa-cash-register"></i>
                </div>
                PharmaCare Cashier
            </a>

            <div class="user-info">
                <div class="user-avatar">CA</div>
                <div class="user-details">
                    <div style="font-weight: 600; font-size: 0.875rem;">Cashier</div>
                    <div style="font-size: 0.75rem; color: var(--gray-500);">Payment Processing</div>
                </div>

                <a href="${pageContext.request.contextPath}/cashier/logout" class="logout-btn">
                    <i class="fas fa-sign-out-alt"></i>
                    <span>Logout</span>
                </a>
            </div>
        </div>
    </header>

    <!-- Main Content -->
    <main class="main-container">
        <!-- Left Panel -->
        <div class="left-panel">
            <!-- Page Header -->
            <div class="page-header">
                <div class="header-content">
                    <h1 class="page-title">
                        <i class="fas fa-cash-register"></i>
                        Payment Processing
                    </h1>
                    <p class="page-subtitle">Search patients and process payments with premium benefits</p>
                </div>
            </div>

            <!-- Search Section -->
            <div class="search-section">
                <h2 class="search-title">
                    <i class="fas fa-search"></i>
                    Find Patient
                </h2>

                <form class="search-form" action="${pageContext.request.contextPath}/cashier/search" method="get">
                    <div class="search-input-container">
                        <i class="fas fa-search search-icon"></i>
                        <input type="text" name="query" class="search-input"
                               placeholder="Start typing to search by name or phone..."
                               value="${query}" autocomplete="off">
                    </div>
                    <button type="submit" class="search-btn" title="Click to search immediately">
                        <i class="fas fa-search"></i>
                        Search
                    </button>
                </form>

                <!-- Patient Results -->
                <div class="patients-list" id="patientsList">
                    <c:choose>
                        <c:when test="${not empty patients}">
                            <c:forEach var="patient" items="${patients}">
                                <div class="patient-card"
                                     data-patient-id="${patient.userId}"
                                     data-patient-name="${patient.name}"
                                     data-patient-phone="${patient.phoneNumber}"
                                     data-patient-premium="${patient.premiumMember}"
                                     data-patient-points="${patient.totalPoints}">
                                    <div class="patient-header">
                                        <div class="patient-info">
                                            <h3>${patient.name}</h3>
                                            <div class="patient-phone">
                                                <i class="fas fa-phone"></i>
                                                ${patient.phoneNumber != null ? patient.phoneNumber : 'No phone'}
                                            </div>
                                        </div>
                                        <c:if test="${patient.premiumMember}">
                                            <div class="premium-badge">
                                                <i class="fas fa-crown"></i>
                                                Premium
                                            </div>
                                        </c:if>
                                    </div>

                                    <div class="patient-details">
                                        <div class="detail-item">
                                            <div class="detail-label">Patient ID</div>
                                            <div class="detail-value">${patient.userId}</div>
                                        </div>
                                        <div class="detail-item">
                                            <div class="detail-label">Age</div>
                                            <div class="detail-value">${patient.age != null ? patient.age : 'N/A'}</div>
                                        </div>
                                        <div class="detail-item">
                                            <div class="detail-label">Available Points</div>
                                            <div class="detail-value points-value">
                                                ${patient.premiumMember ? patient.totalPoints : 0}
                                            </div>
                                        </div>
                                        <div class="detail-item">
                                            <div class="detail-label">Member Since</div>
                                            <div class="detail-value">
                                                ${patient.premiumMember && patient.premiumMemberSince != null ? patient.premiumMemberSince : 'Not a member'}
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:when test="${not empty query}">
                            <div class="empty-state">
                                <div class="empty-icon">
                                    <i class="fas fa-user-slash"></i>
                                </div>
                                <h3>No patients found</h3>
                                <p>No patients match your search criteria</p>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="empty-state">
                                <div class="empty-icon">
                                    <i class="fas fa-search"></i>
                                </div>
                                <h3>Search for patients</h3>
                                <p>Start typing patient name or phone number - results will appear automatically</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

            <!-- Recent Transactions Section -->
            <div class="recent-transactions-section">
                <h2 class="section-title">
                    <i class="fas fa-history"></i>
                    Recent Transactions
                </h2>
                <div class="transactions-list" id="transactionsList">
                    <div class="empty-state">
                        <div class="empty-icon">
                            <i class="fas fa-spinner fa-spin"></i>
                        </div>
                        <p>Loading recent transactions...</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Right Panel - Billing -->
        <div class="billing-panel">
            <div class="billing-card">
                <div class="billing-header">
                    <h2 class="billing-title">
                        <i class="fas fa-receipt"></i>
                        Payment Bill
                    </h2>
                </div>

                <div class="billing-body">
                    <!-- Selected Patient Display -->
                    <div class="selected-patient" id="selectedPatientDisplay" style="display: none;">
                        <h3 id="selectedPatientName">No patient selected</h3>
                        <div class="patient-summary">
                            <div class="summary-item">
                                <div class="detail-label">Phone</div>
                                <div class="detail-value" id="selectedPatientPhone">-</div>
                            </div>
                            <div class="summary-item">
                                <div class="detail-label">Points</div>
                                <div class="detail-value points-value" id="selectedPatientPoints">0</div>
                            </div>
                        </div>
                    </div>

                    <!-- Prescription Items -->
                    <div class="prescription-items">
                        <h3 class="section-title">
                            <i class="fas fa-pills"></i>
                            Prescription Items
                        </h3>
                        <div class="prescription-list" id="prescriptionList">
                            <div class="empty-state">
                                <div class="empty-icon">
                                    <i class="fas fa-prescription-bottle"></i>
                                </div>
                                <p>Select a patient to view prescriptions</p>
                            </div>
                        </div>
                    </div>

                    <!-- Membership Section -->
                    <div class="membership-section" id="membershipSection" style="display: none;">
                        <div class="membership-header">
                            <div class="membership-icon">
                                <i class="fas fa-crown"></i>
                            </div>
                            <h3 class="membership-title">Premium Membership Upgrade</h3>
                        </div>
                        <div class="membership-toggle" id="membershipToggle">
                            <input type="checkbox" id="addMembership">
                            <label for="addMembership">
                                <strong>Upgrade to Premium Member (+Rs. ${membershipFee}.00)</strong><br>
                                <small>Get points, discounts, and exclusive benefits!</small>
                            </label>
                        </div>
                    </div>

                    <!-- Points Section -->
                    <div class="points-section" id="pointsSection" style="display: none;">
                        <div class="points-header">
                            <h3 class="section-title">
                                <i class="fas fa-star"></i>
                                Use Reward Points
                            </h3>
                            <div class="available-points" id="availablePointsDisplay">0 pts</div>
                        </div>
                        <div class="points-converter">
                            <input type="number" id="pointsToUse" class="points-input"
                                   placeholder="Enter points to use" min="0" max="0" step="1">
                            <button type="button" id="useAllPoints" class="search-btn" style="padding: 0.75rem;">
                                Use All
                            </button>
                        </div>
                        <div class="conversion-rate">
                            1 point = Rs. 1 discount (must keep <strong>50 points</strong> minimum balance)
                        </div>
                    </div>

                    <!-- Bill Summary -->
                    <div class="bill-summary" id="billSummary">
                        <div class="bill-row">
                            <span class="bill-label">Medicines Subtotal:</span>
                            <span class="bill-value" id="subtotal">Rs. 0.00</span>
                        </div>
                        <div class="bill-row">
                            <span class="bill-label">Membership Fee:</span>
                            <span class="bill-value" id="membershipFee">Rs. 0.00</span>
                        </div>
                        <div class="bill-row">
                            <span class="bill-label">Points Discount:</span>
                            <span class="bill-value discount-value" id="pointsDiscount">-Rs. 0.00</span>
                        </div>
                        <div class="bill-row" id="pointsEarnedRow" style="display: none;">
                            <span class="bill-label">Points to Earn:</span>
                            <span class="bill-value points-value" id="pointsEarned">+0 pts</span>
                        </div>
                        <div class="bill-row">
                            <span class="bill-label">Total Amount:</span>
                            <span class="bill-value" id="finalTotal">Rs. 0.00</span>
                        </div>
                    </div>

                    <!-- Payment Method -->
                    <div class="payment-method">
                        <h3 class="section-title">
                            <i class="fas fa-credit-card"></i>
                            Payment Method
                        </h3>
                        <div class="payment-options">
                            <div class="payment-option" data-method="CASH">
                                <div class="payment-icon">
                                    <i class="fas fa-money-bills"></i>
                                </div>
                                <div class="payment-label">Cash</div>
                            </div>
                            <div class="payment-option" data-method="CARD">
                                <div class="payment-icon">
                                    <i class="fas fa-credit-card"></i>
                                </div>
                                <div class="payment-label">Card</div>
                            </div>
                            <!-- Dynamically shown when points fully cover the bill -->
                            <div class="payment-option" id="pointsPaymentOption" data-method="POINTS" style="display: none;">
                                <div class="payment-icon">
                                    <i class="fas fa-star"></i>
                                </div>
                                <div class="payment-label">Pay with Points</div>
                            </div>
                        </div>
                    </div>

                    <!-- POS ID Field (shown only for card payments) -->
                    <div class="pos-id-section" id="posIdSection" style="display: none;">
                        <h3 class="section-title">
                            <i class="fas fa-desktop"></i>
                            POS Machine ID
                        </h3>
                        <div class="form-group">
                            <input
                                type="text"
                                id="posIdInput"
                                class="pos-id-input"
                                placeholder="Enter POS Machine ID"
                                maxlength="20"
                            >
                            <small class="pos-id-hint">Required for card payments</small>
                        </div>
                    </div>

                    <!-- Process Payment Button -->
                    <button class="process-payment" id="processPaymentBtn" disabled>
                        <span class="loading-spinner" id="paymentSpinner"></span>
                        <i class="fas fa-check-circle" id="paymentIcon"></i>
                        Process Payment
                    </button>
                </div>
            </div>
        </div>
    </main>

    <!-- Toast Notification Container -->
    <div class="toast-container" id="toastContainer"></div>

    <!-- Success Modal -->
    <div id="successModal" class="success-modal">
        <div class="success-modal-content">
            <div class="success-icon">
                <i class="fas fa-check"></i>
            </div>
            <h2 class="success-title">Payment Successful!</h2>
            <p class="success-message">
                <strong>Thank you!</strong> The payment has been processed successfully.
                Here are the transaction details:
            </p>
            <div class="receipt-info" id="receiptInfo">
                <!-- Receipt details will be populated here -->
            </div>
            <button class="close-modal-btn" onclick="closeSuccessModal()">
                <i class="fas fa-home"></i>
                Back to Dashboard
            </button>
        </div>
    </div>

    <!-- Detailed Bill Modal -->
    <div id="billModal" class="success-modal">
        <div class="success-modal-content" style="max-width: 600px;">
            <div class="bill-modal-header">
                <h2 class="success-title">
                    <i class="fas fa-receipt"></i>
                    Detailed Bill
                </h2>
                <button class="close-bill-modal-btn" onclick="closeBillModal()">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            <div class="bill-details" id="billDetails">
                <!-- Bill details will be populated here -->
            </div>
            <div class="bill-actions">
                <button class="print-bill-btn" onclick="printBill()">
                    <i class="fas fa-print"></i>
                    Print Bill
                </button>
                <button class="close-modal-btn" onclick="closeBillModal()">
                    <i class="fas fa-times"></i>
                    Close
                </button>
            </div>
        </div>
    </div>

    <!-- Scripts -->
    <script>
        // Toast Notification System
        function showToast(message, type = 'success', title = null, duration = 3000) {
            const container = document.getElementById('toastContainer');
            if (!container) return;

            // Create toast element
            const toast = document.createElement('div');
            toast.className = `toast ${type}`;

            // Determine icon based on type
            let icon = '';
            let defaultTitle = '';
            switch (type) {
                case 'success':
                    icon = 'fa-check-circle';
                    defaultTitle = 'Success';
                    break;
                case 'error':
                    icon = 'fa-exclamation-circle';
                    defaultTitle = 'Error';
                    break;
                case 'warning':
                    icon = 'fa-exclamation-triangle';
                    defaultTitle = 'Warning';
                    break;
                case 'info':
                    icon = 'fa-info-circle';
                    defaultTitle = 'Info';
                    break;
                default:
                    icon = 'fa-bell';
                    defaultTitle = 'Notification';
            }

            // Build toast HTML
            var titleHtml = title ? '<div class="toast-title">' + title + '</div>' : '';
            var messageClass = title ? 'toast-message' : 'toast-title';
            
            toast.innerHTML = 
                '<i class="fas ' + icon + ' toast-icon"></i>' +
                '<div class="toast-content">' +
                    titleHtml +
                    '<div class="' + messageClass + '">' + message + '</div>' +
                '</div>' +
                '<button class="toast-close" onclick="this.parentElement.remove()">' +
                    '<i class="fas fa-times"></i>' +
                '</button>';

            // Add to container
            container.appendChild(toast);

            // Auto remove after duration
            setTimeout(() => {
                toast.classList.add('hiding');
                setTimeout(() => {
                    if (toast.parentElement) {
                        toast.remove();
                    }
                }, 300); // Match animation duration
            }, duration);
        }

        // Global variables
        let selectedPatient = null;
        let selectedPaymentMethod = null;
        let prescriptionItems = [];
        let pointsToUse = 0;
        let addMembership = false;

        // DOM Elements
        const selectedPatientDisplay = document.getElementById('selectedPatientDisplay');
        const selectedPatientName = document.getElementById('selectedPatientName');
        const selectedPatientPhone = document.getElementById('selectedPatientPhone');
        const selectedPatientPoints = document.getElementById('selectedPatientPoints');
        const prescriptionList = document.getElementById('prescriptionList');
        const membershipSection = document.getElementById('membershipSection');
        const pointsSection = document.getElementById('pointsSection');
        const availablePointsDisplay = document.getElementById('availablePointsDisplay');
        const pointsToUseInput = document.getElementById('pointsToUse');
        const addMembershipCheckbox = document.getElementById('addMembership');
        const processPaymentBtn = document.getElementById('processPaymentBtn');
        const paymentSpinner = document.getElementById('paymentSpinner');
        const paymentIcon = document.getElementById('paymentIcon');
        const successModal = document.getElementById('successModal');
        const receiptInfo = document.getElementById('receiptInfo');

        // Initialize page
        document.addEventListener('DOMContentLoaded', function() {
            window.MEMBERSHIP_FEE = ${membershipFee};
            window.MIN_POINTS_BALANCE = ${minimumPointsBalance};
            window.POINTS_TO_RUPEE_RATE = ${pointsToRupeeRate};
            initializePaymentOptions();
            initializeMembershipToggle();
            initializePointsCalculator();
            loadRecentTransactions();
            initializeLiveSearch();

            // ENHANCED: Check for selected patient from server-side
            const selectedPatientId = '${selectedPatientId != null ? selectedPatientId : ""}';
            console.log('Server-side selectedPatientId:', selectedPatientId);

            if (selectedPatientId && selectedPatientId.trim() !== '') {
                // Auto-select the patient if it exists in search results
                setTimeout(() => {
                    const patientCard = document.querySelector('[data-patient-id="' + selectedPatientId + '"]');
                    if (patientCard) {
                        console.log('Auto-selecting patient from server:', selectedPatientId);
                        patientCard.click(); // Trigger selection
                    }
                }, 100);
            } else {
                // Try to restore from localStorage/URL
                setTimeout(() => {
                    restorePatientSelection();
                }, 100);
            }

            // ENHANCED: Setup form submission handler
            setupFormSubmissionHandler();
        });

        function setupFormSubmissionHandler() {
            const searchForm = document.querySelector('.search-form');
            if (searchForm) {
                searchForm.addEventListener('submit', function(e) {
                    console.log('Form submitting, current selectedPatient:', selectedPatient);
                    // Add selected patient ID to form if available
                    if (selectedPatient) {
                        // Remove existing hidden input if any
                        const existingInput = this.querySelector('input[name="selectedPatientId"]');
                        if (existingInput) {
                            existingInput.remove();
                        }

                        // Add new hidden input
                        const hiddenInput = document.createElement('input');
                        hiddenInput.type = 'hidden';
                        hiddenInput.name = 'selectedPatientId';
                        hiddenInput.value = selectedPatient.id;
                        this.appendChild(hiddenInput);

                        console.log('Added selectedPatientId to form:', selectedPatient.id);
                    }
                });
            }
        }

        // Live search functionality - search as you type
        function initializeLiveSearch() {
            const searchInput = document.querySelector('.search-input');
            const searchForm = document.querySelector('.search-form');
            const searchIcon = document.querySelector('.search-icon');
            let searchTimeout;

            if (searchInput && searchForm) {
                searchInput.addEventListener('input', function(e) {
                    const query = e.target.value.trim();

                    // Clear existing timeout
                    clearTimeout(searchTimeout);

                    // Remove searching animation
                    if (searchIcon) {
                        searchIcon.classList.remove('searching');
                    }

                    // If query is empty, clear results
                    if (query.length === 0) {
                        const patientsList = document.getElementById('patientsList');
                        if (patientsList) {
                            patientsList.innerHTML = '<div style="text-align: center; padding: 2rem; color: var(--gray-500);">' +
                                '<i class="fas fa-search" style="font-size: 2rem; margin-bottom: 1rem; opacity: 0.5;"></i>' +
                                '<p>Start typing to search for patients</p>' +
                                '</div>';
                        }
                        return;
                    }

                    // Wait for user to stop typing (500ms delay)
                    if (query.length >= 2) {
                        searchTimeout = setTimeout(() => {
                            console.log('Auto-searching for:', query);
                            // Add searching animation
                            if (searchIcon) {
                                searchIcon.classList.add('searching');
                            }
                            searchForm.submit();
                        }, 500);
                    }
                });

                // Optional: Still allow Enter key to search immediately
                searchInput.addEventListener('keypress', function(e) {
                    if (e.key === 'Enter') {
                        e.preventDefault();
                        clearTimeout(searchTimeout);
                        if (e.target.value.trim().length > 0) {
                            if (searchIcon) {
                                searchIcon.classList.add('searching');
                            }
                            searchForm.submit();
                        }
                    }
                });

                // Focus on search input on page load for better UX
                searchInput.focus();
            }
        }

        // ENHANCED: Select patient function that preserves state during search
        function selectPatient(id, name, phone, isPremium, points) {
            console.log('Selecting patient:', { id, name, phone, isPremium, points });

            // Remove previous selections
            document.querySelectorAll('.patient-card').forEach(card => {
                card.classList.remove('selected');
            });

            // Select current patient card
            const selectedCard = document.querySelector('[data-patient-id="' + id + '"]');
            if (selectedCard) {
                selectedCard.classList.add('selected');
            }

            // Store selected patient data
            selectedPatient = {
                id: id,
                name: name,
                phone: phone || 'Not provided',
                isPremium: isPremium,
                points: parseInt(points) || 0
            };

            console.log('Selected patient stored:', selectedPatient);

            // ENHANCED: Store in localStorage to persist across page reloads
            localStorage.setItem('selectedPatient', JSON.stringify(selectedPatient));
            localStorage.setItem('selectedPatientTimestamp', Date.now().toString());

            // Update UI immediately
            updateSelectedPatientDisplay();
            loadPrescriptions(id);
            updateMembershipSection();
            updatePointsSection();
            calculateTotal();
            enableProcessButton();

            // ENHANCED: Update URL to preserve state
            const currentUrl = new URL(window.location);
            currentUrl.searchParams.set('selectedPatient', id);
            window.history.replaceState({}, '', currentUrl);
        }

        // Attach click listeners to dynamic patient cards
        document.addEventListener('click', function(e) {
            const card = e.target.closest('.patient-card');
            if (card && card.dataset && card.dataset.patientId) {
                const id = card.dataset.patientId;
                const name = card.dataset.patientName || '';
                const phone = card.dataset.patientPhone || '';
                const isPremium = String(card.dataset.patientPremium).toLowerCase() === 'true';
                const points = parseInt(card.dataset.patientPoints || '0');
                selectPatient(id, name, phone, isPremium, points);
            }
        });

        // ENHANCED: Restore patient selection from localStorage
        function restorePatientSelection() {
            console.log('Attempting to restore patient selection...');

            // Check URL parameters first
            const urlParams = new URLSearchParams(window.location.search);
            const urlPatientId = urlParams.get('selectedPatient');

            // Check localStorage
            const storedPatient = localStorage.getItem('selectedPatient');
            const storedTimestamp = localStorage.getItem('selectedPatientTimestamp');

            // Check if stored data is recent (within 1 hour)
            const isRecentData = storedTimestamp && (Date.now() - parseInt(storedTimestamp)) < 3600000;

            let patientToRestore = null;

            if (urlPatientId) {
                // Priority 1: URL parameter
                const patientCard = document.querySelector('[data-patient-id="' + urlPatientId + '"]');
                if (patientCard) {
                    // Extract data from the card and restore
                    const name = patientCard.querySelector('h3').textContent;
                    const phoneElement = patientCard.querySelector('.patient-phone');
                    const phone = phoneElement ? phoneElement.textContent.replace(/\s*<i[^>]*><\/i>\s*/g, '').trim() : '';
                    const premiumBadge = patientCard.querySelector('.premium-badge');
                    const isPremium = premiumBadge !== null;
                    const pointsElement = patientCard.querySelector('.points-value');
                    const points = pointsElement ? parseInt(pointsElement.textContent) || 0 : 0;

                    patientToRestore = { id: urlPatientId, name, phone, isPremium, points };
                }
            } else if (storedPatient && isRecentData) {
                // Priority 2: Recent localStorage data
                try {
                    const patient = JSON.parse(storedPatient);
                    const patientCard = document.querySelector('[data-patient-id="' + patient.id + '"]');
                    if (patientCard) {
                        patientToRestore = patient;
                    }
                } catch (e) {
                    console.error('Error parsing stored patient:', e);
                    localStorage.removeItem('selectedPatient');
                    localStorage.removeItem('selectedPatientTimestamp');
                }
            }

            if (patientToRestore) {
                console.log('Restoring patient selection:', patientToRestore);
                // Restore selection without triggering localStorage again
                selectedPatient = patientToRestore;
                const patientCard = document.querySelector('[data-patient-id="' + patientToRestore.id + '"]');
                if (patientCard) {
                    patientCard.classList.add('selected');
                    updateSelectedPatientDisplay();
                    loadPrescriptions(patientToRestore.id);
                    updateMembershipSection();
                    updatePointsSection();
                    calculateTotal();
                    enableProcessButton();
                }
            } else {
                // Clean up if no valid patient to restore
                clearPatientSelection();
            }
        }

        // ENHANCED: Clear selection
        function clearPatientSelection() {
            selectedPatient = null;
            prescriptionItems = [];

            // Hide payment panel sections
            if (selectedPatientDisplay) selectedPatientDisplay.style.display = 'none';
            if (membershipSection) membershipSection.style.display = 'none';
            if (pointsSection) pointsSection.style.display = 'none';

            // Reset prescription list
            if (prescriptionList) {
                prescriptionList.innerHTML = '<div class="empty-state"><div class="empty-icon"><i class="fas fa-prescription-bottle"></i></div><p>Select a patient to view prescriptions</p></div>';
            }

            // Reset payment method and POS ID
            document.querySelectorAll('.payment-option').forEach(opt => opt.classList.remove('selected'));
            selectedPaymentMethod = null;
            const posIdSection = document.getElementById('posIdSection');
            const posIdInput = document.getElementById('posIdInput');
            if (posIdSection) posIdSection.style.display = 'none';
            if (posIdInput) posIdInput.value = '';

            // Reset totals
            updateBillDisplay(0, 0, 0, 0);

            // Disable process button
            if (processPaymentBtn) processPaymentBtn.disabled = true;

            // Clean up localStorage
            localStorage.removeItem('selectedPatient');
            localStorage.removeItem('selectedPatientTimestamp');

            // Clean up URL
            const currentUrl = new URL(window.location);
            currentUrl.searchParams.delete('selectedPatient');
            window.history.replaceState({}, '', currentUrl);
        }

        // Rest of your existing functions
        function updateSelectedPatientDisplay() {
            if (!selectedPatient) return;

            selectedPatientDisplay.style.display = 'block';
            selectedPatientName.textContent = selectedPatient.name;
            selectedPatientPhone.textContent = selectedPatient.phone;
            selectedPatientPoints.textContent = selectedPatient.points;
        }

        function loadPrescriptions(patientId) {
            console.log('Loading prescriptions for patient:', patientId);

            prescriptionList.innerHTML = '<div class="empty-state"><div class="empty-icon"><i class="fas fa-spinner fa-spin"></i></div><p>Loading prescriptions...</p></div>';

            fetch('${pageContext.request.contextPath}/cashier/prescriptions/' + patientId)
                .then(response => {
                    console.log('Response status:', response.status);
                    if (!response.ok) {
                        throw new Error('Network response was not ok: ' + response.status);
                    }
                    return response.json();
                })
                .then(data => {
                    console.log('Prescriptions loaded:', data);

                    if (data.error) {
                        throw new Error(data.message || 'Unknown error');
                    }

                    prescriptionItems = Array.isArray(data) ? data : [];
                    console.log('Prescription items set:', prescriptionItems);

                    updatePrescriptionList();
                    calculateTotal();
                    enableProcessButton();
                })
                .catch(error => {
                    console.error('Error loading prescriptions:', error);
                    prescriptionItems = [];

                    prescriptionList.innerHTML =
                        '<div class="empty-state">' +
                            '<div class="empty-icon"><i class="fas fa-exclamation-circle"></i></div>' +
                            '<h3>Error Loading Prescriptions</h3>' +
                            '<p>Unable to load prescription data for this patient.</p>' +
                            '<p style="font-size: 0.8rem; color: var(--gray-500);">Error: ' + error.message + '</p>' +
                        '</div>' +
                        '<div class="debug-link">' +
                            '<a href="${pageContext.request.contextPath}/cashier/debug/prescriptions/' + patientId + '" target="_blank">' +
                                '<i class="fas fa-bug"></i> Debug Prescriptions' +
                            '</a>' +
                        '</div>';

                    enableProcessButton();
                });
        }

        function updatePrescriptionList() {
            if (!prescriptionItems || prescriptionItems.length === 0) {
                prescriptionList.innerHTML = '<div class="empty-state"><div class="empty-icon"><i class="fas fa-prescription-bottle"></i></div><p>No pending prescriptions for this patient</p></div>';
                return;
            }

            let html = '';
            prescriptionItems.forEach(item => {
                console.log('Processing prescription item:', item);

                const quantity = item.qty || item.quantity || 0;
                const medicine = item.medicine || {};
                const medicineName = medicine.name || 'Unknown Medicine';
                const medicinePrice = medicine.price || 0;
                const medicineType = medicine.type || 'Unknown';
                const medicineCompany = medicine.company || 'Unknown';
                const prescriptionId = item.id;

                const totalPrice = quantity * medicinePrice;

                html += '<div class="prescription-item" data-prescription-id="' + prescriptionId + '">' +
                    '<div class="medicine-info">' +
                    '<div class="medicine-name">' + medicineName + '</div>' +
                    '<div class="medicine-details">' +
                        '<div class="quantity-controls">' +
                            '<label>Qty:</label>' +
                            '<input type="number" class="quantity-input" value="' + quantity + '" min="1" max="' + (medicine.quantity || 999) + '" ' +
                                   'data-prescription-id="' + prescriptionId + '" onchange="updateQuantity(' + prescriptionId + ', this.value)">' +
                        '</div>' +
                        '<div class="medicine-meta">' + medicineType + ' | ' + medicineCompany + '</div>' +
                    '</div>' +
                    '</div>' +
                    '<div class="item-actions">' +
                        '<div class="item-price">Rs. ' + totalPrice.toFixed(2) + '</div>' +
                        '<button class="btn-delete-item" onclick="deletePrescriptionItem(' + prescriptionId + ')" title="Delete this item">' +
                            '<i class="fas fa-trash"></i>' +
                        '</button>' +
                    '</div>' +
                    '</div>';
            });
            prescriptionList.innerHTML = html;

            console.log('Updated prescription list with', prescriptionItems.length, 'items');
        }

        function updateMembershipSection() {
            if (!selectedPatient) return;

            if (!selectedPatient.isPremium) {
                membershipSection.style.display = 'block';
                addMembershipCheckbox.checked = false;
                addMembership = false;
            } else {
                membershipSection.style.display = 'none';
                addMembership = false;
            }
        }

        function updatePointsSection() {
            if (!selectedPatient) return;

            if (selectedPatient.isPremium && selectedPatient.points > 0) {
                pointsSection.style.display = 'block';
                availablePointsDisplay.textContent = selectedPatient.points + ' pts';
                pointsToUseInput.max = selectedPatient.points;
                pointsToUseInput.value = ''; // Empty instead of 0
                pointsToUse = 0;
            } else {
                pointsSection.style.display = 'none';
                pointsToUse = 0;
            }
        }

        function initializeMembershipToggle() {
            addMembershipCheckbox.addEventListener('change', function() {
                addMembership = this.checked;
                console.log('Membership toggle:', addMembership);
                calculateTotal();
            });
        }

        function initializePointsCalculator() {
            pointsToUseInput.addEventListener('input', function() {
                // Allow empty string - don't force to 0
                if (this.value === '' || this.value === null) {
                    pointsToUse = 0;
                    calculateTotal();
                    checkIfPaymentCanBeFullyCovered();
                    return;
                }

                const inputValue = parseInt(this.value);

                // If invalid number, reset but allow deletion
                if (isNaN(inputValue) || inputValue < 0) {
                    pointsToUse = 0;
                    calculateTotal();
                    checkIfPaymentCanBeFullyCovered();
                    return;
                }

                // If 0, allow it but don't apply any discount
                if (inputValue === 0) {
                    pointsToUse = 0;
                    calculateTotal();
                    checkIfPaymentCanBeFullyCovered();
                    return;
                }

                // If positive value, validate against limits
                const subtotal = prescriptionItems.reduce((total, item) => {
                    const quantity = item.qty || item.quantity || 0;
                    const price = (item.medicine && item.medicine.price) || 0;
                    return total + (quantity * price);
                }, 0);
                const membershipFeeAmount = addMembership ? (typeof MEMBERSHIP_FEE !== 'undefined' ? MEMBERSHIP_FEE : 500) : 0;
                const payableAmount = Math.max(0, Math.floor(subtotal + membershipFeeAmount));
                const availablePoints = selectedPatient ? selectedPatient.points : 0;
                const minBalance = typeof MIN_POINTS_BALANCE !== 'undefined' ? MIN_POINTS_BALANCE : 50;
                const redeemableOverReserve = Math.max(0, availablePoints - minBalance);
                const maxRedeemable = Math.min(redeemableOverReserve, payableAmount);
                pointsToUse = Math.min(inputValue, maxRedeemable);
                
                // Only update the input value if it exceeds the maximum
                if (pointsToUse !== inputValue) {
                    this.value = pointsToUse;
                }
                
                calculateTotal();
                checkIfPaymentCanBeFullyCovered();
            });

            document.getElementById('useAllPoints').addEventListener('click', function() {
                if (selectedPatient && selectedPatient.points > 0) {
                    const minBalance = typeof MIN_POINTS_BALANCE !== 'undefined' ? MIN_POINTS_BALANCE : 50;
                    // Only use points if we can keep minimum balance in reserve
                    if (selectedPatient.points > minBalance) {
                        const subtotal = prescriptionItems.reduce((total, item) => {
                            const quantity = item.qty || item.quantity || 0;
                            const price = (item.medicine && item.medicine.price) || 0;
                            return total + (quantity * price);
                        }, 0);
                        const membershipFeeAmount = addMembership ? (typeof MEMBERSHIP_FEE !== 'undefined' ? MEMBERSHIP_FEE : 500) : 0;
                        const payableAmount = Math.max(0, Math.floor(subtotal + membershipFeeAmount));
                        const redeemableOverReserve = Math.max(0, selectedPatient.points - minBalance);
                        const maxRedeemable = Math.min(redeemableOverReserve, payableAmount);
                        pointsToUse = maxRedeemable;
                        pointsToUseInput.value = pointsToUse;
                        calculateTotal();
                        checkIfPaymentCanBeFullyCovered();
                    } else {
                        alert('You must keep a ' + minBalance + '-point balance. Available to redeem: 0');
                    }
                }
            });
        }
        function initializePaymentOptions() {
            const posIdSection = document.getElementById('posIdSection');
            const posIdInput = document.getElementById('posIdInput');
            
            document.querySelectorAll('.payment-option').forEach(option => {
                option.addEventListener('click', function() {
                    document.querySelectorAll('.payment-option').forEach(opt => opt.classList.remove('selected'));
                    this.classList.add('selected');
                    selectedPaymentMethod = this.dataset.method;
                    console.log('Selected payment method:', selectedPaymentMethod);
                    
                    // Show/hide POS ID section based on payment method
                    if (selectedPaymentMethod === 'CARD') {
                        posIdSection.style.display = 'block';
                        posIdInput.focus();
                    } else {
                        posIdSection.style.display = 'none';
                        posIdInput.value = '';
                    }
                    
                    enableProcessButton();
                });
            });
        }

        function calculateTotal() {
            if (!selectedPatient || !prescriptionItems || prescriptionItems.length === 0) {
                updateBillDisplay(0, 0, 0, 0);
                return;
            }

            const subtotal = prescriptionItems.reduce((total, item) => {
                const quantity = item.qty || item.quantity || 0;
                const price = (item.medicine && item.medicine.price) || 0;
                return total + (quantity * price);
            }, 0);

            const membershipFeeAmount = addMembership ? (typeof MEMBERSHIP_FEE !== 'undefined' ? MEMBERSHIP_FEE : 500) : 0;

            // Use backend-configured points to rupee rate
            const pointsRate = typeof POINTS_TO_RUPEE_RATE !== 'undefined' ? POINTS_TO_RUPEE_RATE : 1;
            const minBalance = typeof MIN_POINTS_BALANCE !== 'undefined' ? MIN_POINTS_BALANCE : 50;
            const payableAmount = Math.max(0, Math.floor(subtotal + membershipFeeAmount));
            const availablePoints = selectedPatient ? selectedPatient.points : 0;
            const redeemableOverReserve = Math.max(0, availablePoints - minBalance);
            const maxRedeemable = Math.min(redeemableOverReserve, payableAmount);
            if (pointsToUse > maxRedeemable) {
                pointsToUse = maxRedeemable;
                pointsToUseInput.value = pointsToUse;
            }
            const pointsDiscountAmount = pointsToUse * pointsRate;
            const finalTotal = Math.max(0, subtotal + membershipFeeAmount - pointsDiscountAmount);

            console.log('Calculated totals:', {
                subtotal,
                membershipFeeAmount,
                pointsDiscountAmount,
                finalTotal
            });

            updateBillDisplay(subtotal, membershipFeeAmount, pointsDiscountAmount, finalTotal);
        }

        function updateBillDisplay(subtotal, membershipFee, pointsDiscount, finalTotal) {
            document.getElementById('subtotal').textContent = 'Rs. ' + subtotal.toFixed(2);
            document.getElementById('membershipFee').textContent = 'Rs. ' + membershipFee.toFixed(2);
            document.getElementById('pointsDiscount').textContent = '-Rs. ' + pointsDiscount.toFixed(2);
            document.getElementById('finalTotal').textContent = 'Rs. ' + finalTotal.toFixed(2);

            // Calculate and display points to be earned (only for premium members and bills > 500)
            const pointsEarnedRow = document.getElementById('pointsEarnedRow');
            const pointsEarnedDisplay = document.getElementById('pointsEarned');
            
            if (selectedPatient && selectedPatient.premiumMember && finalTotal > 500) {
                const pointsToEarn = Math.floor(finalTotal * 0.05);
                pointsEarnedDisplay.textContent = '+' + pointsToEarn + ' pts';
                pointsEarnedRow.style.display = 'block';
            } else {
                pointsEarnedRow.style.display = 'none';
            }

            // Show warning for low-value transactions
            const lowValueWarning = document.getElementById('lowValueWarning');
            if (finalTotal > 0 && finalTotal < 100) {
                if (!lowValueWarning) {
                    // Create warning element if it doesn't exist
                    const warningHtml = '<div class="bill-row warning-row" id="lowValueWarning" style="background-color: #fff3cd; border-left: 4px solid #ffc107; padding: 0.5rem; margin: 0.5rem 0;">' +
                        '<span class="bill-label" style="color: #856404;"><i class="fas fa-exclamation-triangle"></i> Note:</span>' +
                        '<span class="bill-value" style="color: #856404;">Transaction will not be stored in database (less than Rs. 100)</span>' +
                        '</div>';
                    document.getElementById('billSummary').insertAdjacentHTML('beforeend', warningHtml);
                } else {
                    lowValueWarning.style.display = 'block';
                }
            } else if (lowValueWarning) {
                lowValueWarning.style.display = 'none';
            }

            // Toggle Pay with Points option visibility and auto-select if fully covered
            const pointsOption = document.getElementById('pointsPaymentOption');
            const pointsCoverAll = finalTotal === 0 && (selectedPatient && (pointsToUse || 0) >= 1);
            if (pointsOption) {
                pointsOption.style.display = pointsCoverAll ? 'block' : 'none';
            }
            if (pointsCoverAll) {
                document.querySelectorAll('.payment-option').forEach(opt => opt.classList.remove('selected'));
                if (pointsOption) {
                    pointsOption.classList.add('selected');
                }
                selectedPaymentMethod = 'POINTS';
            }
        }

        function enableProcessButton() {
            const subtotal = prescriptionItems.reduce((total, item) => {
                const quantity = item.qty || item.quantity || 0;
                const price = (item.medicine && item.medicine.price) || 0;
                return total + (quantity * price);
            }, 0);
            const membershipFeeAmount = addMembership ? (typeof MEMBERSHIP_FEE !== 'undefined' ? MEMBERSHIP_FEE : 500) : 0;
            const payableAmount = Math.max(0, Math.floor(subtotal + membershipFeeAmount));
            const pointsRate = typeof POINTS_TO_RUPEE_RATE !== 'undefined' ? POINTS_TO_RUPEE_RATE : 1;
            const finalTotal = Math.max(0, payableAmount - ((pointsToUse || 0) * pointsRate));

            const pointsCoverAll = finalTotal === 0 && (selectedPatient && (pointsToUse || 0) >= 1);

            const canProcess = selectedPatient && (pointsCoverAll || selectedPaymentMethod) &&
                             prescriptionItems && prescriptionItems.length > 0;
            processPaymentBtn.disabled = !canProcess;

            console.log('Process button state:', {
                selectedPatient: !!selectedPatient,
                selectedPaymentMethod: !!selectedPaymentMethod,
                pointsCoverAll,
                prescriptionItems: prescriptionItems ? prescriptionItems.length : 0,
                canProcess
            });
        }

        // COMPLETE: Payment processing code
        processPaymentBtn.addEventListener('click', function() {
            if (!selectedPatient) {
                alert('Please select a patient');
                return;
            }

            if (!prescriptionItems || prescriptionItems.length === 0) {
                alert('No prescription items found for this patient');
                return;
            }

            // Show loading state
            this.disabled = true;
            paymentSpinner.style.display = 'inline-block';
            paymentIcon.style.display = 'none';
            this.innerHTML = '<span class="loading-spinner" style="display: inline-block; width: 20px; height: 20px; border: 2px solid transparent; border-top: 2px solid currentColor; border-radius: 50%; animation: spin 1s linear infinite;"></span> Processing Payment...';

            // Calculate totals - handle DTO format
            const subtotal = prescriptionItems.reduce((total, item) => {
                const quantity = item.qty || item.quantity || 0;
                const price = (item.medicine && item.medicine.price) || 0;
                return total + (quantity * price);
            }, 0);

            const membershipFeeAmount = addMembership ? (typeof MEMBERSHIP_FEE !== 'undefined' ? MEMBERSHIP_FEE : 500) : 0;
            const payableAmount = Math.max(0, Math.floor(subtotal + membershipFeeAmount));
            const availablePoints = selectedPatient ? selectedPatient.points : 0;
            const minBalance = typeof MIN_POINTS_BALANCE !== 'undefined' ? MIN_POINTS_BALANCE : 50;
            const pointsRate = typeof POINTS_TO_RUPEE_RATE !== 'undefined' ? POINTS_TO_RUPEE_RATE : 1;
            const redeemableOverReserve = Math.max(0, availablePoints - minBalance);
            const maxRedeemable = Math.min(redeemableOverReserve, payableAmount);
            if (pointsToUse > maxRedeemable) {
                pointsToUse = maxRedeemable;
            }
            const pointsDiscountAmount = pointsToUse * pointsRate; // Use backend-configured rate
            const finalTotal = Math.max(0, subtotal + membershipFeeAmount - pointsDiscountAmount);

            // If points fully cover the bill (and at least minimum balance are used), allow without payment method
            const pointsCoverAll = finalTotal === 0 && pointsToUse >= minBalance;
            if (!pointsCoverAll && !selectedPaymentMethod) {
                alert('Please select a payment method');
                resetProcessButton();
                return;
            }

            // Validate POS ID for card payments
            const posIdInput = document.getElementById('posIdInput');
            let posId = null;
            if (selectedPaymentMethod === 'CARD') {
                posId = posIdInput.value.trim();
                if (!posId) {
                    alert('Please enter the POS Machine ID for card payment');
                    posIdInput.focus();
                    resetProcessButton();
                    return;
                }
            }

            const methodUsed = pointsCoverAll ? 'POINTS' : selectedPaymentMethod;
            window.lastPaymentMethodUsed = methodUsed;

            // Prepare payment data - handle DTO format
            const paymentData = {
                patientId: selectedPatient.id,
                paymentMethod: methodUsed,
                posId: posId,
                pointsUsed: pointsToUse,
                addMembership: addMembership,
                subtotal: subtotal,
                membershipFee: membershipFeeAmount,
                pointsDiscount: pointsDiscountAmount,
                finalTotal: finalTotal,
                prescriptionItems: prescriptionItems.map(item => ({
                    prescriptionId: item.id,
                    medicineId: item.medicine ? item.medicine.id : null,
                    quantity: item.qty || item.quantity || 0,
                    price: item.medicine ? item.medicine.price : 0
                }))
            };

            console.log('Sending payment data:', paymentData);

            // Process payment
            fetch('${pageContext.request.contextPath}/cashier/process-payment', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify(paymentData)
            })
            .then(response => {
                console.log('Payment response status:', response.status);
                if (!response.ok) {
                    throw new Error('Payment processing failed with status: ' + response.status);
                }
                return response.json();
            })
            .then(data => {
                console.log('Payment response:', data);
                if (data.success) {
                    showSuccessModal(data);
                } else {
                    alert('Payment failed: ' + (data.message || 'Unknown error'));
                    resetProcessButton();
                }
            })
            .catch(error => {
                console.error('Error processing payment:', error);
                alert('Network error occurred. Please try again.\nError: ' + error.message);
                resetProcessButton();
            });
        });

        function resetProcessButton() {
            processPaymentBtn.disabled = false;
            paymentSpinner.style.display = 'none';
            paymentIcon.style.display = 'inline-block';
            processPaymentBtn.innerHTML = '<i class="fas fa-check-circle"></i> Process Payment';
        }

        function showSuccessModal(data) {
            // Populate receipt information
            let receiptHtml = '';

            receiptHtml += '<div class="receipt-item"><span>Receipt ID:</span><span>' + (data.receiptId || 'N/A') + '</span></div>';
            receiptHtml += '<div class="receipt-item"><span>Patient:</span><span>' + selectedPatient.name + '</span></div>';
            const methodShown = window.lastPaymentMethodUsed || selectedPaymentMethod || 'POINTS';
            receiptHtml += '<div class="receipt-item"><span>Payment Method:</span><span>' + methodShown + '</span></div>';
            
            // Show POS ID if it was a card payment
            const posIdInput = document.getElementById('posIdInput');
            if (methodShown === 'CARD' && posIdInput && posIdInput.value.trim()) {
                receiptHtml += '<div class="receipt-item"><span>POS Machine ID:</span><span>' + posIdInput.value.trim() + '</span></div>';
            }
            
            receiptHtml += '<div class="receipt-item"><span>Total Amount:</span><span>Rs. ' + (data.finalTotal ? data.finalTotal.toFixed(2) : '0.00') + '</span></div>';

            if (data.pointsEarned && data.pointsEarned > 0) {
                receiptHtml += '<div class="receipt-item"><span>Points Earned:</span><span>' + data.pointsEarned + ' pts</span></div>';
            }

            if (data.pointsUsed && data.pointsUsed > 0) {
                receiptHtml += '<div class="receipt-item"><span>Points Used:</span><span>' + data.pointsUsed + ' pts</span></div>';
            }

            receiptInfo.innerHTML = receiptHtml;

            // Show modal
            successModal.classList.add('show');
        }

        function closeSuccessModal() {
            successModal.classList.remove('show');
            // Clear patient selection and reload
            clearPatientSelection();
            setTimeout(function() {
                window.location.href = '${pageContext.request.contextPath}/cashier/dashboard';
            }, 500);
        }

        // Close modal when clicking outside
        successModal.addEventListener('click', function(e) {
            if (e.target === this) {
                closeSuccessModal();
            }
        });

        // Close modal with Escape key
        document.addEventListener('keydown', function(e) {
            if (e.key === 'Escape' && successModal.classList.contains('show')) {
                closeSuccessModal();
            }
        });

        // Load recent transactions
        function loadRecentTransactions() {
            const transactionsList = document.getElementById('transactionsList');
            if (!transactionsList) return;

            fetch('${pageContext.request.contextPath}/cashier/recent-transactions?limit=10')
                .then(response => response.json())
                .then(data => {
                    if (Array.isArray(data) && data.length > 0) {
                        displayTransactions(data);
                    } else {
                        transactionsList.innerHTML = '<div class="empty-state"><div class="empty-icon"><i class="fas fa-receipt"></i></div><p>No recent transactions found</p></div>';
                    }
                })
                .catch(error => {
                    console.error('Error loading recent transactions:', error);
                    transactionsList.innerHTML = '<div class="empty-state"><div class="empty-icon"><i class="fas fa-exclamation-circle"></i></div><p>Error loading transactions</p></div>';
                });
        }

        function displayTransactions(transactions) {
            const transactionsList = document.getElementById('transactionsList');
            let html = '';

            transactions.forEach(transaction => {
                const paymentDate = new Date(transaction.paymentDate).toLocaleString();
                const pointsInfo = transaction.pointsUsed > 0 ? ' (' + transaction.pointsUsed + ' pts used)' : '';
                
                html += '<div class="transaction-item" data-payment-id="' + transaction.id + '">' +
                    '<div class="transaction-info">' +
                        '<div class="transaction-patient">' + transaction.patientName + '</div>' +
                        '<div class="transaction-details">' +
                            '<span>' + transaction.paymentMethod + '</span>' +
                            '<span>' + paymentDate + '</span>' +
                            (pointsInfo ? '<span>' + pointsInfo + '</span>' : '') +
                        '</div>' +
                    '</div>' +
                    '<div class="transaction-amount">Rs. ' + transaction.total.toFixed(2) + '</div>' +
                    '<div class="transaction-actions">' +
                        '<button class="view-bill-btn" onclick="viewBillDetails(' + transaction.id + ')">' +
                            '<i class="fas fa-eye"></i>' +
                            'View Bill' +
                        '</button>' +
                    '</div>' +
                '</div>';
            });

            transactionsList.innerHTML = html;
        }

        // View detailed bill
        function viewBillDetails(paymentId) {
            fetch('${pageContext.request.contextPath}/cashier/bill-details/' + paymentId)
                .then(response => response.json())
                .then(data => {
                    showBillModal(data);
                })
                .catch(error => {
                    console.error('Error loading bill details:', error);
                    alert('Error loading bill details: ' + error.message);
                });
        }

        function showBillModal(billData) {
            const billModal = document.getElementById('billModal');
            const billDetails = document.getElementById('billDetails');
            
            if (!billModal || !billDetails) return;

            const paymentDate = new Date(billData.paymentDate).toLocaleString();
            
            let billHtml = '<div class="printable-bill">' +
                '<div class="bill-detail-row">' +
                    '<span>Receipt ID:</span>' +
                    '<span>' + billData.receiptId + '</span>' +
                '</div>' +
                '<div class="bill-detail-row">' +
                    '<span>Patient Name:</span>' +
                    '<span>' + billData.patientName + '</span>' +
                '</div>' +
                '<div class="bill-detail-row">' +
                    '<span>Phone:</span>' +
                    '<span>' + (billData.patientPhone || 'N/A') + '</span>' +
                '</div>' +
                '<div class="bill-detail-row">' +
                    '<span>Payment Date:</span>' +
                    '<span>' + paymentDate + '</span>' +
                '</div>' +
                '<div class="bill-detail-row">' +
                    '<span>Payment Method:</span>' +
                    '<span>' + billData.paymentMethod + '</span>' +
                '</div>';
            
            // Add POS ID if it's a card payment
            if (billData.paymentMethod === 'CARD' && billData.posId) {
                billHtml += '<div class="bill-detail-row">' +
                    '<span>POS Machine ID:</span>' +
                    '<span>' + billData.posId + '</span>' +
                '</div>';
            }
            
            billHtml += '<div class="bill-detail-row">' +
                    '<span>Original Total:</span>' +
                    '<span>Rs. ' + billData.originalTotal.toFixed(2) + '</span>' +
                '</div>';

            if (billData.membershipFee > 0) {
                billHtml += '<div class="bill-detail-row">' +
                    '<span>Membership Fee:</span>' +
                    '<span>Rs. ' + billData.membershipFee.toFixed(2) + '</span>' +
                '</div>';
            }

            if (billData.pointsUsed > 0) {
                billHtml += '<div class="bill-detail-row">' +
                    '<span>Points Used:</span>' +
                    '<span>' + billData.pointsUsed + ' pts</span>' +
                '</div>' +
                '<div class="bill-detail-row">' +
                    '<span>Points Discount:</span>' +
                    '<span>-Rs. ' + billData.pointsDiscount.toFixed(2) + '</span>' +
                '</div>';
            }

            if (billData.pointsEarned > 0) {
                billHtml += '<div class="bill-detail-row">' +
                    '<span>Points Earned:</span>' +
                    '<span>+' + billData.pointsEarned + ' pts</span>' +
                '</div>';
            }

            billHtml += '<div class="bill-detail-row">' +
                    '<span>Total Amount:</span>' +
                    '<span>Rs. ' + billData.total.toFixed(2) + '</span>' +
                '</div>' +
            '</div>';

            billDetails.innerHTML = billHtml;
            billModal.classList.add('show');
        }

        function closeBillModal() {
            const billModal = document.getElementById('billModal');
            if (billModal) {
                billModal.classList.remove('show');
            }
        }

        function printBill() {
            const printableBill = document.querySelector('.printable-bill');
            if (printableBill) {
                const printWindow = window.open('', '_blank');
                printWindow.document.write(
                    '<html>' +
                        '<head>' +
                            '<title>Bill Receipt</title>' +
                            '<style>' +
                                'body { font-family: Arial, sans-serif; margin: 20px; }' +
                                '.bill-header { text-align: center; margin-bottom: 20px; }' +
                                '.bill-detail-row { display: flex; justify-content: space-between; padding: 8px 0; border-bottom: 1px solid #eee; }' +
                                '.bill-detail-row:last-child { font-weight: bold; background: #f0f9ff; margin: 10px -20px -20px; padding: 10px 20px; }' +
                            '</style>' +
                        '</head>' +
                        '<body>' +
                            '<div class="bill-header">' +
                                '<h1>PharmaCare Receipt</h1>' +
                                '<p>Thank you for your purchase!</p>' +
                            '</div>' +
                            printableBill.innerHTML +
                        '</body>' +
                    '</html>'
                );
                printWindow.document.close();
                printWindow.print();
            }
        }

        // Close bill modal when clicking outside
        document.getElementById('billModal')?.addEventListener('click', function(e) {
            if (e.target === this) {
                closeBillModal();
            }
        });

        // Delete prescription item
        let currentPrescriptionId = null;

        function deletePrescriptionItem(prescriptionId) {
            currentPrescriptionId = prescriptionId;
            document.getElementById('deleteModal').classList.add('active');
            document.body.style.overflow = 'hidden';
        }

        function closeDeleteModal() {
            document.getElementById('deleteModal').classList.remove('active');
            document.body.style.overflow = 'auto';
            currentPrescriptionId = null;
        }

        function confirmDeletePrescription() {
            if (!currentPrescriptionId) return;

            fetch('${pageContext.request.contextPath}/cashier/prescriptions/' + currentPrescriptionId, {
                method: 'DELETE',
                headers: {
                    'Content-Type': 'application/json',
                }
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    closeDeleteModal();
                    
                    // Show success message
                    showToast('Prescription item deleted successfully', 'success', 'Deleted');
                    
                    // Reload prescriptions from server to ensure sync
                    if (selectedPatient && selectedPatient.id) {
                        loadPrescriptions(selectedPatient.id);
                    }
                } else {
                    closeDeleteModal();
                    showToast(data.message || 'Failed to delete prescription item', 'error', 'Error');
                }
            })
            .catch(error => {
                console.error('Error deleting prescription:', error);
                closeDeleteModal();
                showToast('Error deleting prescription item: ' + error.message, 'error', 'Error');
            });
        }

        // Update prescription quantity
        function updateQuantity(prescriptionId, newQuantity) {
            const quantity = parseInt(newQuantity);
            
            if (isNaN(quantity) || quantity <= 0) {
                showToast('Please enter a valid quantity', 'warning', 'Invalid Quantity');
                return;
            }

            fetch('${pageContext.request.contextPath}/cashier/prescriptions/' + prescriptionId + '/quantity?quantity=' + quantity, {
                method: 'PUT',
                headers: {
                    'Content-Type': 'application/json',
                }
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    // Update local array
                    const itemIndex = prescriptionItems.findIndex(item => item.id === prescriptionId);
                    if (itemIndex !== -1) {
                        prescriptionItems[itemIndex].qty = quantity;
                        prescriptionItems[itemIndex].quantity = quantity;
                    }
                    
                    // Update the display
                    updatePrescriptionList();
                    calculateTotal();
                    enableProcessButton();
                    
                    // Show success message with animation
                    showToast('Quantity updated successfully', 'success', 'Updated');
                } else {
                    showToast(data.message || 'Unknown error', 'error', 'Update Failed');
                    
                    // Revert the input value
                    const input = document.querySelector(`input[data-prescription-id="${prescriptionId}"]`);
                    if (input) {
                        const originalItem = prescriptionItems.find(item => item.id === prescriptionId);
                        if (originalItem) {
                            input.value = originalItem.qty || originalItem.quantity || 1;
                        }
                    }
                }
            })
            .catch(error => {
                console.error('Error updating quantity:', error);
                showToast(error.message || 'An error occurred', 'error', 'Error');
                
                // Revert the input value
                const input = document.querySelector(`input[data-prescription-id="${prescriptionId}"]`);
                if (input) {
                    const originalItem = prescriptionItems.find(item => item.id === prescriptionId);
                    if (originalItem) {
                        input.value = originalItem.qty || originalItem.quantity || 1;
                    }
                }
            });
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
            <h2 class="modal-title">Delete Prescription Item?</h2>
            <p class="modal-message">
                Are you sure you want to remove this prescription item from the bill? 
                <br><br>
                <span style="color: #dc2626; font-weight: 600;">This action cannot be undone!</span>
            </p>
            <div class="modal-actions">
                <button type="button" class="modal-btn modal-btn-cancel" onclick="closeDeleteModal()">
                    <i class="fas fa-times"></i> Cancel
                </button>
                <button type="button" class="modal-btn modal-btn-delete" onclick="confirmDeletePrescription()">
                    <i class="fas fa-trash"></i> Delete Item
                </button>
            </div>
        </div>
    </div>
</body>
</html>
