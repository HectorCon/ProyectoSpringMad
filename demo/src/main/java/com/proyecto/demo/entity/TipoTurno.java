package com.proyecto.demo.entity;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

@Entity
@Table(name = "tipos_turno")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class TipoTurno {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(nullable = false, length = 50)
    private String nombre;
    
    @Column(length = 255)
    private String descripcion;
    
    @Column(length = 7) // Para colores hex como #FF0000
    private String color;
    
    @Column(nullable = false)
    private Boolean activo = true;
}