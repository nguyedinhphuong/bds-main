// Dashboard Configuration
const DashboardConfig = {
    colors: {
        primary: '#4e73df',
        success: '#1cc88a',
        info: '#36b9cc',
        warning: '#f6c23e',
        danger: '#e74a3b',
        secondary: '#858796',
        dark: '#5a5c69'
    },
    api: {
        base: '/api/dashboard',
        properties: '/api/admin/properties/approval/recent?limit=5',
        activities: '/api/activity-logs/getAllLogs',
        kpis: '/api/dashboard/overview'
    }
};

let monthlyChart, typeChart, statusChart, topCitiesChart;
$(document).ready(function() {
    const token = localStorage.getItem("accessToken");
    if (!token) {
        window.location.href = "/auth/login.jsp";
        return;
    }

    // Load all dashboard components
    initializeDashboard();
});

async function initializeDashboard() {
    try {
        showLoading(true);
        await Promise.all([
            loadDashboardKpis(),
            loadMonthlyChart(12),
            loadTypeChart(),
            loadStatusChart(),
            loadTopCitiesChart(),
            loadTopProperties(),
            loadQuickStats(),
            loadRecentActivities()
        ]);

        showLoading(false);
    } catch (error) {
        console.error('Error loading dashboard:', error);
        showError('Không thể tải dữ liệu dashboard');
        showLoading(false);
    }
}
function showLoading(show) {
    if (show) {
        if ($('#loadingOverlay').length === 0) {
            $('body').append(`
                <div id="loadingOverlay" 
                     style="position:fixed;top:0;left:0;width:100%;height:100%;background:rgba(255,255,255,0.8);z-index:9999;display:flex;align-items:center;justify-content:center;">
                    <div class="text-center">
                        <div class="spinner-border text-primary mb-2" style="width:3rem;height:3rem;"></div>
                        <p class="text-muted">Đang tải dữ liệu...</p>
                    </div>
                </div>
            `);
        }
    } else {
        $('#loadingOverlay').remove();
    }
}
function showError(message) {
    const alert = $(`
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="bi bi-exclamation-triangle me-2"></i>
            ${message}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    `);

    $('main').prepend(alert);

    setTimeout(() => {
        alert.alert('close');
    }, 5000);
}

// ==================== KPI CARDS ====================
async function loadDashboardKpis() {
    try {
        const response = await $.ajax({
            url: `${DashboardConfig.api.base}/overview`,
            type: 'GET',
            headers: {
                'Authorization': `Bearer ${localStorage.getItem('accessToken')}`
            }
        });

        if (!response || !response.result) {
            showKpiError("Không có dữ liệu");
            return;
        }

        renderKpis(response.result);
    } catch (error) {
        console.error('Error loading KPI:', error);
        showKpiError("Không thể tải dữ liệu thống kê");
    }
}

function renderKpis(stats) {
    const kpis = [
        {
            title: 'Tổng bài đăng',
            value: stats.totalProperties || 0,
            icon: 'bi-house-door',
            color: 'primary',
            trend: stats.growthRate >= 0 ? 'up' : 'down',
            trendValue: Math.abs(stats.growthRate || 0)
        },
        {
            title: 'Bài đăng tháng này',
            value: stats.thisMonthProperties || 0,
            icon: 'bi-calendar-plus',
            color: 'success',
            trend: 'up',
            trendValue: stats.growthRate >= 0 ? stats.growthRate : 0
        },

        {
            title: 'Tổng người dùng',
            value: stats.totalUsers || 0,
            icon: 'bi-people',
            color: 'warning',
            trend: 'up',
            trendValue: 12.5
        }
    ];

    const html = kpis.map(kpi => `
        <div class="col-6 col-lg-3 mb-3">
            <div class="card dashboard-card border-left-${kpi.color}">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-start">
                        <div>
                            <h6 class="text-muted mb-2">${kpi.title}</h6>
                            <h3 class="fw-bold mb-0">${kpi.value.toLocaleString()}</h3>
                        </div>
                        <div class="rounded-circle bg-${kpi.color}-light p-2">
                            <i class="bi ${kpi.icon} text-${kpi.color}" style="font-size: 1.5rem;"></i>
                        </div>
                    </div>
                    ${kpi.trend !== 'neutral' ? `
                        <div class="mt-2">
                            <span class="badge bg-${kpi.trend === 'up' ? 'success' : 'danger'}-light text-${kpi.trend === 'up' ? 'success' : 'danger'}">
                                <i class="bi bi-arrow-${kpi.trend === 'up' ? 'up' : 'down'}-right me-1"></i>
                                ${kpi.trendValue}%
                            </span>
                            <small class="text-muted ms-1">so với tháng trước</small>
                        </div>
                    ` : ''}
                </div>
            </div>
        </div>
    `).join('');

    $('#kpiContainer').html(html);
}

