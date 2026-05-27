package com.krakedev.examen.vuelos.services;

import java.util.List;

import org.springframework.stereotype.Service;

import com.krakedev.examen.vuelos.entities.Vuelo;
import com.krakedev.examen.vuelos.repositories.VueloRepository;

@Service
public class VueloServices {

	VueloRepository repo;

	public VueloServices(VueloRepository repo) {
		this.repo = repo;
	}

	// insertar
	public Vuelo insertar(Vuelo vuelo) {
		repo.save(vuelo);
		return vuelo;
	}

	// listar todos
	public List<Vuelo> listarTodos() {
		return repo.findAll();
	}

	// buscar por id
	public Vuelo buscarPorID(Long id) {
		return repo.findById(id).orElse(null);
	}

	// actualizar
	public boolean actualizar(Long id, Vuelo nuevoVuelo) {

		Vuelo existeVuelo = buscarPorID(id);

		if (existeVuelo != null) {
			nuevoVuelo.setId(id);
			repo.save(nuevoVuelo);
			return true;
		}
		return false;

	}

	// eliminar
	public boolean eliminar(Long id) {

		Vuelo existeVuelo = buscarPorID(id);

		if (existeVuelo != null) {
			repo.deleteById(id);
			return true;
		}
		return false;
	}
	
	// consulta personalizada precio boleto mayor a
	public List<Vuelo> precioMayorA(double valor) {
		return repo.findByPrecioBoletoMayorA(valor);
	}

}
