import mensajeros.*

object paquete {

    const property precio = 50 

    const property destino = laMatrix

    var property estaPago = true

    method puedeSerEntregado(mensajero) = self.estaPago() and mensajero.puedeLlegarA(self.destino())
}

object paquetito{

    const property precio = 0 

    const property estaPago = true

    const property destino = laMatrix

    method puedeSerEntregado(mensajero) = self.estaPago()
}

object paqueton{

    const property destinos = [puenteBrooklyn,laMatrix]

    method precio() = 100 * destinos.size()

    var property precioRestante = self.precio() 


    method pagar(unMonto){
        if(unMonto > self.precioRestante()){
            throw new Exception(message = "Estas pagando de mas")
        }

        precioRestante -= unMonto
    }

    method estaPago(){
        return precioRestante == 0
    }

    method puedeSerEntregado(mensajero){
        return 
        self.estaPago() and destinos.all{c => mensajero.puedeLlegarA(c)}
    }

    
    
}