function showKpiError(msg) {
    $('#kpiContainer').html(`
        <div class="col-12">
            <div class="alert alert-warning">
                <i class="bi bi-exclamation-triangle me-2"></i>
                ${msg}
            </div>
        </div>
    `);
}

// ==================== CHARTS ====================
async function loadMonthlyChart(months = 12) {
    try {
        const response = await $.ajax({
            url: `${DashboardConfig.api.base}/statistics/monthly?months=${months}`,
            type: 'GET',
            headers: {
                'Authorization': `Bearer ${localStorage.getItem('accessToken')}`
            }
        });

        if (!response || !response.result) {
            throw new Error('No data');
        }

        const data = response.result;

        if (monthlyChart) {
            monthlyChart.updateOptions({
                xaxis: { categories: data.labels || [] }
            });
            monthlyChart.updateSeries([{
                name: 'Số bài đăng',
                data: data.data || []
            }]);
        } else {
            const options = {
                series: [{
                    name: 'Số bài đăng',
                    data: data.data || []
                }],
                chart: {
                    type: 'area',
                    height: 300,
                    toolbar: {
                        show: true,
                        tools: {
                            download: true,
                            selection: true,
                            zoom: true,
                            zoomin: true,
                            zoomout: true,
                            pan: true,
                            reset: true
                        }
                    }
                },
                colors: [DashboardConfig.colors.primary],
                dataLabels: { enabled: false },
                stroke: {
                    curve: 'smooth',
                    width: 2
                },
                fill: {
                    type: 'gradient',
                    gradient: {
                        shadeIntensity: 1,
                        opacityFrom: 0.7,
                        opacityTo: 0.3,
                        stops: [0, 90, 100]
                    }
                },
                xaxis: {
                    categories: data.labels || [],
                    labels: {
                        style: {
                            colors: DashboardConfig.colors.dark,
                            fontSize: '12px'
                        }
                    }
                },
                yaxis: {
                    title: {
                        text: 'Số bài đăng',
                        style: {
                            color: DashboardConfig.colors.dark,
                            fontSize: '14px'
                        }
                    },
                    labels: {
                        style: {
                            colors: DashboardConfig.colors.dark,
                            fontSize: '12px'
                        }
                    }
                },
                tooltip: {
                    y: {
                        formatter: function(value) {
                            return value + " bài đăng";
                        }
                    }
                },
                grid: {
                    borderColor: '#e7e7e7',
                    strokeDashArray: 5,
                }
            };

            monthlyChart = new ApexCharts(document.querySelector("#monthlyChart"), options);
            monthlyChart.render();
        }
    } catch (error) {
        console.error('Error loading monthly chart:', error);
        $('#monthlyChart').html(`
            <div class="alert alert-warning text-center py-4">
                <i class="bi bi-bar-chart me-2"></i>
                Không thể tải biểu đồ
            </div>
        `);
    }
}

async function loadTypeChart() {
    try {
        const response = await $.ajax({
            url: `${DashboardConfig.api.base}/statistics/by-type`,
            type: 'GET',
            headers: {
                'Authorization': `Bearer ${localStorage.getItem('accessToken')}`
            }
        });

        if (!response || !response.result) {
            throw new Error('No data');
        }

        const stats = response.result;
        const labels = Object.keys(stats);
        const series = Object.values(stats);

        const options = {
            series: series,
            chart: {
                type: 'donut',
                height: 250
            },
            labels: labels,
            colors: [
                '#4e73df', '#1cc88a', '#36b9cc', '#f6c23e', '#e74a3b', '#858796'
            ],
            responsive: [{
                breakpoint: 480,
                options: {
                    chart: { width: 200 },
                    legend: { position: 'bottom' }
                }
            }],
            legend: {
                position: 'right',
                fontSize: '14px'
            },
            dataLabels: {
                enabled: true,
                formatter: function (val) {
                    return Math.round(val) + "%";
                },
                style: {
                    fontSize: '12px',
                    fontWeight: 'bold'
                }
            }
        };

        if (typeChart) {
            typeChart.updateSeries(series);
            typeChart.updateOptions({ labels: labels });
        } else {
            typeChart = new ApexCharts(document.querySelector("#typeChart"), options);
            typeChart.render();
        }
    } catch (error) {
        console.error('Error loading type chart:', error);
    }
}

