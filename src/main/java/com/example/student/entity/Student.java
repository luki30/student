package com.example.student.entity;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import java.time.LocalDate;
import java.util.Date;

@Entity
@Table(name = "students")
@Schema(description = "学生实体信息")
public class Student {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Schema(description = "学生唯一ID", example = "1")
    private Long id;

    @Column(name = "student_id", unique = true, nullable = false)
    @NotBlank(message = "学号不能为空")
    @Size(min = 8, max = 20, message = "学号长度在8-20个字符之间")
    @Schema(description = "学生学号", example = "20230001")
    private String studentId;

    @Column(nullable = false)
    @NotBlank(message = "姓名不能为空")
    @Size(min = 2, max = 50, message = "姓名长度在2-50个字符之间")
    @Schema(description = "学生姓名", example = "张三")
    private String name;

    @Column
    @Schema(description = "学生性别", example = "男")
    private String gender;

    @Column(name = "birth_date")
    @Past(message = "出生日期必须是一个过去的日期")
    @Schema(description = "出生日期", example = "2000-01-01")
    private LocalDate birthDate;

    @Column
    @Email(message = "邮箱格式不正确")
    @Schema(description = "电子邮箱", example = "zhangsan@example.com")
    private String email;

    @Column
    @Pattern(regexp = "^1[3-9]\\d{9}$", message = "手机号格式不正确")
    @Schema(description = "手机号码", example = "13800138000")
    private String phone;

    @Column
    @Schema(description = "专业名称", example = "计算机科学与技术")
    private String major;

    @Column(name = "enrollment_date")
    @Schema(description = "入学日期", example = "2023-09-01")
    private LocalDate enrollmentDate;

    @Column(name = "created_at", updatable = false)
    @Temporal(TemporalType.TIMESTAMP)
    @Schema(description = "创建时间", example = "2023-09-15T10:30:45", accessMode = Schema.AccessMode.READ_ONLY)
    private Date createdAt;

    @Column(name = "updated_at")
    @Temporal(TemporalType.TIMESTAMP)
    @Schema(description = "更新时间", example = "2023-09-20T14:15:30", accessMode = Schema.AccessMode.READ_ONLY)
    private Date updatedAt;

    // 省略 getter 和 setter 方法（保持不变）


    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getStudentId() {
        return studentId;
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public LocalDate getBirthDate() {
        return birthDate;
    }

    public void setBirthDate(LocalDate birthDate) {
        this.birthDate = birthDate;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getMajor() {
        return major;
    }

    public void setMajor(String major) {
        this.major = major;
    }

    public LocalDate getEnrollmentDate() {
        return enrollmentDate;
    }

    public void setEnrollmentDate(LocalDate enrollmentDate) {
        this.enrollmentDate = enrollmentDate;
    }

    public Date getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Date createdAt) {
        this.createdAt = createdAt;
    }

    public Date getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(Date updatedAt) {
        this.updatedAt = updatedAt;
    }

    @PrePersist
    protected void onCreate() {
        createdAt = new Date();
        updatedAt = new Date();
    }

    @PreUpdate
    protected void onUpdate() {
        updatedAt = new Date();
    }
}