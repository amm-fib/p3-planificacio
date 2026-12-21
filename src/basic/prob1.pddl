(define (problem problema1)
    (:domain transport-marcia-basic)

    (:objects
        rover1 - rover
        magatzem base2 assentament - base
        recurs1 - recurs
        peticio1 - peticio
    )

    (:init
        (esta_a rover1 magatzem)
        (esta_a recurs1 magatzem)

        (connectada magatzem base2)
        (connectada base2 magatzem)
        (connectada base2 assentament)
        (connectada assentament base2)

        (demana peticio1 assentament)
        (compatible recurs1 peticio1)
    )

    (:goal
        (lliurat recurs1)
    )
)
