import gladiadores.*
import armas.*
import defensa.*

object coliseo{
    const grupos = #{}

    method combateEntreGrupos(unGrupo,otroGrupo) {
      unGrupo.combatir(otroGrupo)
    }
    method combateDesigual(unGrupo, unGladiador){
        const unGrupoSolitario = new Grupo(nombre = "Solitario", gladiadores = #{unGladiador})
        unGrupo.combatir(unGrupoSolitario)
        grupos.add(unGrupoSolitario)
    }
    method curarATodos(){
        grupos.forEach({g => g.curar()})
    }
}