// Admin Dashboard Script for PlacementHub

const API_BASE = 'http://localhost:8080/api';

let currentAdmin = null;
let allApplications = [];
let allJobs = [];
let allStudents = [];
let currentFilter = 'All';
let currentApplicationId = null;

// ==================== AUTHENTICATION ====================

document.getElementById('adminLoginForm')?.addEventListener('submit', async (e) => {
    e.preventDefault();
    const email = document.getElementById('adminEmail').value;
    const password = document.getElementById('adminPassword').value;

    try {
        const response = await fetch(`${API_BASE}/auth/admin/login`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ email, password })
        });

        if (response.ok) {
            const data = await response.json();
            currentAdmin = data.user;
            localStorage.setItem('currentAdmin', JSON.stringify(currentAdmin));
            showToast('Login successful!', 'success');
            showApp();
            loadDashboard();
        } else {
            showToast('Invalid credentials', 'error');
        }
    } catch (err) {
        showToast('Login failed. Please try again.', 'error');
    }
});

function showApp() {
    document.getElementById('authScreen').classList.add('hidden');
    document.getElementById('appShell').classList.remove('hidden');
    document.getElementById('adminInfo').textContent = `${currentAdmin.role}: ${currentAdmin.name}`;
}

// ==================== NAVIGATION ====================

document.querySelectorAll('[data-page]').forEach(btn => {
    btn.addEventListener('click', () => {
        const page = btn.getAttribute('data-page');
        navigateTo(page);
    });
});

function navigateTo(page) {
    document.querySelectorAll('.page').forEach(p => p.classList.remove('active'));
    document.querySelectorAll('.nav-item').forEach(n => n.classList.remove('active'));
    
    const pageEl = document.getElementById(`page-${page}`);
    if (pageEl) pageEl.classList.add('active');
    
    const navBtn = document.querySelector(`[data-page="${page}"]`);
    if (navBtn && navBtn.classList.contains('nav-item')) {
        navBtn.classList.add('active');
    }

    if (page === 'dashboard') loadDashboard();
    else if (page === 'all-applications') loadAllApplications();
    else if (page === 'manage-jobs') loadManageJobs();
    else if (page === 'students') loadStudents();
    else if (page === 'analytics') loadAnalytics();
}

// ==================== DASHBOARD ====================

async function loadDashboard() {
    try {
        await Promise.all([
            loadApplicationsData(),
            loadJobsData(),
            loadStudentsData()
        ]);

        updateDashboardStats();
        renderRecentApplications();
    } catch (err) {
        showToast('Failed to load dashboard', 'error');
    }
}

async function loadApplicationsData() {
    const response = await fetch(`${API_BASE}/applications`);
    allApplications = await response.json();
}

async function loadJobsData() {
    const response = await fetch(`${API_BASE}/jobs`);
    allJobs = await response.json();
}

async function loadStudentsData() {
    const response = await fetch(`${API_BASE}/students`);
    allStudents = await response.json();
}

function updateDashboardStats() {
    document.getElementById('statTotalApplications').textContent = allApplications.length;
    document.getElementById('statPending').textContent = 
        allApplications.filter(a => a.status === 'Applied').length;
    document.getElementById('statShortlisted').textContent = 
        allApplications.filter(a => a.status === 'Shortlisted').length;
    document.getElementById('statSelected').textContent = 
        allApplications.filter(a => a.status === 'Selected').length;
    document.getElementById('statActiveJobs').textContent = 
        allJobs.filter(j => j.status === 'ACTIVE' || !j.status).length;
    document.getElementById('statTotalStudents').textContent = allStudents.length;
}

