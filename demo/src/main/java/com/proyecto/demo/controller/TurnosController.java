package com.proyecto.demo.controller;

import com.proyecto.demo.entity.*;
import com.proyecto.demo.repository.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api")
@CrossOrigin(origins = "*")
public class TurnosController {
    
    @Autowired
    private TurnoRepository turnoRepository;
    
    @Autowired
    private PacienteRepository pacienteRepository;
    
    @Autowired
    private DoctorRepository doctorRepository;
    
    @Autowired
    private ServicioRepository servicioRepository;
    
    @GetMapping("/health")
    public String health() {
        return "Sistema de Control de Turnos - Funcionando correctamente";
    }
    
    @GetMapping("/turnos")
    public List<Turno> getTurnos() {
        return turnoRepository.findAll();
    }
    
    @GetMapping("/pacientes")
    public List<Paciente> getPacientes() {
        return pacienteRepository.findAll();
    }
    
    @GetMapping("/doctores")
    public List<Doctor> getDoctores() {
        return doctorRepository.findAll();
    }
    
    @GetMapping("/servicios")
    public List<Servicio> getServicios() {
        return servicioRepository.findAll();
    }
    
    @GetMapping("/turnos/paciente/{pacienteId}")
    public List<Turno> getTurnosByPaciente(@PathVariable Long pacienteId) {
        return turnoRepository.findByPacienteId(pacienteId);
    }
    
    @GetMapping("/turnos/doctor/{doctorId}")
    public List<Turno> getTurnosByDoctor(@PathVariable Long doctorId) {
        return turnoRepository.findByDoctorId(doctorId);
    }
}