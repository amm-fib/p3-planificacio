(define (domain transport-marcia-basic)
    ; tipus
    (:requirements :strips :typing :adl)

    (:types
        rover base recurs peticio
    )

    ; predicats
    (:predicates
            (esta_a ?elem - object ?base - base)
            (connectada ?b1 ?b2 - base)
            (carregat ?recurs - recurs ?rover - rover)
            (demana ?peticio - peticio ?base - base)
            (compatible ?recurs - recurs ?peticio - peticio) 
            (servida ?peticio - peticio)
            (lliurat ?recurs - recurs)
        )

    ; accions 
    (:action moure
        :parameters (?rover - rover ?origen - base ?desti - base)
        :precondition (and
            (esta_a ?rover ?origen)
            (connectada ?origen ?desti)
        )
        :effect (and
            (not (esta_a ?rover ?origen))
            (esta_a ?rover ?desti)
        )
    )

    (:action carregar
        :parameters (?rover - rover ?recurs - recurs ?base - base)
        :precondition (and
            (esta_a ?rover ?base)
            (esta_a ?recurs ?base)
        )
        :effect (and
            (not (esta_a ?recurs ?base))
            (carregat ?recurs ?rover)
        )
    )

    (:action lliurar
        :parameters (?rover - rover ?recurs - recurs ?peticio - peticio ?base - base)
        :precondition (and
            (esta_a ?rover ?base)
            (carregat ?recurs ?rover)
            (demana ?peticio ?base)
            (compatible ?recurs ?peticio)
            (not (servida ?peticio))
        )
        :effect (and
            (not (carregat ?recurs ?rover))
            (servida ?peticio)
            (lliurat ?recurs)
        )
    )
)