async function loadStatusChart() {
    try {
        const response = await $.ajax({
            url: `${DashboardConfig.api.base}/statistics/by-approval-status`,
            type: 'GET',
            headers: {
                'Authorization': `Bearer ${localStorage.getItem('accessToken')}`
            }
        });

        if (!response || !response.result) {
            throw new Error('No data');
        }

        const stats = response.result;

        const statusMap = {
            'pending': 'Chờ duyệt',
            'active': 'Đang hiển thị',
            'rejected': 'Từ chối',
            'paused': 'Tạm dừng',
            'completed': 'Hoàn thành',
            'expired': 'Hết hạn'
        };

        const labels = Object.keys(stats).map(key => statusMap[key] || key);
        const series = Object.values(stats);

        const options = {
            series: series,
            chart: {
                type: 'pie',
                height: 250
            },
            labels: labels,
            colors: [
                '#ffc107', // pending - yellow
                '#28a745', // active - green
                '#dc3545', // rejected - red
                '#6c757d', // paused - gray
                '#17a2b8', // completed - cyan
                '#343a40'  // expired - dark
            ],
            responsive: [{
                breakpoint: 480,
                options: {
                    chart: { width: 200 },
                    legend: { position: 'bottom' }
                }
            }],
            legend: {
                position: 'right',
                fontSize: '14px'
            },
            dataLabels: {
                enabled: true,
                formatter: function (val) {
                    return Math.round(val) + "%";
                }
            }
        };

        if (statusChart) {
            statusChart.updateSeries(series);
            statusChart.updateOptions({ labels: labels });
        } else {
            statusChart = new ApexCharts(document.querySelector("#statusChart"), options);
            statusChart.render();
        }
    } catch (error) {
        console.error('Error loading status chart:', error);
    }
}

async function loadTopCitiesChart() {
    try {
        const response = await $.ajax({
            url: `${DashboardConfig.api.base}/statistics/top-cities?limit=8`,
            type: 'GET',
            headers: {
                'Authorization': `Bearer ${localStorage.getItem('accessToken')}`
            }
        });

        if (!response || !response.result) {
            throw new Error('No data');
        }

        const stats = response.result;
        const labels = Object.keys(stats);
        const series = Object.values(stats);

        const options = {
            series: [{
                data: series
            }],
            chart: {
                type: 'bar',
                height: 200
            },
            plotOptions: {
                bar: {
                    borderRadius: 4,
                    horizontal: true,
                    distributed: true
                }
            },
            colors: [
                '#4e73df', '#1cc88a', '#36b9cc', '#f6c23e',
                '#e74a3b', '#858796', '#6610f2', '#e83e8c'
            ],
            dataLabels: {
                enabled: true,
                style: {
                    fontSize: '12px',
                    colors: ['#fff']
                }
            },
            xaxis: {
                categories: labels
            },
            yaxis: {
                labels: {
                    style: {
                        fontSize: '12px'
                    }
                }
            },
            tooltip: {
                y: {
                    formatter: function(value) {
                        return value + " bài đăng";
                    }
                }
            }
        };

        if (topCitiesChart) {
            topCitiesChart.updateSeries([{ data: series }]);
            topCitiesChart.updateOptions({ xaxis: { categories: labels } });
        } else {
            topCitiesChart = new ApexCharts(document.querySelector("#topCitiesChart"), options);
            topCitiesChart.render();
        }
    } catch (error) {
        console.error('Error loading top cities chart:', error);
    }
}

