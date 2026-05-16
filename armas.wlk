import gladiadores.*
class ArmaDeFilo{
    const longitud
    const filo

    method initialize() {
        if(!filo.between(0, 1)){
            self.error("Filo tiene que ser un valor entre 0 y 1.")
        }
        if(!longitud < 0){
            self.error("No puede ser negativo.")
        }
    }
    method ataque() {
        return filo * longitud
    }
}

class ArmaContundente {
    const property peso
    method ataque() {
        return peso
    }
}