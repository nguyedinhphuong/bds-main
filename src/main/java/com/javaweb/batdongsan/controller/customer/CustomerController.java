package com.javaweb.batdongsan.controller.customer;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

@Controller(value = "controller")
@RequestMapping("/customer")
public class CustomerController {

    @GetMapping("/index")
    public ModelAndView index(){
        ModelAndView mav = new ModelAndView("customer/index");
        mav.addObject("page","Quản trị viên");
        return mav;
    }
    @GetMapping("/account")
    public ModelAndView account(){
        ModelAndView mav = new ModelAndView("customer/account");
        return mav;
    }
    @GetMapping("/news")
    public ModelAndView news(){
        ModelAndView mav = new ModelAndView("customer/news");
        return mav;
    }
    @GetMapping("/post-property")
    public ModelAndView postProperty(){
        ModelAndView mav = new ModelAndView("customer/post-property");
        return mav;
    }
    @GetMapping("/projects")
    public ModelAndView projects(){
        ModelAndView mav = new ModelAndView("customer/projects");
        return mav;
    }
    @GetMapping("/properties")
    public ModelAndView properties(){
        ModelAndView mav = new ModelAndView("customer/properties");
        return mav;
    }
    @GetMapping("/property-detail")
    public ModelAndView propertydetail(){
        ModelAndView mav = new ModelAndView("customer/property-detail");
        return mav;
    }
    @GetMapping("/rent")
    public ModelAndView rent(){
        ModelAndView mav = new ModelAndView("customer/rent");
        return mav;
    }

    @GetMapping("/my-properties")
    public ModelAndView myProperties(){
        ModelAndView mav = new ModelAndView("customer/my-properties");
        return mav;
    }
}