// ==================== TOP PROPERTIES ====================
async function loadTopProperties() {
    try {
        const response = await $.ajax({
            url: DashboardConfig.api.properties,
            type: 'GET',
            headers: {
                'Authorization': `Bearer ${localStorage.getItem('accessToken')}`
            }
        });

        if (!response || !response.result) {
            $('#topPropertiesBody').html(`
                <tr>
                    <td colspan="5" class="text-center py-3 text-muted">
                        Không có bài đăng nào
                    </td>
                </tr>
            `);
            return;
        }

        const properties = response.result;
        let html = '';

        if (properties.length === 0) {
            html = `
                <tr>
                    <td colspan="5" class="text-center py-3 text-muted">
                        Không có bài đăng nào
                    </td>
                </tr>
            `;
        } else {
            properties.forEach(property => {
                const thumb = property.imageUrls && property.imageUrls.length > 0
                    ? property.imageUrls[0]
                    : 'https://via.placeholder.com/60x60?text=No+Image';

                const price = formatPrice(property.price);
                const title = property.title && property.title.length > 40
                    ? property.title.substring(0, 40) + '...'
                    : property.title || 'N/A';

                const statusName = property.statusName || property.approvalStatus?.name || 'unknown';
                const statusBadge = getStatusBadge(statusName);

                html += `
                    <tr>
                        <td>
                            <span class="badge bg-primary">#${property.id}</span>
                        </td>
                        <td>
                            <img src="${thumb}" 
                                 class="top-property-img" 
                                 alt="Ảnh BĐS"
                                 onerror="this.src='https://via.placeholder.com/60x60?text=No+Image'">
                        </td>
                        <td>
                            <div class="d-flex flex-column">
                                <strong class="text-primary mb-1">${title}</strong>
                                <small class="text-muted">
                                    <i class="bi bi-geo-alt me-1"></i>${property.address || 'N/A'}
                                </small>
                            </div>
                        </td>
                        <td class="fw-bold text-success">${price}</td>
                        <td>${statusBadge}</td>
                    </tr>
                `;
            });
        }

        $('#topPropertiesBody').html(html);
    } catch (error) {
        console.error('Error loading top properties:', error);
        $('#topPropertiesBody').html(`
            <tr>
                <td colspan="5" class="text-center py-3 text-danger">
                    <i class="bi bi-exclamation-triangle me-2"></i>
                    Không thể tải danh sách
                </td>
            </tr>
        `);
    }
}

// ==================== QUICK STATS ====================
async function loadQuickStats() {
    try {
        const [byCategoryRes, byPriceRes, avgPriceRes] = await Promise.all([
            $.ajax({
                url: `${DashboardConfig.api.base}/statistics/by-category`,
                type: 'GET',
                headers: { 'Authorization': `Bearer ${localStorage.getItem('accessToken')}` }
            }),
            $.ajax({
                url: `${DashboardConfig.api.base}/statistics/by-price-range`,
                type: 'GET',
                headers: { 'Authorization': `Bearer ${localStorage.getItem('accessToken')}` }
            }),
            $.ajax({
                url: `${DashboardConfig.api.base}/statistics/average-price-by-type`,
                type: 'GET',
                headers: { 'Authorization': `Bearer ${localStorage.getItem('accessToken')}` }
            })
        ]);

        let html = '<div class="row g-2">';

        // Category Stats
        if (byCategoryRes.result) {
            Object.entries(byCategoryRes.result).forEach(([category, count], index) => {
                const colors = ['primary', 'success', 'info', 'warning'];
                const color = colors[index % colors.length];

                html += `
                    <div class="col-6">
                        <div class="quick-stat">
                            <div class="d-flex align-items-center">
                                <div class="stat-icon ${color} me-2">
                                    <i class="bi bi-tag"></i>
                                </div>
                                <div>
                                    <h6 class="mb-0">${count}</h6>
                                    <small class="text-muted">${category}</small>
                                </div>
                            </div>
                        </div>
                    </div>
                `;
            });
        }

        // Price Range Stats
        if (byPriceRes.result) {
            Object.entries(byPriceRes.result).forEach(([range, count]) => {
                if (count > 0) {
                    html += `
                        <div class="col-12">
                            <div class="d-flex justify-content-between align-items-center mb-2">
                                <span>${range}</span>
                                <span class="badge bg-secondary">${count}</span>
                            </div>
                        </div>
                    `;
                }
            });
        }

        html += '</div>';
        $('#quickStats').html(html);
    } catch (error) {
        console.error('Error loading quick stats:', error);
        $('#quickStats').html(`
            <div class="alert alert-warning">
                <i class="bi bi-exclamation-triangle me-2"></i>
                Không thể tải thống kê nhanh
            </div>
        `);
    }
}

// ==================== RECENT ACTIVITIES ====================
async function loadRecentActivities() {
    try {
        $('#activityList').html(`
            <div class="text-center py-3">
                <div class="spinner-border spinner-border-sm text-primary"></div>
                <div class="mt-2 text-muted">Đang tải...</div>
            </div>
        `);

        const response = await $.ajax({
            url: DashboardConfig.api.activities,
            type: 'GET',
            headers: {
                'Authorization': `Bearer ${localStorage.getItem('accessToken')}`
            },
            data: {
                page: 0,
                size: 19,
                sortBy: "createdAt",
                sortDir: "DESC"
            }
        });

        if (!response || !response.result) {
            showActivityError("Không có dữ liệu hoạt động");
            return;
        }

        renderActivities(response.result.content || []);
    } catch (error) {
        console.error('Error loading activities:', error);
        showActivityError("Không thể tải hoạt động gần đây");
    }
}