function renderRecentApplications() {
    const tbody = document.getElementById('recentApplicationsBody');
    const recent = allApplications.slice(0, 10);

    tbody.innerHTML = recent.map(app => `
        <tr>
            <td>${app.applicantName || 'N/A'}</td>
            <td>${app.job?.jobTitle || 'N/A'}</td>
            <td>${app.job?.companyName || 'N/A'}</td>
            <td>${formatDate(app.appliedDate)}</td>
            <td><span class="badge badge-${getStatusColor(app.status)}">${app.status}</span></td>
            <td><button class="btn btn-sm" onclick="reviewApplication(${app.id})">Review</button></td>
        </tr>
    `).join('');
}

// ==================== ALL APPLICATIONS ====================

async function loadAllApplications() {
    await loadApplicationsData();
    renderApplicationsTable();

    document.querySelectorAll('#page-all-applications .status-tab').forEach(tab => {
        tab.addEventListener('click', () => {
            document.querySelectorAll('#page-all-applications .status-tab').forEach(t => 
                t.classList.remove('active'));
            tab.classList.add('active');
            currentFilter = tab.getAttribute('data-status');
            renderApplicationsTable();
        });
    });
}

function renderApplicationsTable() {
    const tbody = document.getElementById('applicationsBody');
    const filtered = currentFilter === 'All' 
        ? allApplications 
        : allApplications.filter(a => a.status === currentFilter);

    tbody.innerHTML = filtered.map(app => `
        <tr>
            <td>${app.applicantName || 'N/A'}</td>
            <td>${app.applicantEmail || 'N/A'}</td>
            <td>${app.job?.jobTitle || 'N/A'} - ${app.job?.companyName || 'N/A'}</td>
            <td>${formatDate(app.appliedDate)}</td>
            <td><span class="badge badge-${getStatusColor(app.status)}">${app.status}</span></td>
            <td>
                <button class="btn btn-sm" onclick="reviewApplication(${app.id})">Review</button>
                <button class="btn btn-sm btn-ghost" onclick="viewResume('${app.resumeLink}')">Resume</button>
            </td>
        </tr>
    `).join('');
}

// ==================== REVIEW APPLICATION ====================

async function reviewApplication(appId) {
    currentApplicationId = appId;
    const app = allApplications.find(a => a.id === appId);
    if (!app) return;

    const details = `
        <h3>${app.job?.jobTitle} at ${app.job?.companyName}</h3>
        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem; margin-top: 1rem;">
            <div><strong>Student:</strong> ${app.applicantName}</div>
            <div><strong>Email:</strong> ${app.applicantEmail}</div>
            <div><strong>Phone:</strong> ${app.applicantPhone}</div>
            <div><strong>Applied:</strong> ${formatDate(app.appliedDate)}</div>
            <div><strong>Skills:</strong> ${app.applicantSkills}</div>
            <div><strong>Current Status:</strong> <span class="badge badge-${getStatusColor(app.status)}">${app.status}</span></div>
        </div>
        <div style="margin-top: 1rem;">
            <strong>Cover Letter:</strong>
            <p style="margin-top: 0.5rem; padding: 1rem; background: white; border-radius: 4px;">${app.coverLetter || 'No cover letter provided'}</p>
        </div>
        ${app.reviewNotes ? `<div style="margin-top: 1rem;"><strong>Previous Notes:</strong><p>${app.reviewNotes}</p></div>` : ''}
    `;

    document.getElementById('applicationDetails').innerHTML = details;
    document.getElementById('reviewStatus').value = app.status;
    document.getElementById('reviewNotes').value = app.reviewNotes || '';
    document.getElementById('reviewModalOverlay').classList.remove('hidden');
}

document.getElementById('saveReviewBtn')?.addEventListener('click', async () => {
    const status = document.getElementById('reviewStatus').value;
    const notes = document.getElementById('reviewNotes').value;

    try {
        const response = await fetch(`${API_BASE}/applications/${currentApplicationId}`, {
            method: 'PUT',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ status, reviewNotes: notes, reviewedBy: currentAdmin.id })
        });

        if (response.ok) {
            showToast('Application updated successfully', 'success');
            document.getElementById('reviewModalOverlay').classList.add('hidden');
            await loadApplicationsData();
            renderApplicationsTable();
            renderRecentApplications();
            updateDashboardStats();
        } else {
            showToast('Failed to update application', 'error');
        }
    } catch (err) {
        showToast('Error updating application', 'error');
    }
});

