package com.example.student.controller;

import com.example.student.entity.Student;
import com.example.student.service.StudentService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.util.StringUtils;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;
import java.util.List;

@Controller
@RequestMapping("/students")
@Tag(name = "学生管理", description = "学生信息管理接口")
public class StudentController {

    private final StudentService studentService;

    @Autowired
    public StudentController(StudentService studentService) {
        this.studentService = studentService;
    }

    // RESTful API 方法

    @Operation(summary = "获取所有学生", description = "返回所有学生信息")
    @GetMapping("/api")
    @ResponseBody
    public ResponseEntity<List<Student>> getAllStudentsApi() {
        return ResponseEntity.ok(studentService.getAllStudents());
    }

    @Operation(summary = "根据ID获取学生", description = "返回指定ID的学生信息")
    @GetMapping("/api/{id}")
    @ResponseBody
    public ResponseEntity<Student> getStudentByIdApi(
            @Parameter(description = "学生ID", required = true, example = "1")
            @PathVariable Long id) {
        return ResponseEntity.ok(studentService.getStudentById(id));
    }

    @Operation(summary = "创建学生", description = "创建新学生")
    @PostMapping("/api")
    @ResponseBody
    public ResponseEntity<Student> createStudentApi(
            @io.swagger.v3.oas.annotations.parameters.RequestBody(
                    description = "学生对象",
                    required = true,
                    content = @io.swagger.v3.oas.annotations.media.Content(
                            mediaType = "application/json",
                            schema = @io.swagger.v3.oas.annotations.media.Schema(implementation = Student.class)
                    ))
            @Valid @RequestBody Student student) {
        return ResponseEntity.ok(studentService.saveStudent(student));
    }

    @Operation(summary = "更新学生", description = "更新学生信息")
    @PutMapping("/api/{id}")
    @ResponseBody
    public ResponseEntity<Student> updateStudentApi(
            @Parameter(description = "学生ID", required = true, example = "1")
            @PathVariable Long id,
            @Valid @RequestBody Student student) {
        student.setId(id);
        return ResponseEntity.ok(studentService.saveStudent(student));
    }

    @Operation(summary = "删除学生", description = "根据ID删除学生")
    @DeleteMapping("/api/{id}")
    @ResponseBody
    public ResponseEntity<Void> deleteStudentApi(
            @Parameter(description = "学生ID", required = true, example = "1")
            @PathVariable Long id) {
        studentService.deleteStudent(id);
        return ResponseEntity.noContent().build();
    }

    @Operation(summary = "搜索学生", description = "根据关键词搜索学生")
    @GetMapping("/api/search")
    @ResponseBody
    public ResponseEntity<List<Student>> searchStudentsApi(
            @Parameter(description = "搜索关键词", required = true, example = "张三")
            @RequestParam String keyword) {
        return ResponseEntity.ok(studentService.searchStudents(keyword));
    }

    // 原有视图方法保持不变
    @GetMapping
    public String listStudents(Model model) {
        List<Student> students = studentService.getAllStudents();
        model.addAttribute("students", students);
        return "student/list";
    }

    @GetMapping("/{id}")
    public String viewStudent(@PathVariable Long id, Model model) {
        Student student = studentService.getStudentById(id);
        model.addAttribute("student", student);
        return "student/view";
    }

    @GetMapping("/new")
    public String showAddForm(Model model) {
        model.addAttribute("student", new Student());
        return "student/form";
    }

    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Long id, Model model) {
        Student student = studentService.getStudentById(id);
        model.addAttribute("student", student);
        return "student/form";
    }

    @PostMapping("/save")
    public String saveStudent(@Valid @ModelAttribute("student") Student student,
                              BindingResult result, Model model) {
        if (result.hasErrors()) {
            return "student/form";
        }

        if (student.getId() == null && studentService.findByStudentId(student.getStudentId()) != null) {
            result.rejectValue("studentId", "error.student", "该学号已存在");
            return "student/form";
        }

        studentService.saveStudent(student);
        return "redirect:/students";
    }

    @GetMapping("/delete/{id}")
    public String deleteStudent(@PathVariable Long id) {
        studentService.deleteStudent(id);
        return "redirect:/students";
    }

    @GetMapping("/search")
    public String searchStudents(
            @RequestParam(value = "keyword", required = false) String keyword,
            Model model) {
        List<Student> students;
        if (StringUtils.hasText(keyword)) {
            students = studentService.searchStudents(keyword);
            model.addAttribute("searchKeyword", keyword);
        } else {
            students = studentService.getAllStudents();
        }
        model.addAttribute("students", students);
        return "student/list";
    }
}