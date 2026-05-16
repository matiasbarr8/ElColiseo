import armas.*
import defensa.*

class Mirmillones{
    var vida = 100
    var armadura
    const property fuerza
    const armaDeMano
    
    method destreza() = 15
    method initialize() {
        if(!fuerza < 0){
            self.error("No puede ser negativo.")
        }
    }
    method cambiarArmadura(nuevaArmadura) {
        armadura = nuevaArmadura
    }
    method vida() = vida
    method estaVivo() = vida > 0
    method ataque() = fuerza + armaDeMano.ataque()
    method defensa() = self.destreza() + armadura.defensa(self)
    method atacar(unEnemigo){
        if(self.puedeInfrigirDanio(unEnemigo) && unEnemigo.estaVivo()){
            unEnemigo.sufrirDanio(self.ataque() - unEnemigo.defensa())
        }
    }
    method sufrirDanio(unValor){
        vida = (vida - unValor).max(0)
    }
    method puedeInfrigirDanio(unEnemigo) {
        return self.ataque() > unEnemigo.defensa()
    }
    method pelear(unEnemigo){
        self.atacar(unEnemigo)
        unEnemigo.atacar(self)
    }
    method curar() {vida = 100}
    method crearGrupo(otroGladiador) = new Grupo(nombre = "Mirmillolandia", gladiadores = #{self,otroGladiador})
}

class Dimachaerus{
    const armaDeMano = []
    var destreza
    var vida = 100

    method initialize() {
        if(!destreza < 0){
            self.error("No puede ser negativo.")
        }
    }
    method vida() = vida
    method estaVivo() = vida > 0
    method fuerza() = 10
    method ataque() = self.fuerza() + armaDeMano.sum({a => a.ataque()})
    method defensa() = destreza / 2
    method puedeInfrigirDanio(unEnemigo) {
        return self.ataque() > unEnemigo.defensa()
    }
    method sufrirDanio(unValor){
        vida = (vida - unValor).max(0)
    }
    method atacar(unEnemigo){
        if(self.puedeInfrigirDanio(unEnemigo) && unEnemigo.estaVivo()){
            unEnemigo.sufrirDanio(self.ataque()) - unEnemigo.defensa()
            destreza += 1
        }
    }
    method pelear(unEnemigo){
        self.atacar(unEnemigo)
        unEnemigo.atacar(self)
    }
    method curar() {vida = 100}
    method crearGrupo(otroGladiador) = new Grupo(nombre = "D-" + (self.ataque() + otroGladiador.ataque().toString()), gladiadores = #{self,otroGladiador})
}

class Grupo{
    const property nombre
    const gladiadores = #{}
    var cantidadDePeleas = 0

    method agregarUnGladiador(unGladiador){
        gladiadores.add(unGladiador)
    }
    method quitarUnGladiador(unGladiador){
        gladiadores.remove(unGladiador)
    }
    method gladiadoresVivos() = gladiadores.filter({g => g.estaVivo()})
    method hayAlgunGladiadorVivo() = gladiadores.any({g => g.estaVivo()})
    method campeon() = self.gladiadoresVivos().max({g => g.fuerza()})
    method pelearCon(otroGrupo){
        if(self.hayAlgunGladiadorVivo() && otroGrupo.hayAlgunGladiadorVivo()){
            self.campeon().pelear(otroGrupo.campeon())
            cantidadDePeleas += 1
        }
    }
    method registrarPelea() {cantidadDePeleas += 1}
    method combatir(otroGrupo){
        (1..3).forEach({
            self.pelearCon(otroGrupo)
        })
        self.registrarPelea()
        otroGrupo.registrarPelea()
    }
    method curar(){
        gladiadores.forEach({g => g.curar()})
    }
}