document.getElementById('closeReviewModal')?.addEventListener('click', () => {
    document.getElementById('reviewModalOverlay').classList.add('hidden');
});

document.getElementById('closeReviewBtn')?.addEventListener('click', () => {
    document.getElementById('reviewModalOverlay').classList.add('hidden');
});

function viewResume(url) {
    if (url && url !== 'N/A') {
        window.open(url, '_blank');
    } else {
        showToast('No resume link available', 'info');
    }
}

// ==================== MANAGE JOBS ====================

async function loadManageJobs() {
    await loadJobsData();
    await loadApplicationsData();
    renderJobsTable();
}

function renderJobsTable() {
    const tbody = document.getElementById('jobsBody');
    
    tbody.innerHTML = allJobs.map(job => {
        const appCount = allApplications.filter(a => a.job?.id === job.id).length;
        return `
            <tr>
                <td>${job.jobTitle}</td>
                <td>${job.companyName}</td>
                <td>${job.location}</td>
                <td>${job.jobType}</td>
                <td>${appCount}</td>
                <td><span class="badge badge-${job.status === 'ACTIVE' ? 'success' : 'secondary'}">${job.status || 'ACTIVE'}</span></td>
                <td>
                    <button class="btn btn-sm" onclick="viewJobApplications(${job.id})">View Apps</button>
                </td>
            </tr>
        `;
    }).join('');
}

function viewJobApplications(jobId) {
    currentFilter = 'All';
    allApplications = allApplications.filter(a => a.job?.id === jobId);
    navigateTo('all-applications');
}

// ==================== STUDENTS ====================

async function loadStudents() {
    await loadStudentsData();
    await loadApplicationsData();
    renderStudentsTable();
}

function renderStudentsTable() {
    const tbody = document.getElementById('studentsBody');
    
    tbody.innerHTML = allStudents.map(student => {
        const appCount = allApplications.filter(a => a.student?.id === student.id).length;
        return `
            <tr>
                <td>${student.name}</td>
                <td>${student.email}</td>
                <td>${student.college || 'N/A'}</td>
                <td>${student.degree || 'N/A'}</td>
                <td>${student.skills || 'N/A'}</td>
                <td>${appCount}</td>
            </tr>
        `;
    }).join('');
}

// ==================== ANALYTICS ====================

async function loadAnalytics() {
    await loadApplicationsData();
    await loadStudentsData();
    
    renderStatusChart();
    renderCollegeStats();
}

function renderStatusChart() {
    const statusCounts = {
        'Applied': allApplications.filter(a => a.status === 'Applied').length,
        'Under Review': allApplications.filter(a => a.status === 'Under Review').length,
        'Shortlisted': allApplications.filter(a => a.status === 'Shortlisted').length,
        'Rejected': allApplications.filter(a => a.status === 'Rejected').length,
        'Selected': allApplications.filter(a => a.status === 'Selected').length
    };

    const maxCount = Math.max(...Object.values(statusCounts));
    const chartHTML = Object.entries(statusCounts).map(([status, count]) => {
        const percentage = maxCount > 0 ? (count / maxCount) * 100 : 0;
        return `
            <div style="margin-bottom: 1rem;">
                <div style="display: flex; justify-content: space-between; margin-bottom: 0.5rem;">
                    <span><strong>${status}</strong></span>
                    <span>${count} applications</span>
                </div>
                <div style="background: #e0e0e0; border-radius: 4px; height: 24px; overflow: hidden;">
                    <div style="background: ${getStatusColorCode(status)}; height: 100%; width: ${percentage}%; transition: width 0.3s;"></div>
                </div>
            </div>
        `;
    }).join('');

    document.getElementById('statusChartContent').innerHTML = chartHTML;
}

