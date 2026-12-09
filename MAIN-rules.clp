(deffunction AGENT::run-current-frame ()
  (assert (frame-ready))
  (focus AGENT)
  (run)
  (do-for-all-facts ((?f ag_bel)) (eq ?f:bel_pname driving-lights-maneuver)
    (printout t "AGENT " ?f:bel_pname " " ?f:bel_pval crlf))
  (do-for-all-facts ((?f decision-time)) TRUE
    (printout t "<M> AGENT Decision time: " ?f:seconds " sec." crlf))
  (do-for-all-facts ((?f lighting-profile)) TRUE
    (printout t "AGENT profile " ?f:beam "/" ?f:front "/" ?f:rear "/" ?f:reason crlf))
  (do-for-all-facts ((?f advisory)) TRUE
    (printout t "AGENT advisory " ?f:action crlf)))

(deffunction AGENT::run-scenario (?scenario)
  (loop-for-count (?i 1 35)
    (reset)
    (printout t "PERCEPT-MANAGER: timp = " ?i crlf)
    (if (read-frame ?scenario ?i)
      then
      (run-current-frame)
      else
      (printout t "Cadru indisponibil: " ?scenario "/t" ?i crlf)
      (return FALSE)))
  (return TRUE))
