(define (problem problema2)
    (:domain transport-marcia-basic)

    (:objects
        rover1 rover2 - rover
        magatzem base2 poblat1 poblat2 - base
        recurs1 recurs2 - recurs
        peticio1 peticio2 peticio3 peticio4 - peticio
    )

    (:init
        (esta_a rover1 magatzem)
        (esta_a rover2 poblat2)

        (esta_a recurs1 magatzem)
        (esta_a recurs2 magatzem)

        (demana peticio1 poblat1)
        (demana peticio2 poblat1)

        (demana peticio3 poblat2)
        (demana peticio4 poblat2)

        (connectada magatzem base2)
        (connectada base2 magatzem)

        (connectada poblat1 base2)
        (connectada base2 poblat1)

        (connectada poblat2 base2)
        (connectada base2 poblat2)

        (compatible recurs1 peticio1)
        (compatible recurs1 peticio3)

        (compatible recurs2 peticio2)
        (compatible recurs2 peticio4)
    )

    (:goal
        (and
            (lliurat recurs1)
            (lliurat recurs2)
        )
    )
)
