(define (problem delivery-problem)
    (:domain gestione)
    (:objects
        cw p1 p2 - posizione
        r1 - robot
        
        sp1 sp2 sp3 - spazio

        box1 box2 box3 box4 - box

        bolt valve tool - contenuto

        ws1 ws2 - stazione
    )

    (:init
        (allaposizione cw box1)
        (allaposizione cw box2)
        (allaposizione cw box3)
	    (allaposizione cw box4)

        (allaposizione cw bolt)
        (allaposizione cw valve)
        (allaposizione cw tool)

        (allaposizione cw r1)

        (vuota box1)
        (vuota box2)
        (vuota box3)
        (vuota box4)
        (nonusata box1)
        (nonusata box2)
        (nonusata box3)
        (nonusata box4)
        (libero r1 sp1)
        (libero r1 sp2)
        (libero r1 sp3)
	    (non_occupato r1)
	    (= (numspostamenti r1) 0)
	

        (richiede ws1 bolt)
        (richiede ws1 valve)
	    (richiede ws1 tool)
        (richiede ws2 tool)
        (richiede ws2 bolt)

        (posizioniconnesse cw p1)
        (posizioniconnesse p1 cw)
        (posizioniconnesse p1 ws1)
        (posizioniconnesse ws1 p1)
        (posizioniconnesse cw p2)
        (posizioniconnesse p2 cw)
        (posizioniconnesse p2 ws2)
        (posizioniconnesse ws2 p2)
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
    
    (:metric minimize (numspostamenti r1))
    
)
