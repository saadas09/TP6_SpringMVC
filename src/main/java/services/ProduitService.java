package services;

import dao.ProduitDAO;
import java.util.List;
import model.Produit;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class ProduitService {

    private final ProduitDAO produitDao;

    @Autowired
    public ProduitService(ProduitDAO produitDao) {
        this.produitDao = produitDao;
    }

    public String addProduct(String nom, String description, double prix) {
        if (nom == null || nom.trim().isEmpty()) {
            return "Nom obligatoire";
        }
        if (prix < 0) {
            return "Prix invalide";
        }

        Produit produit = new Produit(nom, description, prix);
        produitDao.addProduit(produit);
        return null;
    }

    public Produit getProductById(Long id) {
        if (id == null || id <= 0) {
            return null;
        }
        return produitDao.getProduitById(id);
    }

    public List<Produit> getAllProduits() {
        return produitDao.getAllProduits();
    }

    public String updateProduct(Long id, String description, String nom, double prix) {
        Produit produit = produitDao.getProduitById(id);
        if (produit == null) {
            return "Produit introuvable";
        }

        if (prix < 0) {
            return "Prix invalide";
        }

        if (nom != null && !nom.trim().isEmpty()) {
            produit.setNom(nom);
        }
        if (description != null && !description.trim().isEmpty()) {
            produit.setDescription(description);
        }
        produit.setPrix(prix);

        produitDao.updateProduit(produit);
        return null;
    }

    public String deleteProduct(Long id) {
        Produit produit = produitDao.getProduitById(id);
        if (produit == null) {
            return "Produit introuvable";
        }
        produitDao.deleteProduit(id);
        return null;
    }
}