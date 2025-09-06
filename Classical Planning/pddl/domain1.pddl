(define (domain gestione)

    (:requirements
        :strips
        :typing
    )

    (:types
        robot box contenuto - oggetto
        stazione - posizione 
    )

    (:predicates
        (posizioniConnesse ?p1 - posizione ?p2 - posizione)
        (allaPosizione ?p - posizione ?o - oggetto)
        (vuota ?b - box)
        (nonUsata ?b - box)
        (caricaSuRobot ?r - robot ?b - box)
        (boxCaricata ?r - robot ?b - box ?c - contenuto)
        (richiede ?s - stazione ?c - contenuto)
        (ricevuto ?s - stazione ?c - contenuto)
        (muoviti ?r - robot)
    )

    (:action carica_box
        :parameters (
            ?r - robot
            ?p - posizione
            ?b - box
        )
        :precondition ( and 
            (allaPosizione ?p ?r)
            (allaPosizione ?p ?b)
            (vuota ?b)
            (nonUsata ?b)
        )
        :effect ( and 
            (not (nonUsata ?b))
            (caricaSuRobot ?r ?b)
            (not (allaPosizione ?p ?b))
        )
    )
    
    (:action carica_contenuto
        :parameters (
            ?r - robot
            ?p - posizione
            ?b - box 
            ?c - contenuto
            ?s - stazione
        )
        :precondition ( and 
            (caricaSuRobot ?r ?b)
            (allaPosizione ?p ?r)
            (allaPosizione ?p ?c)
            (vuota ?b)
            (richiede ?s ?c)
        )
        :effect ( and 
            (not (vuota ?b))
            (boxCaricata ?r ?b ?c)
            (muoviti ?r)
        )
    )
    
    (:action scarica
        :parameters (
            ?r - robot
            ?b - box
            ?c - contenuto
            ?s - stazione
        )
        :precondition ( and
            (allaPosizione ?s ?r)
            (richiede ?s ?c)
            (boxCaricata ?r ?b ?c)
        )
        :effect ( and 
            (not (richiede ?s ?c))
            (ricevuto ?s ?c)
            (not (boxCaricata ?r ?b ?c))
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
