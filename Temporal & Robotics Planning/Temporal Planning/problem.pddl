(define (problem consegna)
    (:domain gestione)
    (:objects
        cw p1 p2 p3 - posizione
        r1 r2 - robot
        
        sp1 sp2 sp3 - spazio

        box1 box2 box3 - box

        bolt valve tool - contenuto

        ws1 ws2 - stazione
    )

    (:init
        (allaPosizione cw box1)
        (allaPosizione cw box2)
        (allaPosizione cw box3)

        (allaPosizione cw bolt)
        (allaPosizione cw valve)
        (allaPosizione cw tool)

        (allaPosizione cw r1)
        (allaPosizione cw r2)

        (vuota box1)
        (vuota box2)
        (vuota box3)
        (nonUsata box1)
        (nonUsata box2)
        (nonUsata box3)
        (libero r1 sp1)
        (libero r1 sp2)
        (libero r2 sp3)
        (non_occupato r1)
        (non_occupato r2)
        (= (numspostamenti r1) 0)
        (= (numspostamenti r2) 0)

        (richiede ws1 bolt)
        (richiede ws1 valve)
        (richiede ws1 tool)
        (richiede ws2 tool)
        (richiede ws2 bolt)

        (posizioniconnesse cw p1)
        (posizioniconnesse p1 cw)
        (posizioniconnesse p1 p2)
        (posizioniconnesse p2 p1)
        (posizioniconnesse p2 ws1)
        (posizioniconnesse ws1 p2)
        (posizioniconnesse p1 p3)
        (posizioniconnesse p3 p1)
        (posizioniconnesse p3 ws2)
        (posizioniconnesse ws2 p3)
    )

    (:goal
        (and
            (ricevuto ws1 bolt)
            (ricevuto ws1 valve)
	        (ricevuto ws1 tool)
            (ricevuto ws2 tool)
	        (ricevuto ws2 bolt)
        )
    )
    
    (:metric minimize (+ (numspostamenti r1) (numspostamenti r2)))
    
)