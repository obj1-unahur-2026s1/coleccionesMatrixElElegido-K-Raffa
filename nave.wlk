import matrix.*
object nave {
    const pasajeros = []


    method cantidadDePasajeros() = pasajeros.size()
    method pasajeroDeMayorVitalidad() = pasajeros.max ({ p => p.vitalidad() })
    method estaEquilibrada()= self.pasajeroDeMayorVitalidad().vitalidad() <= self.pasajeroDeMenorVitalidad()
    method pasajeroDeMenorVitalidad() = pasajeros.min ({p => p.vitalidad()})
    method elElegidoEstaEnLaNave() = pasajeros.any ( {p => p.esElElegido()})
    
    method subirPasajero(pasajero) {pasajeros.add(pasajero)}
    method bajarPasajeros(pasajero) {pasajeros.remove(pasajero)}
    method chocar(){
        pasajeros.forEach({p => p.saltar()})
    }
    method acelerar(){
        self.pasajerosNoElegidos().forEach({p =>p.saltar()})
    }
    method pasajerosNoElegidos() = pasajeros.filter({p => not p.esElElegido()})

    //extras
    // 1
    method pasajerosValiosos() = pasajeros.filter({p => p.vitalidad() >5 })
    //2
    method hayPasajeroAlHorno() = pasajeros.any ({ p=> p.vitalidad() == 0})
    //3
    method todosPuedenEnfrentarAgente() = pasajeros.all({p => p.vitalidad()>2})
    //4
    method vitalidadPromedio() = pasajeros.sum({p=> p.vitalidad()}) / self.cantidadDePasajeros()
    //5
    method cantidadConVitalidadPar() = pasajeros.count({p => p.vitalidad().even()})
    //6
    method realizarSimulacro() {
        pasajeros.forEach ({p => p.saltar(); p.saltar(); p.saltar()})
    }
    //7
    method vitalidades()= pasajeros.map({p => p.vitalidad()})
    // 8
    method ordenarPasajerosDeMenosAMayor() = pasajeros.sortBy({ p1, p2 => p1.vitalidad()> p2.vitalidad()})
    //9
    method pasajeroAlAzar() = pasajeros.anyOne()
    //10
    method cantidadDeElegidos() = pasajeros.count({p => p.esElegido()})
    //11
    method potenciaVital() = pasajeros.fold(1, {acumulador, p => p.vitalidad() * acumulador})
}