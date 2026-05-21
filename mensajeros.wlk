import paquetes.*

object puenteBrooklyn {
    method dejaPasar(mensajero) = mensajero.peso() < 1001
}

object laMatrix{
    method dejaPasar(mensajero) = mensajero.puedeLlamar()
}

object empresa {
    const property mensajeros = [roberto,chuckNorris,neo]

    const property paquetesPendientes = [] 

    const property paquetesEntregados = []

    const property paquetesEnElAlmacen = [paquete,paquete,paquetito,paqueton,paquete]

    method contratarMensajero(mensajero){
        if (mensajeros.contains{mensajero}){
            throw new Exception(message = "Este mensajero ya esta contratado") //NO ENTRA EN EL PARCIAL
        }

        mensajeros.add(mensajero)
    }

    method despedirMensajero(mensajero) = mensajeros.remove(mensajero)

    method despedirATodos() = mensajeros.clear()

    method esMensajeriaGrande() = mensajeros.size() > 2

    method elPrimeroPuedeEntregarPaquete(paquete) = paquete.puedeSerEntregado(mensajeros.first())

    method pesoUltimoMensajero() = mensajeros.last().peso()

    method algunMensajeroPuedeEntregar(unPaquete) = mensajeros.any{c => unPaquete.puedeSerEntregado(c)} // no se si esta bien la manera en la que le paso el paquete

    method mensajerosQuePuedenLlevar(unPaquete) = mensajeros.filter{c => unPaquete.puedeSerEntregado(c)}

    method pesosMensajeros() = mensajeros.map{c => c.peso()}

    method promedioPesosMensajeros() = self.pesosMensajeros().sum() / self.pesosMensajeros().size()   

    method tieneSobrePeso() = self.promedioPesosMensajeros() > 500

    method agregarPaqueteAPendientes(paquete) = paquetesPendientes.add(paquete)

    method eliminarPaqueteDePendietes(paquete) = paquetesPendientes.remove(paquete)

    method agregarPaqueteAEntregados(paquete) = paquetesEntregados.add(paquete)

    

    method enviarPaqueteSiSePuede(unPaquete){
        if(not self.algunMensajeroPuedeEntregar(unPaquete)){
            self.agregarPaqueteAPendientes(unPaquete)
        }

        else{
            self.agregarPaqueteAEntregados(unPaquete)
        }
    }

    method facturacion() = paquetesEntregados.map{c => c.precio()}.sum()

    method enviarTodosLosPaquetesDe_(listaPaquetes){
        listaPaquetes.forEach{p => 
        self.enviarPaqueteSiSePuede(p)
        listaPaquetes.remove(p)
        }

    }

    method paquetePendienteMasCaro() = self.paquetesPendientes().max{c => c.precio()}

    method enviarPaquetePendienteSiEsPosible(unPaquete){

        if(self.algunMensajeroPuedeEntregar(unPaquete)){
            
            self.eliminarPaqueteDePendietes(unPaquete) 
            self.agregarPaqueteAEntregados(unPaquete)

        }

    }

}

object roberto {

    var property vehiculo = bicicleta

    var property peso = 100

    method pesoTotal() = vehiculo.peso() + self.peso()

    const property puedeLlamar = false 

    method puedeLlegarA(destino) = destino.dejaPasar(self)

}

object chuckNorris {
  const property peso = 80

  const property puedeLlamar = true  

  method puedeLlegarA(destino) = destino.dejaPasar(self)
}

object neo {
    var property tieneCredito = false

    const property peso = 0 

    method puedeLlamar() = self.tieneCredito()

    method puedeLlegarA(destino) = destino.dejaPasar(self)
}

object camion{

    var property acoplados = 3

    const property pesoAcoplados = 500 

    method peso() = 1000 + (self.acoplados() * self.pesoAcoplados())
}

object bicicleta{
    const property peso = 10 
}



