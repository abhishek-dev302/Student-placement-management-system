package com.placement.controller;

import com.placement.model.Student;
import com.placement.model.Admin;
import com.placement.repository.StudentRepository;
import com.placement.repository.AdminRepository;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    private final StudentRepository studentRepository;
    private final AdminRepository adminRepository;

    public AuthController(StudentRepository studentRepository, AdminRepository adminRepository) {
        this.studentRepository = studentRepository;
        this.adminRepository = adminRepository;
    }

    @PostMapping("/register")
    public ResponseEntity<?> register(@RequestBody RegisterRequest request) {
        if (request.email == null || request.email.isBlank() || request.password == null || request.password.length() < 6) {
            return ResponseEntity.badRequest().body("Email and a password of at least 6 characters are required.");
        }
        if (studentRepository.existsByEmail(request.email.trim().toLowerCase())) {
            return ResponseEntity.status(HttpStatus.CONFLICT).body("An account with this email already exists.");
        }

        Student student = new Student();
        student.setName(request.name);
        student.setEmail(request.email.trim().toLowerCase());
        student.setPassword(request.password);
        student.setPhone(request.phone);
        student.setCollege(request.college);
        student.setDegree(request.degree);
        student.setGraduationYear(request.graduationYear);
        student.setSkills(request.skills);
        return ResponseEntity.ok(studentRepository.save(student));
    }

    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody LoginRequest request) {
        return studentRepository.findByEmail(request.email == null ? "" : request.email.trim().toLowerCase())
                .filter(student -> student.getPassword() != null && student.getPassword().equals(request.password))
                .<ResponseEntity<?>>map(student -> {
                    Map<String, Object> response = new HashMap<>();
                    response.put("user", student);
                    response.put("userType", "STUDENT");
                    return ResponseEntity.ok(response);
                })
                .orElseGet(() -> ResponseEntity.status(HttpStatus.UNAUTHORIZED).body("Invalid email or password."));
    }

    @PostMapping("/admin/login")
    public ResponseEntity<?> adminLogin(@RequestBody LoginRequest request) {
        return adminRepository.findByEmail(request.email == null ? "" : request.email.trim().toLowerCase())
                .filter(admin -> admin.getPassword() != null && admin.getPassword().equals(request.password))
                .<ResponseEntity<?>>map(admin -> {
                    Map<String, Object> response = new HashMap<>();
                    response.put("user", admin);
                    response.put("userType", "ADMIN");
                    return ResponseEntity.ok(response);
                })
                .orElseGet(() -> ResponseEntity.status(HttpStatus.UNAUTHORIZED).body("Invalid email or password."));
    }

    @PostMapping("/admin/register")
    public ResponseEntity<?> adminRegister(@RequestBody AdminRegisterRequest request) {
        if (request.email == null || request.email.isBlank() || request.password == null || request.password.length() < 6) {
            return ResponseEntity.badRequest().body("Email and a password of at least 6 characters are required.");
        }
        if (adminRepository.existsByEmail(request.email.trim().toLowerCase())) {
            return ResponseEntity.status(HttpStatus.CONFLICT).body("An account with this email already exists.");
        }

        Admin admin = new Admin();
        admin.setName(request.name);
        admin.setEmail(request.email.trim().toLowerCase());
        admin.setPassword(request.password);
        admin.setCompanyName(request.companyName);
        admin.setPhone(request.phone);
        admin.setRole(request.role != null ? request.role : "RECRUITER");
        return ResponseEntity.ok(adminRepository.save(admin));
    }

    public static class LoginRequest {
        public String email;
        public String password;
    }

    public static class RegisterRequest extends LoginRequest {
        public String name;
        public String phone;
        public String college;
        public String degree;
        public String graduationYear;
        public String skills;
    }

    public static class AdminRegisterRequest extends LoginRequest {
        public String name;
        public String phone;
        public String companyName;
        public String role;
    }
}