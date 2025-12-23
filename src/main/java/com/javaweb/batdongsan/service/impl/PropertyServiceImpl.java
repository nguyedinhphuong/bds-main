package com.javaweb.batdongsan.service.impl;

import com.javaweb.batdongsan.converter.PropertyConverter;
import com.javaweb.batdongsan.entity.*;
import com.javaweb.batdongsan.enums.ModuleType;
import com.javaweb.batdongsan.exception.AppException;
import com.javaweb.batdongsan.exception.ErrorCode;
import com.javaweb.batdongsan.model.request.property.PropertyFilterRequest;
import com.javaweb.batdongsan.model.request.property.PropertyRequest;
import com.javaweb.batdongsan.model.response.property.PropertyResponse;
import com.javaweb.batdongsan.repository.*;
import com.javaweb.batdongsan.repository.impl.PropertyRepositoryImpl;
import com.javaweb.batdongsan.service.ActivityLogService;
import com.javaweb.batdongsan.service.CloudinaryService;
import com.javaweb.batdongsan.service.PropertyService;
import com.javaweb.batdongsan.utils.ActivityLogHelper;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.*;
import java.util.concurrent.CompletableFuture;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)

public class PropertyServiceImpl implements PropertyService {

    final PropertyRepository propertyRepository;
    final PropertyConverter propertyConverter;
    final CloudinaryService cloudinaryService;
    final ImageRepository imageRepository;
    final PropertyCategoryRepository categoryRepository;
    final PropertyTypeRepository typeRepository;
    final PropertyStatusRepository statusRepository;
    final ProjectRepository projectRepository;
    final UserRepository userRepository;
    final PropertyRepositoryImpl propertyRepositoryImpl;
    final CityRepository cityRepository;
    final DistrictRepository districtRepository;
    final ActivityLogHelper activityLogHelper;
    @Autowired
    private PropertyStatusRepository propertyStatusRepository;
    private User getCurrentUser() {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        String username = authentication.getName();

        return userRepository.findByName(username)
                .orElseThrow(() -> new AppException(ErrorCode.USER_NOT_FOUND));
    }

