package controller;

import java.util.List;
import javax.servlet.http.HttpSession;
import model.Produit;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import services.ProduitService;

@Controller
@RequestMapping("/produits")
public class ProduitController {

    private final ProduitService produitService;

    @Autowired
    public ProduitController(ProduitService produitService) {
        this.produitService = produitService;
    }

    @GetMapping
    public String list(@RequestParam(value = "error", required = false) String error,
                       Model model,
                       HttpSession session) {
        if (!isLoggedIn(session)) {
            return "redirect:/login";
        }

        List<Produit> produits = produitService.getAllProduits();
        model.addAttribute("produits", produits);
        if (error != null) {
            model.addAttribute("error", "Produit introuvable");
        }
        return "produits";
    }

    @GetMapping("/new")
    public String newForm(Model model, HttpSession session) {
        if (!isLoggedIn(session)) {
            return "redirect:/login";
        }
        model.addAttribute("mode", "create");
        return "produit-form";
    }

    @PostMapping
    public String create(@RequestParam("nom") String nom,
                         @RequestParam("description") String description,
                         @RequestParam("prix") double prix,
                         Model model,
                         HttpSession session) {
        if (!isLoggedIn(session)) {
            return "redirect:/login";
        }

        String error = produitService.addProduct(nom, description, prix);
        if (error != null) {
            model.addAttribute("error", error);
            model.addAttribute("mode", "create");
            model.addAttribute("produit", new Produit(nom, description, prix));
            return "produit-form";
        }

        return "redirect:/produits";
    }

    @GetMapping("/edit")
    public String editForm(@RequestParam("id") Long id, Model model, HttpSession session) {
        if (!isLoggedIn(session)) {
            return "redirect:/login";
        }

        Produit produit = produitService.getProductById(id);
        if (produit == null) {
            return "redirect:/produits?error=notfound";
        }

        model.addAttribute("produit", produit);
        model.addAttribute("mode", "edit");
        return "produit-form";
    }

    @PostMapping("/update")
    public String update(@RequestParam("id") Long id,
                         @RequestParam("nom") String nom,
                         @RequestParam("description") String description,
                         @RequestParam("prix") double prix,
                         Model model,
                         HttpSession session) {
        if (!isLoggedIn(session)) {
            return "redirect:/login";
        }

        String error = produitService.updateProduct(id, description, nom, prix);
        if (error != null) {
            model.addAttribute("error", error);
            model.addAttribute("mode", "edit");
            Produit produit = new Produit(nom, description, prix);
            produit.setId(id);
            model.addAttribute("produit", produit);
            return "produit-form";
        }

        return "redirect:/produits";
    }

    @GetMapping("/delete")
    public String delete(@RequestParam("id") Long id, HttpSession session) {
        if (!isLoggedIn(session)) {
            return "redirect:/login";
        }

        produitService.deleteProduct(id);
        return "redirect:/produits";
    }

    private boolean isLoggedIn(HttpSession session) {
        return session.getAttribute("user") != null;
    }
}