function renderActivities(logs) {
    let html = '';

    if (logs.length === 0) {
        html = `
            <div class="text-center text-muted py-3">
                <i class="bi bi-inbox display-6 d-block mb-2"></i>
                Không có hoạt động nào
            </div>
        `;
    } else {
        logs.forEach(log => {
            const timeText = timeAgo(log.createdAt);
            const badgeColor = getActivityBadgeColor(log.action);
            const actionIcon = getActionIcon(log.action);

            html += `
                <div class="activity-item">
                    <div class="d-flex">
                        <div class="flex-shrink-0 me-3">
                            <div class="rounded-circle ${badgeColor} p-2">
                                <i class="bi ${actionIcon} text-white"></i>
                            </div>
                        </div>
                        <div class="flex-grow-1">
                            <div class="d-flex justify-content-between">
                                <h6 class="mb-1">${log.userName || 'System'}</h6>
                                <small class="text-muted">${timeText}</small>
                            </div>
                            <p class="mb-1">${log.action} ${log.module || ''}</p>
                            ${log.description ? `
                                <small class="text-muted d-block">${log.description}</small>
                            ` : ''}
                        </div>
                    </div>
                </div>
            `;
        });
    }

    $('#activityList').html(html);
}

function getActivityBadgeColor(action) {
    switch (action.toUpperCase()) {
        case 'CREATE': return 'bg-success';
        case 'UPDATE': return 'bg-warning';
        case 'DELETE': return 'bg-danger';
        case 'LOGIN': return 'bg-primary';
        case 'VIEW': return 'bg-info';
        default: return 'bg-secondary';
    }
}

function getActionIcon(action) {
    switch (action.toUpperCase()) {
        case 'CREATE': return 'bi-plus-circle';
        case 'UPDATE': return 'bi-pencil-square';
        case 'DELETE': return 'bi-trash';
        case 'LOGIN': return 'bi-box-arrow-in-right';
        case 'VIEW': return 'bi-eye';
        default: return 'bi-activity';
    }
}

function parseVNDate(dateStr) {
    if(!dateStr) return null;

    // Handle ISO format
    if (dateStr.includes('T')) {
        return new Date(dateStr);
    }

    // Handle DD/MM/YYYY HH:mm:ss format
    const [datePart, timePart] = dateStr.split(' ');
    if(!datePart || !timePart) return null;

    const [day, month, year] = datePart.split('/').map(Number);
    const [hour, minute, second] = timePart.split(':').map(Number);

    return new Date(year, month - 1, day, hour, minute, second);
}

function timeAgo(dateStr) {
    const time = parseVNDate(dateStr);
    if (!time) return 'Không xác định';

    const now = new Date();
    const diffMs = now - time;
    const diffMinutes = Math.floor(diffMs / 60000);

    if (diffMinutes < 1) return "Vừa xong";
    if (diffMinutes < 60) return diffMinutes + " phút trước";
    if (diffMinutes < 1440) return Math.floor(diffMinutes / 60) + " giờ trước";
    return Math.floor(diffMinutes / 1440) + " ngày trước";
}

function showActivityError(msg) {
    $('#activityList').html(`
        <div class="alert alert-warning">
            <i class="bi bi-exclamation-triangle me-2"></i>
            ${msg}
        </div>
    `);
}

// ==================== HELPER FUNCTIONS ====================
function formatPrice(price) {
    if (!price) return "Thương lượng";
    const num = parseFloat(price);
    if (num >= 1e9) return (num / 1e9).toFixed(1) + " Tỷ";
    if (num >= 1e6) return (num / 1e6).toFixed(1) + " Triệu";
    return num.toLocaleString("vi-VN") + " VNĐ";
}

function getStatusBadge(statusName) {
    const status = statusName.toLowerCase();
    const badges = {
        'pending': '<span class="badge bg-warning badge-status">Chờ duyệt</span>',
        'active': '<span class="badge bg-success badge-status">Đang hiển thị</span>',
        'rejected': '<span class="badge bg-danger badge-status">Từ chối</span>',
        'paused': '<span class="badge bg-secondary badge-status">Tạm dừng</span>',
        'completed': '<span class="badge bg-info badge-status">Hoàn thành</span>',
        'expired': '<span class="badge bg-dark badge-status">Hết hạn</span>'
    };
    return badges[status] || `<span class="badge bg-secondary badge-status">${statusName}</span>`;
}

// ==================== AUTO REFRESH ====================
setInterval(() => {
    loadDashboardKpis();
    loadMonthlyChart(12);
}, 5 * 60 * 1000);

setInterval(() => {
    loadRecentActivities();
}, 2 * 60 * 1000);