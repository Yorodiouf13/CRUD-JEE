package Beans;


public class User  {
	
	private int id;
	private String prenom;
	private String nom;
	
	public User() {}
	public User(int id,String nom,String prenom) {
		this.id=id;
		this.prenom=prenom;
		this.nom=nom;
	}
	
	
	
	public int getId() {return this.id;}
	public void setId(int id) {this.id=id;}
	
	public String getPrenom() {return this.prenom;}
	public void setPrenom(String prenom) {this.prenom=prenom;}
	
	
	public String getNom() {return this.nom;}
	public void setNom(String nom) {this.nom=nom;}

}
