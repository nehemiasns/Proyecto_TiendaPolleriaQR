package pe.edu.upeu.sysventas.modelo;

import java.io.Serializable;

public class Producto implements Serializable {
    private String id;
    private String nombre;
    private String categoria;
    private String descripcion;
    private String presentacion;
    private double precio;
    private int stock;
    private String imagen;

    public Producto() {}

    public Producto(String id, String nombre, String categoria, double precio, int stock, String descripcion, String presentacion, String imagen) {
        this.id = id; this.nombre = nombre; this.categoria = categoria; this.descripcion = descripcion; this.presentacion = presentacion; this.precio = precio; this.stock = stock; this.imagen = imagen;
    }

    public String getId() { return id; }
    public void setId(String id) { this.id = id; }
    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }
    public String getCategoria() { return categoria; }
    public void setCategoria(String categoria) { this.categoria = categoria; }
    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }
    public String getPresentacion() { return presentacion; }
    public void setPresentacion(String presentacion) { this.presentacion = presentacion; }
    public double getPrecio() { return precio; }
    public void setPrecio(double precio) { this.precio = precio; }
    public int getStock() { return stock; }
    public void setStock(int stock) { this.stock = stock; }
    public String getImagen() { return imagen; }
    public void setImagen(String imagen) { this.imagen = imagen; }
}
