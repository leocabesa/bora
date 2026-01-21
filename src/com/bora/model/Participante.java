package com.bora.model;

public class Participante {

    private String nombre;
    private String whatsapp;
    private boolean pagaAlcohol; // true = paga todo, false = solo comida

    public Participante() {}
    
    public Participante(String nombre, String whatsapp) {
        this.nombre = nombre;
        this.whatsapp = whatsapp;
        this.pagaAlcohol = true; // valor por defecto
    }

    public Participante(String nombre, String whatsapp, boolean pagaAlcohol) {
        this.nombre = nombre;
        this.whatsapp = whatsapp;
        this.pagaAlcohol = pagaAlcohol;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getWhatsapp() {
        return whatsapp;
    }

    public void setWhatsapp(String whatsapp) {
        this.whatsapp = whatsapp;
    }

    public boolean isPagaAlcohol() {
        return pagaAlcohol;
    }

    public void setPagaAlcohol(boolean pagaAlcohol) {
        this.pagaAlcohol = pagaAlcohol;
    }
}
