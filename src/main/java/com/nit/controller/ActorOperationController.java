package com.nit.controller;

import java.util.List;
import java.util.Map;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.nit.service.IActorMgmtService;
import com.nit.vo.ActorVo;

import jakarta.servlet.http.HttpSession;
import org.springframework.web.bind.annotation.RequestBody;


@Controller
public class ActorOperationController {

    @Autowired
    private IActorMgmtService actorService;

    @GetMapping("/") // for home page
    public String showHomepage() {
    	System.out.println("ActorOperationController.showHomepage()");
        return "welcome"; // maps to welcome.jsp or welcome.html depending on config
    }

 // Show all actors
    @GetMapping("/report")
    public String showReport(Map<String, Object> map,
                             @ModelAttribute("resultMsg") String resultMsg) {
        List<ActorVo> list = actorService.showAllActors();
        map.put("listVo", list);
        map.put("resultMsg", resultMsg);
        return "show_report";
    }

    
 // Show registration form
    @GetMapping("/register")
    public String showAddActorFormPage(@ModelAttribute("actor") ActorVo vo) {
        System.out.println("ActorOperationController.showAddActorFormPage()");
        return "register_actor_form";
    }
    
 /*   @PostMapping("/register")
    public String registerActor(Map<String , Object>map,
    		@ModelAttribute("actor") ActorVo vo) {
    	System.out.println("ActorOperationController.registerActor()");
    	//use service
    	String msg=actorService.registerActor(vo);
    	List<ActorVo>listVo=actorService.showAllActors();
    	//keep the results in model attributes
    	map.put("resultMsg", msg);
    	map.put("listVo", listVo);
    	//return LVN
    	return "show_report";
    }  */
    
    
 /*   @PostMapping("/register")  //P-Post
    public String registerActor(RedirectAttributes attrs,
    		@ModelAttribute("actor") ActorVo vo) {
    	System.out.println("ActorOperationController.registerActor()");
    	//use service
    	String msg=actorService.registerActor(vo);
    	
    	attrs.addFlashAttribute("resultMsg",msg);
    	
    	//return LVN
    	return "redirect:report";  //R-Redirect
    }  */
    
   /* @PostMapping("/register")  //P-Post
    public String registerActor(HttpSession ses,
    		@ModelAttribute("actor") ActorVo vo) {
    	System.out.println("ActorOperationController.registerActor()");
    	//use service
    	String msg=actorService.registerActor(vo);
    	
    	ses.setAttribute("resultMsg",msg);
    	
    	//return LVN
    	return "redirect:report";  //R-Redirect
    } */
    
 // Handle actor registration
    @PostMapping("/register")
    public String registerActor(RedirectAttributes attrs,
                                @ModelAttribute("actor") ActorVo vo) {
        System.out.println("ActorOperationController.registerActor()");
        String msg = actorService.registerActor(vo);
        attrs.addFlashAttribute("resultMsg", msg);
        return "redirect:/report";
    }
    
 // Show Edit Form
    @GetMapping("/edit")
    public String showEditActorFormPage(@RequestParam("no") int id,
                                        @ModelAttribute("actor") ActorVo vo) {
        // Use service to fetch actor details
        ActorVo vo1 = actorService.showActorById(id);
        BeanUtils.copyProperties(vo1, vo);
        // Return Logical View Name
        return "edit_actor_form";
    }

    @PostMapping("/edit")
    public String editActor(@ModelAttribute("actor") ActorVo vo,
                            RedirectAttributes attrs) {
        String msg = actorService.updateActor(vo);
        attrs.addFlashAttribute("resultMsg", msg);
        return "redirect:/report";
    }


    @GetMapping("/remove")
    public String removeActorById(@RequestParam("no") int id,RedirectAttributes attrs) {
    	try {
    	//use service
    	String msg=actorService.deleteActor(id);
    	//keep result in model attribute
    	attrs.addFlashAttribute("resultMsg",msg);
    	//forward the request
    	return "redirect:/report";
    }
    catch(Exception e) {
    	//add error message as the flash attribute
    	attrs.addFlashAttribute("resultMsg",e.getMessage());
    	return "redirect:/report";
    }
    	
    }
    
}