    @Override
    public PropertyResponse createProperty(PropertyRequest request) {
        User user = getCurrentUser();

        // === TẠO PROPERTY TRƯỚC ===
        PropertyCategory category = request.getCategoryId() != null ?
                categoryRepository.findById(request.getCategoryId()).orElse(null) : null;
        PropertyType type = request.getTypeId() != null ?
                typeRepository.findById(request.getTypeId()).orElse(null) : null;
        PropertyStatus status = request.getStatusId() != null ?
                statusRepository.findById(request.getStatusId()).orElse(null) : null;
        Project project = request.getProjectId() != null ?
                projectRepository.findById(request.getProjectId()).orElse(null) : null;
        PropertyStatus pendingStatus = propertyStatusRepository.findByNameIgnoreCase("pending")
                .orElseThrow(() -> new RuntimeException("Không tìm thấy trạng thái 'pending' trong hệ thống"));


        Property property = propertyConverter.toEntity(request, category, type, status, project, user, null, null);
        // Xử lý city/district
        if (request.getCityId() != null) {
            City city = cityRepository.findById(request.getCityId())
                    .orElseThrow(() -> new RuntimeException("City not found"));
            property.setCity(city.getName());
        } else if (request.getCity() != null && !request.getCity().isBlank()) {
            City city = cityRepository.findByNameIgnoreCase(request.getCity().trim())
                    .orElseThrow(() -> new RuntimeException("City not found by name"));
            property.setCity(city.getName());
        }

        if (request.getDistrictId() != null) {
            District district = districtRepository.findById(request.getDistrictId())
                    .orElseThrow(() -> new RuntimeException("District not found"));
            property.setDistrict(district.getName());
        } else if (request.getDistrict() != null && !request.getDistrict().isBlank()) {
            District district = districtRepository.findByNameIgnoreCase(request.getDistrict().trim())
                    .orElseThrow(() -> new RuntimeException("District not found by name"));
            property.setDistrict(district.getName());
        }
// ====== SET CÁC TRƯỜNG CƠ BẢN (CŨ - GIỮ NGUYÊN) ======
        property.setCreatedBy(user.getName());
        property.setRoom(request.getRoom());
        property.setBathroom(request.getBathroom());
        property.setDirection(request.getDirection());
        property.setDescription(request.getDescription());
        property.setTitle(request.getTitle());
// ====== SET CÁC TRƯỜNG MỚI BỔ SUNG ======
        property.setFloorCount(request.getFloorCount()); // Số tầng
        property.setBalconyDirection(request.getBalconyDirection()); // Hướng ban công
        property.setRoadWidth(request.getRoadWidth()); // Đường vào
        property.setFrontWidth(request.getFrontWidth()); // Mặt tiền
        property.setElectricPrice(request.getElectricPrice()); // Giá điện
        property.setWaterPrice(request.getWaterPrice()); // Giá nước
        property.setInternetPrice(request.getInternetPrice()); // GIa intrernert
        property.setContactName(request.getContactName()); // Tên liên hệ
        property.setContactPhone(request.getContactPhone()); // SDt Lien he
        property.setContactEmail(request.getContactEmail()); // Email lien he
        property.setFurniture(request.getFurniture()); // Nội thất

        property.setApprovalStatus(pendingStatus);

        // === XỬ LÝ ẢNH ===
        List<Image> newImages = new ArrayList<>();
        if (request.getImages() != null && request.getImages().length > 0) {
            Property finalProperty = property;

            List<CompletableFuture<Image>> uploadFutures = Arrays.stream(request.getImages())
                    .map(file -> cloudinaryService.uploadFile(file)
                            .thenApply(url -> {
                                Image image = new Image();
                                image.setImageUrl(url);
                                image.setProperty(finalProperty);
                                image.setCreatedBy(user.getName());
                                return image;
                            })
                            .exceptionally(ex -> {
                                System.err.println("Upload lỗi: " + ex.getMessage());
                                return null;
                            })
                    )
                    .collect(Collectors.toList());

            newImages = uploadFutures.stream()
                    .map(CompletableFuture::join)
                    .filter(Objects::nonNull)
                    .collect(Collectors.toList());

            // GÁN ẢNH VÀO PROPERTY TRƯỚC KHI SAVE
            property.setImages(newImages);
        }

        // === LƯU PROPERTY SAU KHI ĐÃ GÁN ẢNH ===
        property = propertyRepository.save(property);
        activityLogHelper.logCreate(
                ModuleType.PROPERTY,
                property.getId(),
                String.format(
                        "%s - %s - Giá: %s - Diện tích: %s m²",
                        property.getTitle(),
                        property.getAddress(),
                        property.getPrice(),
                        property.getArea()
                )
        );
        if (!newImages.isEmpty()) {
            imageRepository.saveAll(newImages);
            imageRepository.flush();
        }

        // === DEBUG ===
        System.out.println("=== CREATE PROPERTY DEBUG ===");
        System.out.println("Property ID: " + property.getId());
        System.out.println("Approval Status: " + property.getApprovalStatus().getName());
        System.out.println("Images count: " + (property.getImages() != null ? property.getImages().size() : 0));
        if (property.getImages() != null) {
            property.getImages().forEach(img -> System.out.println("Image URL: " + img.getImageUrl()));
        }

        return propertyConverter.toResponse(property);
    }

    @Override
    public List<PropertyResponse> getAllProperties() {
        List<Property> properties = propertyRepository.findActiveProperties();
        List<PropertyResponse> responses = new ArrayList<>();

        for (Property property : properties) {
            responses.add(propertyConverter.toResponse(property));
        }
        return responses;
    }

    @Override
    public PropertyResponse getPropertyById(Long id) {
        Optional<Property> propertyOpt = propertyRepository.findById(id);

        if (propertyOpt.isPresent()) {

            return propertyOpt.map(propertyConverter::toResponse).orElse(null);
        }
        return null;
    }


