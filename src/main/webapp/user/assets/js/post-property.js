// =====================================================
// USER POST PROPERTY - FIXED VERSION
// GỬI FILES GIỐNG ADMIN, KHÔNG GỬI URLs
// =====================================================

$(document).ready(function () {
    const CONFIG = {
        API_BASE_URL: 'http://localhost:8080/api',
        UPLOAD_MAX_SIZE: 5 * 1024 * 1024,
        UPLOAD_MAX_FILES: 10
    };

    let currentStep = 1;

    window.nextStep = function(step) {
        if (!validateCurrentStep()) return;
        $('.form-section').hide();
        $('.step-item').removeClass('active completed');
        for (let i = 1; i < step; i++) {
            $(`#step${i}-indicator`).addClass('completed');
        }
        $(`#step${step}-content`).show();
        $(`#step${step}-indicator`).addClass('active');
        currentStep = step;
        window.scrollTo(0, 0);
        if (step === 4) populateReviewSection();
    };

    window.prevStep = function(step) {
        $('.form-section').hide();
        $('.step-item').removeClass('active');
        for (let i = 1; i < step; i++) {
            $(`#step${i}-indicator`).addClass('completed');
        }
        $(`#step${step}-content`).show();
        $(`#step${step}-indicator`).addClass('active');
        currentStep = step;
        window.scrollTo(0, 0);
    };

    window.validateStep1 = function() {
        const title = $('#add-title').val().trim();
        const type = $('#add-property-type').val();
        const category = $('#add-category').val();
        const price = $('#add-price').val();
        const area = $('#add-area').val();

        if (!title) {
            showToast('Vui lòng nhập tiêu đề tin đăng', 'warning');
            return false;
        }
        if (!type || !category) {
            showToast('Vui lòng chọn loại hình và danh mục', 'warning');
            return false;
        }
        if (!price || parseFloat(price) <= 0 || !area || parseFloat(area) <= 0) {
            showToast('Vui lòng nhập giá và diện tích hợp lệ', 'warning');
            return false;
        }
        return true;
    };

    window.validateStep2 = function() {
        const city = $('#add-city').val();
        const district = $('#add-district').val();
        const address = $('#add-address').val().trim();

        if (!city || !district || !address) {
            showToast('Vui lòng nhập đầy đủ địa chỉ', 'warning');
            return false;
        }
        return true;
    };

    window.validateStep3 = function() {
        const contactName = $('#add-contact-name').val().trim();
        const contactPhone = $('#add-contact-phone').val().trim();

        if (PropertyAdd.uploadedFilesTemp.length > 0) {
            showToast('Vui lòng upload hết ảnh chờ trước khi tiếp tục', 'warning');
            return false;
        }

        if (PropertyAdd.uploadedFiles.length === 0) {
            showToast('Vui lòng upload ít nhất 1 ảnh', 'warning');
            return false;
        }

        if (!contactName || !contactPhone) {
            showToast('Vui lòng nhập thông tin liên hệ', 'warning');
            return false;
        }
        return true;
    };

    function validateCurrentStep() {
        switch(currentStep) {
            case 1: return validateStep1();
            case 2: return validateStep2();
            case 3: return validateStep3();
            default: return true;
        }
    }

    function populateReviewSection() {
        $('#review-title').text($('#add-title').val() || 'N/A');
        $('#review-type').text($('#add-property-type option:selected').text() || 'N/A');
        $('#review-category').text($('#add-category option:selected').text() || 'N/A');

        const price = parseFloat($('#add-price').val());
        const priceText = price >= 1000000000
            ? `${(price / 1000000000).toFixed(1)} tỷ VNĐ`
            : price >= 1000000
                ? `${(price / 1000000).toFixed(0)} triệu VNĐ`
                : `${price.toLocaleString('vi-VN')} VNĐ`;
        $('#review-price').text(priceText);
        $('#review-area').text($('#add-area').val() + ' m²');

        const city = $('#add-city option:selected').text();
        const district = $('#add-district option:selected').text();
        const address = $('#add-address').val();
        $('#review-address').text(`${address}, ${district}, ${city}`);

        $('#review-room').text($('#add-room').val() || '0');
        $('#review-bathroom').text($('#add-bathroom').val() || '0');
        $('#review-direction').text($('#add-direction').val() || 'Không xác định');
        $('#review-floor').text($('#add-floor').val() || '0');

        $('#review-contact-name').text($('#add-contact-name').val() || 'N/A');
        $('#review-contact-phone').text($('#add-contact-phone').val() || 'N/A');
        $('#review-contact-email').text($('#add-contact-email').val() || 'Không có');

        const imageCount = PropertyAdd.uploadedFiles.length;
        $('#review-images-count').html(`
            <i class="fas fa-images text-success me-2"></i>
            <strong>${imageCount}</strong> ảnh đã upload thành công
        `);
    }

    // =====================================================
    // PROPERTY ADD MODULE - FIXED
    // =====================================================
    const PropertyAdd = {
        apiUrl: `${CONFIG.API_BASE_URL}/properties/create`,
        token: localStorage.getItem('accessToken'),
        uploadedFiles: [],         // ✅ LƯU FILES (quan trọng!)
        uploadedFilesTemp: [],     // ✅ FILES chờ upload
        cityData: [],

        init() {
            this.bindEvents();
            this.setupImageUpload();
            this.loadDropdownData();
        },

        bindEvents() {
            const self = this;

            $('#btnSubmitProperty').on('click', function(e) {
                e.preventDefault();
                if (!$('#confirm-terms').is(':checked')) {
                    showToast('Vui lòng đồng ý với điều khoản sử dụng', 'warning');
                    return;
                }
                self.saveProperty();
            });

            $('#add-city').on('change', function() {
                const cityId = $(this).val();
                self.loadDistricts(cityId);
            });
        },

        loadDropdownData() {
            this.loadPropertyTypes();
            this.loadPropertyCategories();
            this.loadProjects();
            this.loadCities();
        },

        loadPropertyTypes() {
            $.ajax({
                url: `${CONFIG.API_BASE_URL}/property-types/getAll`,
                method: 'GET',
                headers: {'Authorization': `Bearer ${this.token}`},
                success: (response) => {
                    if (response.code === 1000 && response.result) {
                        const $select = $('#add-property-type');
                        $select.empty().append('<option value="">Chọn loại hình</option>');
                        response.result.forEach(item => {
                            $select.append(`<option value="${item.id}">${item.name}</option>`);
                        });
                    }
                }
            });
        },

        loadPropertyCategories() {
            $.ajax({
                url: `${CONFIG.API_BASE_URL}/property-categories/getAll`,
                method: 'GET',
                headers: {'Authorization': `Bearer ${this.token}`},
                success: (response) => {
                    if (response.code === 1000 && response.result) {
                        const $select = $('#add-category');
                        $select.empty().append('<option value="">Chọn danh mục</option>');
                        response.result.forEach(item => {
                            $select.append(`<option value="${item.id}">${item.name}</option>`);
                        });
                    }
                }
            });
        },

        loadProjects() {
            $.ajax({
                url: `${CONFIG.API_BASE_URL}/projects/getAll`,
                method: 'GET',
                headers: {'Authorization': `Bearer ${this.token}`},
                success: (response) => {
                    if (response.code === 1000 && response.result) {
                        const $select = $('#add-project');
                        $select.empty().append('<option value="">Chọn dự án (nếu có)</option>');
                        response.result.forEach(item => {
                            $select.append(`<option value="${item.id}">${item.name}</option>`);
                        });
                    }
                }
            });
        },

        loadCities() {
            const self = this;
            $.ajax({
                url: `${CONFIG.API_BASE_URL}/city/getAll`,
                method: 'GET',
                headers: {'Authorization': `Bearer ${this.token}`},
                success: (response) => {
                    if (response.code === 1000 && response.result) {
                        self.cityData = response.result;
                        const $select = $('#add-city');
                        $select.empty().append('<option value="">Chọn tỉnh/thành phố</option>');
                        response.result.forEach(item => {
                            $select.append(`<option value="${item.id}">${item.name}</option>`);
                        });
                    }
                }
            });
        },

        loadDistricts(cityId) {
            if (!cityId) {
                $('#add-district').empty().append('<option value="">Chọn quận/huyện</option>').prop('disabled', true);
                return;
            }

            const city = this.cityData.find(c => c.id == cityId);
            if (city && city.districts) {
                const $select = $('#add-district');
                $select.empty().append('<option value="">Chọn quận/huyện</option>');
                city.districts.forEach(item => {
                    $select.append(`<option value="${item.id}">${item.name}</option>`);
                });
                $select.prop('disabled', false);
            }
        },

        setupImageUpload() {
            const self = this;
            const $fileInput = $('#add-images');
            const $dropZone = $('#imageDropZone');

            $dropZone.on('click', function() {
                $fileInput.click();
            });

            $fileInput.on('change', function(e) {
                self.handleFilesTemp(e.target.files);
            });

            $dropZone.on('dragover', function(e) {
                e.preventDefault();
                $(this).addClass('border-primary bg-light');
            });

            $dropZone.on('dragleave', function(e) {
                e.preventDefault();
                $(this).removeClass('border-primary bg-light');
            });

            $dropZone.on('drop', function(e) {
                e.preventDefault();
                $(this).removeClass('border-primary bg-light');
                self.handleFilesTemp(e.originalEvent.dataTransfer.files);
            });

            $('#btnUploadImages').on('click', function(e) {
                e.preventDefault();
                self.uploadSelectedImages();
            });
        },

        handleFilesTemp(files) {
            const self = this;
            let validFiles = 0;

            Array.from(files).forEach(file => {
                if (!file.type.startsWith('image/')) {
                    showToast(`File "${file.name}" không phải hình ảnh`, 'warning');
                    return;
                }

                if (file.size > CONFIG.UPLOAD_MAX_SIZE) {
                    showToast(`File "${file.name}" vượt quá 5MB`, 'warning');
                    return;
                }

                if (self.uploadedFilesTemp.length + self.uploadedFiles.length >= CONFIG.UPLOAD_MAX_FILES) {
                    showToast(`Chỉ được upload tối đa ${CONFIG.UPLOAD_MAX_FILES} ảnh`, 'warning');
                    return;
                }

                self.uploadedFilesTemp.push(file);
                validFiles++;
            });

            if (validFiles > 0) {
                self.renderAllImages();
                showToast(`Đã thêm ${validFiles} ảnh vào danh sách chờ upload`, 'success');
            }
        },

        renderAllImages() {
            const self = this;
            const $preview = $('#imagePreview');
            $preview.empty();

            if (self.uploadedFiles.length === 0 && self.uploadedFilesTemp.length === 0) {
                $preview.hide();
                return;
            }

            $preview.show();

            // Ảnh đã upload thành công
            if (self.uploadedFiles.length > 0) {
                const $section = $('<div class="mb-4"></div>');
                $section.append('<h6 class="text-success mb-3"><i class="fas fa-check-circle me-2"></i>Ảnh đã upload thành công</h6>');

                const $container = $('<div class="d-flex flex-wrap gap-3"></div>');

                self.uploadedFiles.forEach((file, index) => {
                    const reader = new FileReader();
                    reader.onload = function(e) {
                        const $imgCard = $(`
                            <div class="image-preview-item">
                                <img src="${e.target.result}" alt="Ảnh ${index + 1}">
                                <button type="button" class="image-remove-btn" data-index="${index}">
                                    <i class="fas fa-times"></i>
                                </button>
                                ${index === 0 ? '<span class="primary-badge">Ảnh chính</span>' : ''}
                            </div>
                        `);
                        $container.append($imgCard);
                    };
                    reader.readAsDataURL(file);
                });

                $section.append($container);
                $preview.append($section);
            }

            // Ảnh chờ upload
            if (self.uploadedFilesTemp.length > 0) {
                const $section = $('<div class="mb-4"></div>');
                $section.append('<h6 class="text-warning mb-3"><i class="fas fa-clock me-2"></i>Ảnh chờ upload</h6>');

                const $container = $('<div class="d-flex flex-wrap gap-3"></div>');

                self.uploadedFilesTemp.forEach((file, index) => {
                    const reader = new FileReader();
                    reader.onload = function(e) {
                        const $imgCard = $(`
                            <div class="image-preview-item" style="opacity: 0.7;">
                                <img src="${e.target.result}" alt="Ảnh chờ upload">
                                <button type="button" class="image-remove-btn" data-temp-index="${index}">
                                    <i class="fas fa-times"></i>
                                </button>
                                <span class="primary-badge bg-warning">Chưa upload</span>
                            </div>
                        `);
                        $container.append($imgCard);
                    };
                    reader.readAsDataURL(file);
                });

                $section.append($container);
                $preview.append($section);
            }

            // Event handlers
            $preview.off('click', '.image-remove-btn').on('click', '.image-remove-btn', function() {
                const index = $(this).data('index');
                const tempIndex = $(this).data('temp-index');

                if (index !== undefined) {
                    self.uploadedFiles.splice(index, 1);
                }
                if (tempIndex !== undefined) {
                    self.uploadedFilesTemp.splice(tempIndex, 1);
                }

                self.renderAllImages();
            });
        },

        uploadSelectedImages() {
            const self = this;

            if (self.uploadedFilesTemp.length === 0) {
                showToast('Chưa có ảnh nào để upload', 'warning');
                return;
            }

            const $btn = $('#btnUploadImages');
            $btn.prop('disabled', true).html('<span class="spinner-border spinner-border-sm me-2"></span>Đang upload...');

            let successCount = 0;
            let errorCount = 0;
            const total = self.uploadedFilesTemp.length;

            const uploadNext = (index) => {
                if (index >= total) {
                    $btn.prop('disabled', false).html('<i class="fas fa-cloud-upload-alt me-1"></i> Upload ảnh');

                    if (errorCount > 0) {
                        showToast(`Upload xong: ${successCount} thành công, ${errorCount} thất bại`, 'warning');
                    } else {
                        showToast(`Upload thành công ${successCount} ảnh!`, 'success');
                    }

                    // ✅ LƯU FILES THÀNH CÔNG VÀO uploadedFiles
                    self.uploadedFiles = self.uploadedFiles.concat(
                        self.uploadedFilesTemp.slice(0, successCount)
                    );
                    self.uploadedFilesTemp = [];
                    self.renderAllImages();
                    return;
                }

                const file = self.uploadedFilesTemp[index];
                const formData = new FormData();
                formData.append('file', file);

                $.ajax({
                    url: `${CONFIG.API_BASE_URL}/cloudinary/upload`,
                    method: 'POST',
                    processData: false,
                    contentType: false,
                    headers: {'Authorization': `Bearer ${self.token}`},
                    data: formData,
                    success: function(response) {
                        if (response && response.code === 200 && response.result && response.result.url) {
                            successCount++;
                        } else {
                            errorCount++;
                        }
                        uploadNext(index + 1);
                    },
                    error: function() {
                        errorCount++;
                        uploadNext(index + 1);
                    }
                });
            };

            uploadNext(0);
        },

        // ✅ SAVE PROPERTY - GỬI FILES GIỐNG ADMIN
        saveProperty() {
            const self = this;

            if (self.uploadedFilesTemp.length > 0) {
                showToast('Vui lòng upload hết ảnh chờ trước khi đăng tin', 'warning');
                return;
            }

            if (self.uploadedFiles.length === 0) {
                showToast('Vui lòng upload ít nhất 1 ảnh cho bất động sản', 'warning');
                return;
            }

            const formData = new FormData();

            // Basic information
            formData.append('title', $('#add-title').val().trim());

            const description = tinymce.get('add-description') ?
                tinymce.get('add-description').getContent() :
                $('#add-description').val();
            formData.append('description', description || '');

            formData.append('price', parseFloat($('#add-price').val()));
            formData.append('area', parseFloat($('#add-area').val()));
            formData.append('address', $('#add-address').val().trim());

            // Numeric fields
            formData.append('room', parseInt($('#add-room').val()) || 0);
            formData.append('bathroom', parseInt($('#add-bathroom').val()) || 0);
            formData.append('floorCount', parseInt($('#add-floor').val()) || 0);
            formData.append('roadWidth', parseFloat($('#add-road-width').val()) || 0);
            formData.append('frontWidth', parseFloat($('#add-front-width').val()) || 0);

            // Optional fields
            const direction = $('#add-direction').val();
            if (direction) formData.append('direction', direction);

            const balconyDirection = $('#add-balcony-direction').val();
            if (balconyDirection) formData.append('balconyDirection', balconyDirection);

            const furniture = $('#add-furniture').val();
            if (furniture) formData.append('furniture', furniture);

            // Utilities
            const electricPrice = $('#add-electric-price').val();
            if (electricPrice) formData.append('electricPrice', electricPrice);

            const waterPrice = $('#add-water-price').val();
            if (waterPrice) formData.append('waterPrice', waterPrice);

            const internetPrice = $('#add-internet-price').val();
            if (internetPrice) formData.append('internetPrice', internetPrice);

            // Foreign keys
            formData.append('typeId', parseInt($('#add-property-type').val()));
            formData.append('categoryId', parseInt($('#add-category').val()));
            formData.append('cityId', parseInt($('#add-city').val()));
            formData.append('districtId', parseInt($('#add-district').val()));

            const projectId = $('#add-project').val();
            if (projectId) formData.append('projectId', parseInt(projectId));

            // Contact information
            formData.append('contactName', $('#add-contact-name').val().trim());
            formData.append('contactPhone', $('#add-contact-phone').val().trim());

            const contactEmail = $('#add-contact-email').val();
            if (contactEmail) formData.append('contactEmail', contactEmail);

            // ✅ GỬI FILES (GIỐNG ADMIN) - KHÔNG GỬI URLs
            console.log('🔍 DEBUG - Uploaded Files:', self.uploadedFiles.length);
            self.uploadedFiles.forEach((file, index) => {
                console.log(`  → Appending images[${index}]:`, file.name);
                formData.append('images', file);
            });

            // 🔍 DEBUG: Hiển thị FormData
            console.log('🔍 DEBUG - FormData contents:');
            for (let pair of formData.entries()) {
                if (pair[1] instanceof File) {
                    console.log(`  ${pair[0]}: [File: ${pair[1].name}]`);
                } else {
                    console.log(`  ${pair[0]}: ${pair[1]}`);
                }
            }

            const $btn = $('#btnSubmitProperty');
            $btn.prop('disabled', true).html('<span class="spinner-border spinner-border-sm me-2"></span>Đang đăng tin...');

            $.ajax({
                url: self.apiUrl,
                method: 'POST',
                data: formData,
                processData: false,
                contentType: false,
                headers: {'Authorization': `Bearer ${self.token}`},
                success: function(response) {
                    console.log('✅ SUCCESS Response:', response);
                    console.log('✅ Response imageUrls:', response.result?.imageUrls || response.imageUrls || response.images);

                    $btn.prop('disabled', false).html('<i class="fas fa-paper-plane me-2"></i> Đăng tin ngay');

                    if (response && (response.code === 1000 || response.id || response.result)) {
                        Swal.fire({
                            icon: 'success',
                            title: 'Đăng tin thành công!',
                            html: `
                                <p>Tin đăng của bạn đã được gửi thành công.</p>
                                <p class="text-muted small">Tin đăng sẽ được kiểm duyệt trong vòng 24 giờ.</p>
                            `,
                            confirmButtonText: 'Xem tin đăng',
                            confirmButtonColor: '#3498db',
                            showCancelButton: true,
                            cancelButtonText: 'Đăng tin mới'
                        }).then((result) => {
                            if (result.isConfirmed) {
                                window.location.href = `/customer/my-properties`;
                            } else {
                                self.resetForm();
                                nextStep(1);
                            }
                        });
                    } else {
                        showToast('Đăng tin thất bại. Vui lòng thử lại.', 'danger');
                    }
                },
                error: function(err) {
                    $btn.prop('disabled', false).html('<i class="fas fa-paper-plane me-2"></i> Đăng tin ngay');
                    console.error('❌ ERROR:', err);
                    console.error('❌ Response:', err.responseJSON);

                    const errorMsg = err.responseJSON ?
                        err.responseJSON.message || 'Lỗi server' :
                        'Lỗi kết nối. Vui lòng thử lại.';
                    showToast(errorMsg, 'danger');
                }
            });
        },

        resetForm() {
            $('#propertyForm')[0].reset();

            if (tinymce.get('add-description')) {
                tinymce.get('add-description').setContent('');
            }

            this.uploadedFiles = [];
            this.uploadedFilesTemp = [];

            $('#imagePreview').empty().hide();

            $('#add-district').empty().append('<option value="">Chọn quận/huyện</option>')
                .prop('disabled', true);

            $('.step-item').removeClass('active completed');
            $('#step1-indicator').addClass('active');

            $('[id$="content"]').hide();
            $('#step1-content').show();

            currentStep = 1;
        }
    };

    PropertyAdd.init();
    window.PropertyAdd = PropertyAdd;

    // =====================================================
    // UTILITY FUNCTIONS
    // =====================================================
    function showToast(message, type = 'info') {
        let toastContainer = $('#toast-container');
        if (toastContainer.length === 0) {
            $('body').append('<div id="toast-container" class="position-fixed top-0 end-0 p-3" style="z-index: 9999"></div>');
            toastContainer = $('#toast-container');
        }

        const bgClassMap = {
            'success': 'bg-success',
            'danger': 'bg-danger',
            'warning': 'bg-warning',
            'info': 'bg-info'
        };
        const bgClass = bgClassMap[type] || 'bg-info';

        const toastHtml = `
            <div class="toast align-items-center text-white ${bgClass} border-0" role="alert">
                <div class="d-flex">
                    <div class="toast-body">${message}</div>
                    <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
                </div>
            </div>
        `;

        const $toast = $(toastHtml);
        toastContainer.append($toast);

        const toast = new bootstrap.Toast($toast[0], {
            autohide: true,
            delay: 3000
        });
        toast.show();

        $toast.on('hidden.bs.toast', function() {
            $(this).remove();
        });
    }

    window.showToast = showToast;

    // Price calculator
    $('#add-area, #add-price').on('input', function() {
        const area = parseFloat($('#add-area').val());
        const price = parseFloat($('#add-price').val());

        if (area > 0 && price > 0) {
            const perM2 = price / area;
            $('#pricePerM2Display').text(perM2.toLocaleString('vi-VN') + ' VNĐ/m²');
        } else {
            $('#pricePerM2Display').text('-');
        }
    });

    $('#add-price').on('input', function() {
        const value = $(this).val();
        if (!value) {
            $('#price-preview').text('');
            return;
        }

        const num = parseInt(value);
        const formatted = num.toLocaleString('vi-VN');
        let shortForm = '';

        if (num >= 1000000000) {
            shortForm = (num / 1000000000).toFixed(2).replace(/\.00$/, '') + ' tỷ';
        } else if (num >= 1000000) {
            shortForm = (num / 1000000).toFixed(2).replace(/\.00$/, '') + ' triệu';
        } else if (num > 1000) {
            shortForm = (num / 1000) + ' nghìn';
        } else {
            shortForm = num + ' đồng';
        }

        $('#price-preview').text(`${formatted} VNĐ (${shortForm})`);
    });

    // TinyMCE
    tinymce.init({
        selector: '#add-description',
        height: 400,
        menubar: false,
        plugins: [
            'advlist', 'autolink', 'lists', 'link', 'charmap', 'preview',
            'searchreplace', 'visualblocks', 'code', 'fullscreen',
            'insertdatetime', 'table', 'help', 'wordcount'
        ],
        toolbar: 'undo redo | formatselect | bold italic | ' +
            'alignleft aligncenter alignright alignjustify | ' +
            'bullist numlist outdent indent | removeformat | help',
        content_style: 'body { font-family: Arial, sans-serif; font-size: 14px }',
        language: 'vi'
    });

    // User info
    function loadUserInfo() {
        const token = localStorage.getItem('accessToken');
        $.ajax({
            url: `${CONFIG.API_BASE_URL}/users/getMyInfo`,
            method: 'GET',
            headers: {'Authorization': `Bearer ${token}`},
            success: (response) => {
                if (response.code === 1000 && response.result) {
                    $('#user-name').text(response.result.name || 'User');
                }
            }
        });
    }

    $('#btn-logout').on('click', function() {
        localStorage.removeItem('accessToken');
        localStorage.removeItem('userRoles');
        window.location.href = '/login';
    });

    loadUserInfo();

    // Load stats
    function loadPropertyStats() {
        const token = localStorage.getItem('accessToken');
        $.ajax({
            url: `${CONFIG.API_BASE_URL}/properties/my-stats`,
            method: 'GET',
            headers: {'Authorization': `Bearer ${token}`},
            success: (response) => {
                if (response && response.result) {
                    const stats = response.result;
                    $('#stat-active').text(stats.active || 0);
                    $('#stat-pending').text(stats.pending || 0);
                    $('#stat-rejected').text(stats.rejected || 0);
                    $('#stat-total').text(stats.total || 0);
                }
            }
        });
    }

    loadPropertyStats();
});