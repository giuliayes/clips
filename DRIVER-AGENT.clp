(defrule AGENT::time-start
  (declare (salience 100))
  (frame-ready)
  (test (eq ?*ag-measure-time* TRUE))
  =>
  (assert (tstart (time))))

(defrule AGENT::percepts-into-beliefs
  (declare (salience 90))
  (ag_percept (percept_pobj ?o) (percept_pname ?p) (percept_pval ?v))
  =>
  (assert (ag_bel (bel_type moment) (bel_pobj ?o) (bel_pname ?p) (bel_pval ?v))))

(defrule AGENT::assemble-context
  (declare (salience 80))
  (ag_bel (bel_pobj spatiu) (bel_pname period) (bel_pval ?period&day|night))
  (ag_bel (bel_pobj drum) (bel_pname road-light) (bel_pval ?light&lit|unlit))
  (ag_bel (bel_pobj spatiu) (bel_pname weather)
          (bel_pval ?weather&clear|dense-fog|heavy-rain|heavy-snow|reduced-visibility))
  (ag_bel (bel_pobj ego) (bel_pname nearest-oncoming-m)
          (bel_pval ?op&:(numberp ?op)&:(or (= ?op -1) (>= ?op 0))))
  (ag_bel (bel_pobj ego) (bel_pname nearest-preceding-m)
          (bel_pval ?ahead&:(numberp ?ahead)&:(or (= ?ahead -1) (>= ?ahead 0))))
  =>
  (assert (lighting-context (period ?period) (road-light ?light)
            (weather ?weather) (oncoming ?op) (preceding ?ahead))))

(defrule AGENT::assemble-proposal
  (declare (salience 80))
  (ag_bel (bel_pobj ego) (bel_pname proposed-beam) (bel_pval ?beam&off|drl|low|high))
  (ag_bel (bel_pobj ego) (bel_pname proposed-front-fog) (bel_pval ?front&on|off))
  (ag_bel (bel_pobj ego) (bel_pname proposed-rear-fog) (bel_pval ?rear&on|off))
  =>
  (assert (lighting-proposal (beam ?beam) (front ?front) (rear ?rear))))

(defrule AGENT::dense-fog
  (lighting-context (weather dense-fog))
  =>
  (assert (lighting-profile (beam low) (front on) (rear on) (reason dense-fog))))

(defrule AGENT::reduced-visibility
  (lighting-context (weather heavy-rain|heavy-snow|reduced-visibility))
  =>
  (assert (lighting-profile (beam low) (reason reduced-visibility))))

(defrule AGENT::clear-day
  (lighting-context (period day) (weather clear))
  =>
  (assert (lighting-profile (beam drl) (reason clear-day)))
  (assert (lighting-profile (beam low) (reason clear-day))))

(defrule AGENT::night-oncoming
  (lighting-context (period night) (weather clear)
                    (oncoming ?d&:(>= ?d 0)&:(<= ?d 200)))
  =>
  (assert (lighting-profile (beam low) (reason oncoming-200m))))

(defrule AGENT::night-preceding
  (lighting-context (period night) (weather clear)
    (oncoming ?o&:(or (= ?o -1) (> ?o 200)))
    (preceding ?d&:(>= ?d 0)&:(<= ?d 100)))
  =>
  (assert (lighting-profile (beam low) (reason preceding-100m))))

(defrule AGENT::clear-night-lit
  (lighting-context (period night) (weather clear) (road-light lit)
    (oncoming ?o&:(or (= ?o -1) (> ?o 200)))
    (preceding ?p&:(or (= ?p -1) (> ?p 100))))
  =>
  (assert (lighting-profile (beam low) (reason lit-road))))

(defrule AGENT::clear-night-unlit
  (lighting-context (period night) (weather clear) (road-light unlit)
    (oncoming ?o&:(or (= ?o -1) (> ?o 200)))
    (preceding ?p&:(or (= ?p -1) (> ?p 100))))
  =>
  (assert (lighting-profile (beam high) (reason unlit-road)))
  (assert (lighting-profile (beam low) (reason unlit-road))))

(defrule AGENT::note-speed-reduction
  (lighting-context (period night)
                    (oncoming ?d&:(>= ?d 0)&:(<= ?d 200)))
  =>
  (assert (advisory (action reduce-speed))))

(defrule AGENT::validate-allowed
  (declare (salience -10))
  (ASK driving-lights-maneuver)
  (lighting-proposal (beam ?b) (front ?f) (rear ?r))
  (lighting-profile (beam ?b) (front ?f) (rear ?r))
  =>
  (assert (ag_bel (bel_type moment) (bel_pobj ego)
                 (bel_pname driving-lights-maneuver) (bel_pval allowed))))

(defrule AGENT::validate-prohibited
  (declare (salience -10))
  (ASK driving-lights-maneuver)
  (lighting-proposal (beam ?b) (front ?f) (rear ?r))
  (exists (lighting-profile))
  (not (lighting-profile (beam ?b) (front ?f) (rear ?r)))
  =>
  (assert (ag_bel (bel_type moment) (bel_pobj ego)
                 (bel_pname driving-lights-maneuver) (bel_pval prohibited))))

(defrule AGENT::validate-unknown
  (declare (salience -10))
  (ASK driving-lights-maneuver)
  (or (not (lighting-proposal)) (not (lighting-profile)))
  =>
  (assert (ag_bel (bel_type moment) (bel_pobj ego)
                 (bel_pname driving-lights-maneuver) (bel_pval unknown))))

(defrule AGENT::time-end
  (declare (salience -90))
  ?start <- (tstart ?started)
  =>
  (bind ?elapsed (- (time) ?started))
  (retract ?start)
  (assert (decision-time (seconds ?elapsed))))