    @Override
    public PropertyResponse updateProperty(Long id, PropertyRequest request) {
        User user = getCurrentUser();
        Property property = propertyRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Không tìm thấy bất động sản với ID: " + id));

        List<String> changes = desriptionForm(property, request);
        // ============ CẬP NHẬT THÔNG TIN CƠ BẢN ============
        PropertyCategory category = categoryRepository.findById(request.getCategoryId()).orElse(null);
        PropertyType type = typeRepository.findById(request.getTypeId()).orElse(null);
        PropertyStatus status = statusRepository.findById(request.getStatusId()).orElse(null);
        Project project = request.getProjectId() != null
                ? projectRepository.findById(request.getProjectId()).orElse(null)
                : null;

        property.setTitle(request.getTitle());
        property.setDescription(request.getDescription());
        property.setPrice(request.getPrice());
        property.setArea(request.getArea());
        property.setAddress(request.getAddress());
        property.setRoom(request.getRoom());
        property.setBathroom(request.getBathroom());
        property.setDirection(request.getDirection());
        property.setModifiedBy(user.getName());
        property.setCategory(category);
        property.setType(type);
        property.setStatus(status);
        property.setProject(project);

        // ====== CẬP NHẬT CÁC TRƯỜNG MỚI BỔ SUNG ======
        property.setFloorCount(request.getFloorCount()); // Số tầng
        property.setBalconyDirection(request.getBalconyDirection()); // Hướng ban công
        property.setRoadWidth(request.getRoadWidth()); // Đường vào
        property.setFrontWidth(request.getFrontWidth()); // Mặt tiền
        property.setElectricPrice(request.getElectricPrice()); // Giá điện
        property.setWaterPrice(request.getWaterPrice()); // Giá nước
        property.setInternetPrice(request.getInternetPrice()); // Giá internet
        property.setContactName(request.getContactName()); // Tên liên hệ
        property.setContactPhone(request.getContactPhone()); // SĐT liên hệ
        property.setContactEmail(request.getContactEmail()); // Email liên hệ
        property.setFurniture(request.getFurniture()); // Nội thất

        // ============= XỬ LÝ TỈNH QUẬN =============
        if (request.getCityId() != null) {
            City city = cityRepository.findById(request.getCityId())
                    .orElseThrow(() -> new RuntimeException("Tỉnh/thành phố không tìm thấy"));
            property.setCity(city.getName());
        } else if (request.getCity() != null && !request.getCity().isBlank()) {
            City city = cityRepository.findByNameIgnoreCase(request.getCity().trim())
                    .orElseThrow(() -> new RuntimeException("Tỉnh/thành phố Không tìm thấy tên"));
            property.setCity(city.getName());
        }

        if (request.getDistrictId() != null) {
            District district = districtRepository.findById(request.getDistrictId())
                    .orElseThrow(() -> new RuntimeException("Quận/huyện không tìm thấy"));
            property.setDistrict(district.getName());
        } else if (request.getDistrict() != null && !request.getDistrict().isBlank()) {
            District district = districtRepository.findByNameIgnoreCase(request.getDistrict().trim())
                    .orElseThrow(() -> new RuntimeException("Quận/huyện Không tìm thấy tên"));
            property.setDistrict(district.getName());
        }

        // ============= XỬ LÝ ẢNH =============
        // CHỈ XỬ LÝ NẾU CÓ ẢNH MỚI
        if (request.getImages() != null && request.getImages().length > 0) {
            System.out.println("=== CÓ ẢNH MỚI - BẮT ĐẦU XỬ LÝ ===");
            System.out.println("Số ảnh mới: " + request.getImages().length);

            // Xóa ảnh cũ
            if (property.getImages() != null && !property.getImages().isEmpty()) {
                List<Image> oldImages = new ArrayList<>(property.getImages());
                property.getImages().clear();
                imageRepository.deleteAll(oldImages);
                imageRepository.flush();
                System.out.println("Đã xóa " + oldImages.size() + " ảnh cũ");
            }

            // Upload ảnh mới
            Property finalProperty = property;
            List<CompletableFuture<Image>> uploadFutures = Arrays.stream(request.getImages())
                    .map(file -> cloudinaryService.uploadFile(file)
                            .thenApply(url -> {
                                Image image = new Image();
                                image.setImageUrl(url);
                                image.setProperty(finalProperty);
                                image.setCreatedBy(user.getName());
                                return image;
                            })
                            .exceptionally(ex -> {
                                System.err.println("Upload lỗi: " + ex.getMessage());
                                return null;
                            })
                    )
                    .collect(Collectors.toList());

            List<Image> newImages = uploadFutures.stream()
                    .map(CompletableFuture::join)
                    .filter(Objects::nonNull)
                    .collect(Collectors.toList());

            property.getImages().addAll(newImages);
            System.out.println("Đã thêm " + newImages.size() + " ảnh mới");
        } else {
            System.out.println("=== KHÔNG CÓ ẢNH MỚI - GIỮ NGUYÊN ẢNH CŨ ===");
        }

        // Lưu property
        property = propertyRepository.save(property);
        String updateDetails;
        if (changes.isEmpty()) {
            updateDetails = String.format("%s - %s | Không có thay đổi",
                    property.getTitle(), property.getAddress());
        } else {
            updateDetails = String.format("%s - %s | Thay đổi: %s",
                    property.getTitle(),
                    property.getAddress(),
                    String.join(" | ", changes));
        }

        activityLogHelper.logUpdate(
                ModuleType.PROPERTY,
                property.getId(),
                updateDetails
        );
        // ========== DEBUG =========
        System.out.println("=== UPDATE PROPERTY DEBUG ===");
        System.out.println("Property ID: " + property.getId());
        System.out.println("Images count: " + (property.getImages() != null ? property.getImages().size() : 0));
        if (property.getImages() != null) {
            property.getImages().forEach(img ->
                    System.out.println("Image URL: " + img.getImageUrl()));
        }

        return propertyConverter.toResponse(property);
    }

