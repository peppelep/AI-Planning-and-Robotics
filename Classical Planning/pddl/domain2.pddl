(define (domain gestione)

    (:requirements
        :strips
        :typing
    )

    (:types
        robot box contenuto - oggetto
        stazione - posizione
        spazio 
    )
    
    (:predicates
        (posizioniconnesse ?p1 - posizione ?p2 - posizione)
        (allaposizione ?p - posizione ?o - oggetto)
        (vuota ?b - box)
        (nonusata ?b - box)
        (libero ?r - robot ?sp - spazio)
        (caricatasurobot ?r - robot ?sp - spazio ?b - box)
        (boxCaricata ?r - robot ?sp - spazio ?b - box ?c - contenuto)
        (richiede ?s - stazione ?c - contenuto)
        (ricevuto ?s - stazione ?c - contenuto)
        (muoviti ?r - robot)
    )

    (:action carica_box
        :parameters (
            ?r - robot
            ?p - posizione
            ?b - box
            ?s - spazio
        )
        :precondition ( and 	
            (allaPosizione ?p ?r)
            (allaPosizione ?p ?b)
            (vuota ?b)
            (nonUsata ?b)
            (libero ?r ?s)
        )
        :effect ( and 
            (not (nonUsata ?b))
            (caricataSuRobot ?r ?s ?b)
            (not (allaPosizione ?p ?b))
            (not (libero ?r ?s))
        )
    )
    
    (:action carica_contenuto
        :parameters (
            ?r - robot
            ?p - posizione
            ?b - box 
            ?c - contenuto
            ?st - stazione
            ?s - spazio
        )
        :precondition ( and 	
            (caricataSuRobot ?r ?s ?b)
            (allaPosizione ?p ?r)
            (allaPosizione ?p ?c)
            (vuota ?b)
            (richiede ?st ?c)
        )
        :effect ( and 
            (not (vuota ?b))
            (boxCaricata ?r ?s ?b ?c)
            (muoviti ?r)
        )
    )
    
    (:action scarica
        :parameters (
            ?r - robot
            ?b - box
            ?c - contenuto
            ?st - stazione
            ?s - spazio
        )
        :precondition ( and
            (allaPosizione ?st ?r)
            (richiede ?st ?c)
            (boxCaricata ?r ?s ?b ?c)
        )
        :effect ( and 
            (not (richiede ?st ?c))
            (ricevuto ?st ?c)
            (not (boxCaricata ?r ?s ?b ?c))
	    (vuota ?b)
        )
    )
    
    (:action spostamento 
        :parameters (
            ?r - robot
            ?p1 - posizione
            ?p2 - posizione
        )
        :precondition ( and
            (posizioniConnesse ?p1 ?p2)
            (allaPosizione ?p1 ?r)
            (muoviti ?r)
        )
        :effect ( and 
            (allaPosizione ?p2 ?r)
            (not (allaPosizione ?p1 ?r))
        )
    )
    
)

