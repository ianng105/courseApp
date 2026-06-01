package com.example.courseapp.controller;

import com.example.courseapp.dao.CommentService;
import com.example.courseapp.dao.LectureService;
import com.example.courseapp.exceptions.ResourceNotFoundException;
import com.example.courseapp.models.Attachment;
import com.example.courseapp.models.Lecture;
import com.example.courseapp.view.DownloadingView;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.Size;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.View;

import java.io.IOException;
import java.security.Principal;
import java.util.List;

@Controller
public class LectureController {
    private final Logger logger = LogManager.getLogger(this.getClass());
    @Autowired
    private LectureService lectureService;

    @Autowired
    private CommentService commentService;

    public static class Form {

        @NotEmpty
        private String title;

        @NotEmpty
        private String coursecode;

        @Size(max = 200, message = "Summary too long")
        private String summary;

        public String getTitle() { return title; }
        public void setTitle(String title) { this.title = title; }

        public String getCoursecode() { return coursecode; }
        public void setCoursecode(String coursecode) { this.coursecode = coursecode; }

        public String getSummary() { return summary; }
        public void setSummary(String summary) { this.summary = summary; }
    }


    public static class AttachmentForm{
        private  String L_id;
        private List<MultipartFile> attachments;

        public String getL_id(){return L_id;}
        public List<MultipartFile> getAttachments(){
            return attachments;
        }

        public void setAttachments(List<MultipartFile> attachments){
            this.attachments=attachments;
        }

        public void setL_id(String L_id){
            this.L_id=L_id;
        }

    }
    // 查看单个Lecture
    @GetMapping("/lecture/{coursecode}")
    public String viewLecture(@PathVariable String coursecode, Model model, Principal principal) {

            List<Lecture> lectures = lectureService.getLecturesByCourse(coursecode);
            model.addAttribute("lectures", lectures);
            /*
            model.addAttribute("attachments", lecture.getAttachments());
            model.addAttribute("comments", commentService.getCommentsByLecture(L_id));
             */
            model.addAttribute("coursecode",coursecode);
            model.addAttribute("currentUser", principal.getName());
            for (Lecture i:lectures){
                logger.info(i.getTitle());
            }
            logger.info("function is ok");
            return "lecturelist";

    }

    // 新建Lecture表单页面


    @GetMapping("/lecture/{L_id}/attachment/{aID}")
    public View downloadMaterial( @PathVariable("L_id")String L_id,@PathVariable("aID")String aID)
        throws ResourceNotFoundException {
            Attachment target = lectureService.getAttachment(L_id,aID);
            return new DownloadingView(target.getName(),target.getMimeContentType(),target.getContents());
    }

    @GetMapping("/lecture/{L_id}/attachment")
    public ModelAndView newAttachmentForm(Model model){
       return new ModelAndView("materials-form","Attachment",new LectureController.AttachmentForm());
    }

    @PostMapping("/lecture/{L_id}/attachment")
    public String addMaterials(@ModelAttribute("Attachment") @Valid LectureController.AttachmentForm form, BindingResult result, Model model){
        try{
            lectureService.addAttachment(
                    form.getAttachments(),
                    form.getL_id()
            );
            Lecture l = lectureService.getLectureById(form.getL_id());
            String cc = l.getCoursecode();
            return "/lecture/"+cc;

        }
        catch(IOException e){
            return"/";
        }
        catch(ResourceNotFoundException ee){
            return"/";
        }


    }


    // 删除Lecture
    @PostMapping("/admin/lecture/{L_id}/delete")
    public String deleteLecture(@PathVariable String L_id) {
        try {
            lectureService.deleteLecture(L_id);
        } catch (ResourceNotFoundException e) {
            // 处理异常
        }
        return "redirect:/";
    }

    // 添加评论
    @PostMapping("/lecture/{L_id}/comment")
    public String addComment(@PathVariable String L_id, @RequestParam String content, Principal principal) {
        try {
            commentService.addCommentToLecture(principal.getName(), L_id, content);
        } catch (ResourceNotFoundException e) {
            // 处理异常
        }
        return "redirect:/lecture/" + L_id;
    }
}