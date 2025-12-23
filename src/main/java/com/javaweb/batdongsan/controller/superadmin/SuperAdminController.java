package com.javaweb.batdongsan.controller.superadmin;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

@Controller(value = "superadmincontroller")
@RequestMapping("/superadmin")
public class SuperAdminController {

    @GetMapping("/index")
    public ModelAndView index(){
        ModelAndView mav = new ModelAndView("superadmin/index");
        return mav;
    }

    @GetMapping("/tables-data-users")
    public ModelAndView tableDataUsers(){
        ModelAndView mav = new ModelAndView("superadmin/tables-data-users");
        return mav;
    }
    @GetMapping("/tables-data-admins")
    public ModelAndView tableDataAdmins(){
        ModelAndView mav = new ModelAndView("superadmin/tables-data-admins");
        return mav;
    }


    @GetMapping("/users-profile")
    public ModelAndView usersProfile(){
        ModelAndView mav = new ModelAndView("superadmin/users-profile");
        return mav;
    }
    @GetMapping("/properties")
    public ModelAndView properties(){
        ModelAndView mav = new ModelAndView("superadmin/properties");
        return mav;
    }

    @GetMapping("/properties-status")
    public ModelAndView propertiesStatus(){
        ModelAndView mav = new ModelAndView("superadmin/properties-status");
        return mav;
    }
    @GetMapping("/properties-type")
    public ModelAndView propertiesType(){
        ModelAndView mav = new ModelAndView("superadmin/properties-type");
        return mav;
    }

    @GetMapping("/thongke")
    public ModelAndView thongke(){
        ModelAndView mav = new ModelAndView("superadmin/thongke");
        return mav;
    }

    @GetMapping("/projects")
    public ModelAndView project(){
        ModelAndView mav = new ModelAndView("superadmin/projects");
        return mav;
    }

    @GetMapping("/activity-log")
    public ModelAndView activityLog(){
        ModelAndView mav = new ModelAndView("superadmin/activity-log");
        return mav;
    }

    @GetMapping("/bin")
    public ModelAndView bin(){
        ModelAndView mav = new ModelAndView("superadmin/bin");
        return mav;
    }

    @GetMapping("/accept")
    public ModelAndView accept(){
        ModelAndView mav = new ModelAndView("superadmin/accept");
        return mav;
    }

}