    @Override
    public void deleteProperty(Long id) {
        User user = getCurrentUser();
        Property property = propertyRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Không tìm thấy bất động sản" + id));

        String propertyInfo = String.format("%s - %s - Giá: %s - Diện tích: %s m²",
                property.getTitle(),
                property.getAddress(),
                property.getPrice(),
                property.getArea());

        property.setDeleted(true);
        property.setDeletedDate(LocalDateTime.now());
        property.setDeletedBy(user.getName());

        propertyRepository.save(property);

        activityLogHelper.logDelete(
                ModuleType.PROPERTY,
                id,
                propertyInfo
        );
    }

    @Override
    public Map<String, Object> getPropertyStatistics() {

        Long thisMonth = propertyRepository.countPropertiesThisMonth();
        Long lastMonth = propertyRepository.countPropertiesLastMonth();
        Long active = propertyRepository.countActiveProperties();
        Long rentOrSale = propertyRepository.countForRentOrSaleProperties();

        double growthRate = 0.0;

        if (lastMonth != null && lastMonth > 0) {
            growthRate = ((double) (thisMonth - lastMonth) / lastMonth) * 100;
        } else if (thisMonth > 0) {
            growthRate = 100.0;
        }

        Map<String, Object> map = new HashMap<>();
        map.put("totalThisMonth", thisMonth);
        map.put("totalLastMonth", lastMonth);
        map.put("growthRate", Math.round(growthRate * 100.0) / 100.0); // Làm tròn 2 chưcx số
        map.put("totalActiveProperties", active);
        map.put("totalRentOrSaleProperties", rentOrSale);
        return map;
    }

    @Override
    public List<PropertyResponse> getAllProperties(PropertyFilterRequest filter) {

        if (filter.getCityId() != null) {
            cityRepository.findById(filter.getCityId())
                    .ifPresent(city -> filter.setCity(city.getName()));
        }
        if (filter.getDistrictId() != null) {
            districtRepository.findById(filter.getDistrictId())
                    .ifPresent(district -> filter.setDistrict(district.getName()));
        }
        List<Property> properties = propertyRepositoryImpl.findAllProperties(filter);
        return properties.stream()
                .map(propertyConverter::toResponse)
                .collect(Collectors.toList());
    }

