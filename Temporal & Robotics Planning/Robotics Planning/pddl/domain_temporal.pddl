(define (domain gestione)

    (:requirements
        :strips
        :typing
        :durative-actions
        :fluents
        :universal-preconditions
        :adl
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
        (boxcaricata ?r - robot ?sp - spazio ?b - box ?c - contenuto)
        (richiede ?s - stazione ?c - contenuto)
        (ricevuto ?s - stazione ?c - contenuto)
        (muoviti ?r - robot)
        (non_occupato ?r - robot)
    )

    (:functions 
        (numspostamenti ?r - robot)
    )

    (:durative-action carica_box
        :parameters (
            ?r - robot
            ?p - posizione
            ?b - box
            ?s - spazio
        )
        :duration (= ?duration 1)
        :condition ( and 
            (over all (allaposizione ?p ?r))
            (over all (allaposizione ?p ?b))
            (at start (vuota ?b))
            (at start (nonusata ?b))
            (at start (libero ?r ?s))
            (at start (non_occupato ?r))
        )
        :effect ( and 
            (at start (not (non_occupato ?r)))
            (at end (not (nonusata ?b)))
            (at end (caricatasurobot ?r ?s ?b))
            (at end (not (allaposizione ?p ?b)))
            (at end (not (libero ?r ?s)))
            (at end (non_occupato ?r))
        )
    )
    
    (:durative-action carica_contenuto
        :parameters (
            ?r - robot
            ?p - posizione
            ?b - box 
            ?c - contenuto
            ?st - stazione
            ?s - spazio
        )
        :duration (= ?duration 2)
        :condition ( and 
            (over all (caricatasurobot ?r ?s ?b))
            (over all (allaposizione ?p ?r))
            (over all (allaposizione ?p ?c))
            (over all (richiede ?st ?c))
            (at start (non_occupato ?r))
	        (at start (vuota ?b))
        )
        :effect ( and 
            (at start (not (non_occupato ?r)))
            (at end (not (vuota ?b)))
            (at end (boxcaricata ?r ?s ?b ?c))
            (at end (muoviti ?r))
            (at end (non_occupato ?r))
        )
    )
    
    (:durative-action scarica
        :parameters (
            ?r - robot
            ?b - box
            ?c - contenuto
            ?st - stazione
            ?s - spazio
        )
        :duration (= ?duration 3)
        :condition ( and
            (over all (allaposizione ?st ?r))
            (at start (richiede ?st ?c))
            (at start (boxcaricata ?r ?s ?b ?c))
            (at start (non_occupato ?r))
        )
        :effect ( and 
            (at start (not (non_occupato ?r)))
            (at end (ricevuto ?st ?c))
            (at end (not (richiede ?st ?c)))
            (at end (not (boxcaricata ?r ?s ?b ?c)))
            (at end (vuota ?b))
            (at end (non_occupato ?r))
        )
    )
    
    (:durative-action spostamento 
        :parameters (
            ?r - robot
            ?p1 - posizione
            ?p2 - posizione
        )
        :duration (= ?duration 1)
        :condition ( and
            (at start (posizioniconnesse ?p1 ?p2))
            (at start (allaposizione ?p1 ?r))
            (at start (muoviti ?r))
            (at start (non_occupato ?r))
        )
        :effect ( and 
            (at start (not (non_occupato ?r)))
	        (at start (not (allaposizione ?p1 ?r)))
            (at end (allaposizione ?p2 ?r))
            (at end (non_occupato ?r))
            (at end (increase (numspostamenti ?r) 1))
        )
    )
)

