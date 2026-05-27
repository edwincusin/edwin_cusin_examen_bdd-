package com.krakedev.examen.vuelos.controllers;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.krakedev.examen.vuelos.entities.Vuelo;
import com.krakedev.examen.vuelos.services.VueloServices;

@RestController
@RequestMapping("/api/vuelos")
public class VueloController {

	private final VueloServices servicio;

	public VueloController(VueloServices servicio) {
		this.servicio = servicio;
	}

	// insertar
	@PostMapping
	public ResponseEntity<?> insertar(@RequestBody Vuelo vuelo) {
		try {
			Vuelo nuevoVuelo = servicio.insertar(vuelo);
			return ResponseEntity.status(HttpStatus.CREATED).body(nuevoVuelo);
		} catch (Exception e) {
			return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body("Error al insertar");
		}
	}

	// listar todos
	@GetMapping
	public ResponseEntity<?> listarTodos() {
		try {
			return ResponseEntity.ok(servicio.listarTodos());
		} catch (Exception e) {
			return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body("Error al listar");
		}
	}

	// buscar por id
	@GetMapping("/{id}")
	public ResponseEntity<?> buscarPorID(@PathVariable Long id) {
		try {
			Vuelo vuelo = servicio.buscarPorID(id);
			if (vuelo == null) {
				return ResponseEntity.status(HttpStatus.NOT_FOUND).body("Vuelo no existe / no econtrado");
			}
			return ResponseEntity.ok(vuelo);

		} catch (Exception e) {
			return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body("Error al buscar vuelo por id");
		}
	}

	// actualizar
	@PutMapping("/{id}")
	public ResponseEntity<?> actualizar(@PathVariable Long id, @RequestBody Vuelo nuevoVuelo) {
		try {

			return ResponseEntity.ok(servicio.actualizar(id, nuevoVuelo));

		} catch (Exception e) {
			return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body("Error al actualizar");
		}
	}

	// eliminar
	@DeleteMapping("/{id}")
	public ResponseEntity<?> eliminar(@PathVariable Long id) {
		try {
			boolean vuelo = servicio.eliminar(id);
			if (vuelo == false) {
				return ResponseEntity.status(HttpStatus.NO_CONTENT).body("Vuelo no existe / no econtrado PARA ELIMINAR");
			}
			return ResponseEntity.ok("Vuelo eliminado");

		} catch (Exception e) {
			return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body("Error al eliminar vuelo");
		}
	}
	
	// consulta personalizada precio boleto mayor a
	@GetMapping("/precioMayoA/{valor}")
	public ResponseEntity<?> precioMayorA(@PathVariable double valor) {
		try {
			return ResponseEntity.ok(servicio.precioMayorA(valor));
		} catch (Exception e) {
			return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body("Error al listar vuelos mayor a "+ valor);
		}
	}

}
