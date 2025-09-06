(define (problem delivery-problem)
    (:domain gestione)
    (:objects
        cw p1 p2 - posizione
        r1 - robot

        box1 box2 box3 - box

        bolt valve tool - contenuto

        ws1 ws2 ws3 - stazione
    )
    (:init
        (allaPosizione cw box1)
        (allaPosizione cw box2)
        (allaPosizione cw box3)

        (allaPosizione cw bolt)
        (allaPosizione cw valve)
        (allaPosizione cw tool)

        (allaPosizione cw r1)

        (vuota box1)
        (vuota box2)
        (vuota box3)
        (nonUsata box1)
        (nonUsata box2)
        (nonUsata box3)

        (richiede ws1 bolt)
        (richiede ws1 valve)
        (richiede ws1 tool)
        (richiede ws2 tool)
        (richiede ws2 bolt)
        (richiede ws3 valve)
        (richiede ws3 tool)

        (posizioniconnesse cw p1)
        (posizioniconnesse p1 cw)
        (posizioniconnesse p1 ws1)
        (posizioniconnesse ws1 p1)
        (posizioniconnesse cw p2)
        (posizioniconnesse p2 cw)
        (posizioniconnesse p2 ws2)
        (posizioniconnesse ws2 p2)
        (posizioniconnesse ws1 ws2)
        (posizioniconnesse cw ws3)
        (posizioniconnesse ws3 cw)
    )
    (:goal
        (and
            (ricevuto ws1 bolt)
            (ricevuto ws1 valve)
            (ricevuto ws1 tool)
            (ricevuto ws2 tool)
            (ricevuto ws2 bolt)
            (ricevuto ws3 valve)
            (ricevuto ws3 tool)
        )
    )
)
