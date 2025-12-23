package com.javaweb.batdongsan.controller.admin;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

@Controller(value = "admincontroller")
@RequestMapping("/admin")
public class AdminController {

    @GetMapping("/index")
    public ModelAndView index(){
        ModelAndView mav = new ModelAndView("admin/index");
        return mav;
    }

    @GetMapping("/tables-data-users")
    public ModelAndView tableDataUsers(){
        ModelAndView mav = new ModelAndView("admin/tables-data-users");
        return mav;
    }
    @GetMapping("/tables-data-agents")
    public ModelAndView tableDataAgents(){
        ModelAndView mav = new ModelAndView("admin/tables-data-agents");
        return mav;
    }

    @GetMapping("/users-profile")
    public ModelAndView usersProfile(){
        ModelAndView mav = new ModelAndView("admin/users-profile");
        return mav;
    }
    @GetMapping("/properties")
    public ModelAndView properties(){
        ModelAndView mav = new ModelAndView("admin/properties");
        return mav;
    }
    @GetMapping("/properties-category")
    public ModelAndView propertiesCategory(){
        ModelAndView mav = new ModelAndView("properties-type");
        return mav;
    }
    @GetMapping("/properties-status")
    public ModelAndView propertiesStatus(){
        ModelAndView mav = new ModelAndView("admin/properties-status");
        return mav;
    }
    @GetMapping("/properties-type")
    public ModelAndView propertiesType(){
        ModelAndView mav = new ModelAndView("admin/properties-type");
        return mav;
    }

    @GetMapping("/thongke")
    public ModelAndView thongke(){
        ModelAndView mav = new ModelAndView("admin/thongke");
        return mav;
    }

    @GetMapping("/projects")
    public ModelAndView project(){
        ModelAndView mav = new ModelAndView("admin/projects");
        return mav;
    }

}
