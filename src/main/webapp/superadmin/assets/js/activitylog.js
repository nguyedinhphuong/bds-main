let currentPage = 0;
let pageSize = 20;

$(document).ready(function () {
    loadActivityLogs(currentPage);
});

// =================== LOAD DỮ LIỆU ===================
function loadActivityLogs(page) {
    $("#activityBody").html(`
        <tr>
            <td colspan="8" class="text-center py-3">
                <div class="spinner-border" role="status"></div>
            </td>
        </tr>
    `);

    $.ajax({
        url: "http://localhost:8080/api/activity-logs/getAllLogs",
        method: "GET",
        headers: {
            "Authorization": `Bearer ${localStorage.getItem('accessToken')}`
        },
        data: {
            page: page,
            size: pageSize,
            sortBy: "createdAt",
            sortDir: "DESC"
        },

        success: function (res) {
            if (!res || !res.result) {
                showError("Dữ liệu server trả về không hợp lệ!");
                return;
            }

            let data = res.result;
            renderTable(data.content);
            renderPagination(data);
            currentPage = data.number;
        },

        error: function (xhr) {
            if (xhr.status === 401) {
                alert("Phiên đăng nhập đã hết hạn. Vui lòng đăng nhập lại!");
                window.location.href = "/login";
            } else {
                showError("Không thể tải dữ liệu activity logs");
            }
        }
    });
}

// =================== HIỂN THỊ LỖI ===================
function showError(msg) {
    $("#activityBody").html(`
        <tr>
            <td colspan="8" class="text-danger text-center py-3">${msg}</td>
        </tr>
    `);
}

// =================== BẢNG LOG ===================
function renderTable(logs) {
    let html = "";

    if (!logs || logs.length === 0) {
        html = `<tr><td colspan="8" class="text-center py-3">Không có dữ liệu</td></tr>`;
    } else {
        logs.forEach(log => {
            html += `
                <tr>
                    <td>${log.id}</td>
                    <td>${log.userName}</td>
                    <td>${log.action}</td>
                    <td>${log.module}</td>
                    <td>${log.description ?? ""}</td>
                    <td>${log.ipAddress}</td>
                    <td>${log.userAgent}</td>
                    <td>${log.createdAt}</td>
                </tr>
            `;
        });
    }

    $("#activityBody").html(html);
}

// =================== PHÂN TRANG ===================
function renderPagination(data) {
    let html = "";

    html += data.first
        ? `<li class="page-item disabled"><button class="page-link">Trước</button></li>`
        : `<li class="page-item"><button class="page-link" onclick="loadActivityLogs(${data.number - 1})">Trước</button></li>`;

    for (let i = 0; i < data.totalPages; i++) {
        html += `
            <li class="page-item ${i === data.number ? "active" : ""}">
                <button class="page-link" onclick="loadActivityLogs(${i})">${i + 1}</button>
            </li>
        `;
    }

    html += data.last
        ? `<li class="page-item disabled"><button class="page-link">Sau</button></li>`
        : `<li class="page-item"><button class="page-link" onclick="loadActivityLogs(${data.number + 1})">Sau</button></li>`;

    $("#pagination").html(html);
}


