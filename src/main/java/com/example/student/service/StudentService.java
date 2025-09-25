package com.example.student.service;

import com.example.student.entity.Student;
import java.util.List;

public interface StudentService {
    List<Student> getAllStudents();
    Student getStudentById(Long id);
    Student saveStudent(Student student);
    Student updateStudent(Long id, Student studentDetails);
    void deleteStudent(Long id);
    Student findByStudentId(String studentId);
    List<Student> searchStudents(String keyword);
}