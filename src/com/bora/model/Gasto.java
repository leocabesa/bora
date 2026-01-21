package com.bora.model;

import java.time.LocalDateTime;

public class Gasto {

    public static final String TIPO_GENERAL = "GENERAL";
    public static final String TIPO_ALCOHOL = "ALCOHOL";

    private String pagadorNombre;
    private String pagadorWhatsapp;

    private double monto;
    private String descripcion;
    private String tipo; // GENERAL / ALCOHOL
    private LocalDateTime fecha;

    public Gasto() {}

    public Gasto(String pagadorNombre, String pagadorWhatsapp, double monto, String descripcion, String tipo) {
        this.pagadorNombre = pagadorNombre;
        this.pagadorWhatsapp = pagadorWhatsapp;
        this.monto = monto;
        this.descripcion = descripcion;
        this.tipo = (tipo == null || tipo.trim().isEmpty()) ? TIPO_GENERAL : tipo.trim().toUpperCase();
        this.fecha = LocalDateTime.now();
    }

    public String getPagadorNombre() {
        return pagadorNombre;
    }

    public void setPagadorNombre(String pagadorNombre) {
        this.pagadorNombre = pagadorNombre;
    }

    public String getPagadorWhatsapp() {
        return pagadorWhatsapp;
    }

    public void setPagadorWhatsapp(String pagadorWhatsapp) {
        this.pagadorWhatsapp = pagadorWhatsapp;
    }

    public double getMonto() {
        return monto;
    }

    public void setMonto(double monto) {
        this.monto = monto;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public String getTipo() {
        return tipo;
    }

    public void setTipo(String tipo) {
        this.tipo = (tipo == null || tipo.trim().isEmpty()) ? TIPO_GENERAL : tipo.trim().toUpperCase();
    }

    public LocalDateTime getFecha() {
        return fecha;
    }

    public void setFecha(LocalDateTime fecha) {
        this.fecha = fecha;
    }
}

