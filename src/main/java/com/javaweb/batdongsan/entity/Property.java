package com.javaweb.batdongsan.entity;

import com.javaweb.batdongsan.enums.Furniture;
import com.javaweb.batdongsan.enums.MoveInTime;
import jakarta.persistence.*;
import jakarta.persistence.CascadeType;
import lombok.*;
import lombok.experimental.FieldDefaults;
import org.hibernate.annotations.*;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Entity
@Data
@NoArgsConstructor
@AllArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE)
@SQLDelete(sql = "UPDATE property SET deleted = true, deleted_date = NOW() WHERE id = ?")
@Where(clause = "deleted = false")
@FilterDef(name = "deletedFilter", parameters = @ParamDef(name = "showDeleted", type = Boolean.class))
@Filter(name = "deletedFilter", condition = "deleted = :showDeleted")
public class Property extends BaseEntity {

    // ====== Thông tin cơ bản ======
    String title;

    @Column(name = "description", columnDefinition = "LONGTEXT")
    String description;

    BigDecimal price;
    Float area;
    String address;

    String city;
    String district;

    // ====== Thông tin chi tiết ======
    Integer room;
    Integer bathroom;

    Integer floorCount;
    String direction;
    String balconyDirection;

    Float roadWidth;
    Float frontWidth;


    String electricPrice;
    String waterPrice;
    String internetPrice;

    // ====== Thông tin liên hệ ======
    String contactName;
    String contactPhone;
    String contactEmail;


    @Enumerated(EnumType.STRING)
    Furniture furniture;

    // ====== Liên kết quan hệ ======
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id")
    User user;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "category_id")
    PropertyCategory category;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "type_id")
    PropertyType type;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "status_id")
    PropertyStatus status;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "project_id")
    Project project;

    @OneToMany(mappedBy = "property", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    List<Image> images = new ArrayList<>();

    // Xóa mềm
    @Column(name = "deleted")
    Boolean deleted = false;

    @Column(name = "deleted_date")
    LocalDateTime deletedDate;

    @Column(name = "deleted_by")
    String deletedBy;

    @Column(name = "deletion_reason")
    String deletionReason;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "approval_status_id")
    private PropertyStatus approvalStatus;

    @Column(name = "reject_reason", columnDefinition = "TEXT")
    private String rejectReason;

    @Column(name = "approved_date")
    private LocalDateTime approvedDate;

    @Column(name = "approved_by")
    private String approvedBy;

    @Column(name = "submitted_date")
    private LocalDateTime submittedDate;

}