    private List<String> desriptionForm(Property property, PropertyRequest request){
        List<String> changes = new ArrayList<>();

        if(!Objects.equals(property.getTitle(), request.getTitle())){
            changes.add(String.format("Tiêu đề: '%s'  thành  '%s ", property.getTitle(), request.getTitle()));
        }
        if (!Objects.equals(property.getPrice(), request.getPrice())) {
            changes.add(String.format("Giá: %s → %s", property.getPrice(), request.getPrice()));
        }

        if (!Objects.equals(property.getArea(), request.getArea())) {
            changes.add(String.format("Diện tích: %s m² → %s m²", property.getArea(), request.getArea()));
        }

        if (!Objects.equals(property.getAddress(), request.getAddress())) {
            changes.add(String.format("Địa chỉ: '%s' → '%s'", property.getAddress(), request.getAddress()));
        }

        if (!Objects.equals(property.getRoom(), request.getRoom())) {
            changes.add(String.format("Phòng: %s → %s", property.getRoom(), request.getRoom()));
        }

        if (!Objects.equals(property.getBathroom(), request.getBathroom())) {
            changes.add(String.format("Phòng tắm: %s → %s", property.getBathroom(), request.getBathroom()));
        }

        if (!Objects.equals(property.getDirection(), request.getDirection())) {
            changes.add(String.format("Hướng: '%s' → '%s'", property.getDirection(), request.getDirection()));
        }

        // So sánh các trường mới
        if (!Objects.equals(property.getFloorCount(), request.getFloorCount())) {
            changes.add(String.format("Số tầng: %s → %s", property.getFloorCount(), request.getFloorCount()));
        }

        if (!Objects.equals(property.getBalconyDirection(), request.getBalconyDirection())) {
            changes.add(String.format("Hướng ban công: '%s' → '%s'",
                    property.getBalconyDirection(), request.getBalconyDirection()));
        }

        if (!Objects.equals(property.getRoadWidth(), request.getRoadWidth())) {
            changes.add(String.format("Đường vào: %s m → %s m",
                    property.getRoadWidth(), request.getRoadWidth()));
        }

        if (!Objects.equals(property.getFrontWidth(), request.getFrontWidth())) {
            changes.add(String.format("Mặt tiền: %s m → %s m",
                    property.getFrontWidth(), request.getFrontWidth()));
        }

        if (!Objects.equals(property.getElectricPrice(), request.getElectricPrice())) {
            changes.add(String.format("Giá điện: %s → %s",
                    property.getElectricPrice(), request.getElectricPrice()));
        }

        if (!Objects.equals(property.getWaterPrice(), request.getWaterPrice())) {
            changes.add(String.format("Giá nước: %s → %s",
                    property.getWaterPrice(), request.getWaterPrice()));
        }

        if (!Objects.equals(property.getInternetPrice(), request.getInternetPrice())) {
            changes.add(String.format("Giá internet: %s → %s",
                    property.getInternetPrice(), request.getInternetPrice()));
        }

        if (!Objects.equals(property.getContactName(), request.getContactName())) {
            changes.add(String.format("Tên liên hệ: '%s' → '%s'",
                    property.getContactName(), request.getContactName()));
        }

        if (!Objects.equals(property.getContactPhone(), request.getContactPhone())) {
            changes.add(String.format("SĐT liên hệ: '%s' → '%s'",
                    property.getContactPhone(), request.getContactPhone()));
        }

        if (!Objects.equals(property.getContactEmail(), request.getContactEmail())) {
            changes.add(String.format("Email liên hệ: '%s' → '%s'",
                    property.getContactEmail(), request.getContactEmail()));
        }

        if (!Objects.equals(property.getFurniture(), request.getFurniture())) {
            changes.add(String.format("Nội thất: '%s' → '%s'",
                    property.getFurniture(), request.getFurniture()));
        }

        // Các trường khác
        PropertyCategory newCategory = categoryRepository.findById(request.getCategoryId()).orElse(null);
        Long oldCategoryId = property.getCategory() != null ? property.getCategory().getId() : null;
        if (!Objects.equals(oldCategoryId, request.getCategoryId())) {
            changes.add(String.format("Danh mục: '%s' → '%s'",
                    property.getCategory() != null ? property.getCategory().getName() : "Không có",
                    newCategory != null ? newCategory.getName() : "Không có"));
        }

        // So sánh Type
        PropertyType newType = typeRepository.findById(request.getTypeId()).orElse(null);
        Long oldTypeId = property.getType() != null ? property.getType().getId() : null;
        if (!Objects.equals(oldTypeId, request.getTypeId())) {
            changes.add(String.format("Loại: '%s' → '%s'",
                    property.getType() != null ? property.getType().getName() : "Không có",
                    newType != null ? newType.getName() : "Không có"));
        }

        PropertyStatus newStatus = statusRepository.findById(request.getStatusId()).orElse(null);
        Long oldStatusId = property.getStatus() != null ? property.getStatus().getId() : null;
        if (!Objects.equals(oldStatusId, request.getStatusId())) {
            changes.add(String.format("Trạng thái: '%s' → '%s'",
                    property.getStatus() != null ? property.getStatus().getName() : "Không có",
                    newStatus != null ? newStatus.getName() : "Không có"));
        }

        Project newProject = request.getProjectId() != null
                ? projectRepository.findById(request.getProjectId()).orElse(null)
                : null;
        Long oldProjectId = property.getProject() != null ? property.getProject().getId() : null;
        if (!Objects.equals(oldProjectId, request.getProjectId())) {
            changes.add(String.format("Dự án: '%s' → '%s'",
                    property.getProject() != null ? property.getProject().getName() : "Không có",
                    newProject != null ? newProject.getName() : "Không có"));
        }

        if (request.getImages() != null && request.getImages().length > 0) {
            int oldImageCount = property.getImages() != null ? property.getImages().size() : 0;
            changes.add(String.format("Ảnh: %d ảnh cũ → %d ảnh mới",
                    oldImageCount, request.getImages().length));
        }


        return changes;
    }
}
