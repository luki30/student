package com.example.student.config;

import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

@ControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(Exception.class)
    public String handleAllExceptions(Exception ex, Model model) {
        // 记录错误日志（实际项目中应使用日志框架）
        System.err.println("发生全局异常: " + ex.getMessage());

        // 添加友好错误信息到模型
        model.addAttribute("error", "系统发生错误，请稍后再试");
        model.addAttribute("message", ex.getMessage());

        // 返回自定义错误视图
        return "error";
    }
}