function renderCollegeStats() {
    const collegeData = {};
    
    allStudents.forEach(student => {
        const college = student.college || 'Unknown';
        if (!collegeData[college]) {
            collegeData[college] = { students: 0, applications: 0, placements: 0 };
        }
        collegeData[college].students++;
        
        const studentApps = allApplications.filter(a => a.student?.id === student.id);
        collegeData[college].applications += studentApps.length;
        collegeData[college].placements += studentApps.filter(a => a.status === 'Selected').length;
    });

    const tbody = document.getElementById('collegeStatsBody');
    tbody.innerHTML = Object.entries(collegeData)
        .sort((a, b) => b[1].placements - a[1].placements)
        .map(([college, data]) => {
            const successRate = data.applications > 0 
                ? ((data.placements / data.applications) * 100).toFixed(1) 
                : '0.0';
            return `
                <tr>
                    <td>${college}</td>
                    <td>${data.students}</td>
                    <td>${data.applications}</td>
                    <td>${data.placements}</td>
                    <td>${successRate}%</td>
                </tr>
            `;
        }).join('');
}

// ==================== ADD JOB ====================

document.getElementById('addJobForm')?.addEventListener('submit', async (e) => {
    e.preventDefault();
    
    const jobData = {
        companyName: document.getElementById('jobCompanyName').value,
        jobTitle: document.getElementById('jobTitle').value,
        location: document.getElementById('jobLocation').value,
        jobType: document.getElementById('jobType').value,
        experience: document.getElementById('jobExperience').value,
        salaryRange: document.getElementById('jobSalary').value,
        skills: document.getElementById('jobSkills').value,
        description: document.getElementById('jobDescription').value,
        postedDate: new Date().toISOString().split('T')[0],
        status: 'ACTIVE'
    };

    try {
        const response = await fetch(`${API_BASE}/jobs`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(jobData)
        });

        if (response.ok) {
            showToast('Job posted successfully!', 'success');
            document.getElementById('addJobForm').reset();
            navigateTo('manage-jobs');
        } else {
            showToast('Failed to post job', 'error');
        }
    } catch (err) {
        showToast('Error posting job', 'error');
    }
});

// ==================== UTILITY FUNCTIONS ====================

function formatDate(dateStr) {
    if (!dateStr) return 'N/A';
    const date = new Date(dateStr);
    return date.toLocaleDateString('en-US', { year: 'numeric', month: 'short', day: 'numeric' });
}

function getStatusColor(status) {
    const colors = {
        'Applied': 'info',
        'Under Review': 'warning',
        'Shortlisted': 'primary',
        'Rejected': 'danger',
        'Selected': 'success'
    };
    return colors[status] || 'secondary';
}

function getStatusColorCode(status) {
    const colors = {
        'Applied': '#3b82f6',
        'Under Review': '#f59e0b',
        'Shortlisted': '#8b5cf6',
        'Rejected': '#ef4444',
        'Selected': '#10b981'
    };
    return colors[status] || '#6b7280';
}

function showToast(message, type = 'info') {
    const container = document.getElementById('toastContainer');
    const toast = document.createElement('div');
    toast.className = `toast toast-${type}`;
    toast.textContent = message;
    container.appendChild(toast);
    
    setTimeout(() => toast.classList.add('show'), 10);
    setTimeout(() => {
        toast.classList.remove('show');
        setTimeout(() => toast.remove(), 300);
    }, 3000);
}

document.getElementById('logoutBtn')?.addEventListener('click', () => {
    localStorage.removeItem('currentAdmin');
    currentAdmin = null;
    location.reload();
});

// ==================== INITIALIZATION ====================

window.addEventListener('DOMContentLoaded', () => {
    const storedAdmin = localStorage.getItem('currentAdmin');
    if (storedAdmin) {
        currentAdmin = JSON.parse(storedAdmin);
        showApp();
        loadDashboard();
    }
});
