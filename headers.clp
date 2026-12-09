(defmodule MAIN)

(defmodule PERCEPT-MANAGER (export deftemplate ag_percept) (export deffunction read-frame))

; Formatul proiectului public de referinta.
(deftemplate ag_percept
  (slot percept_pobj (type SYMBOL))
  (slot percept_pname (type SYMBOL))
  (slot percept_pval (type SYMBOL NUMBER)))

(deffunction PERCEPT-MANAGER::read-frame (?scenario ?frame)
  (load-facts (str-cat "percepts/" ?scenario "/t" ?frame ".clp")))
(defmodule AGENT (import PERCEPT-MANAGER deftemplate ag_percept)
                 (import PERCEPT-MANAGER deffunction read-frame) (export ?ALL))

(defglobal ?*ag-measure-time* = TRUE)

(deftemplate ag_bel
  (slot bel_type (allowed-symbols moment))
  (slot bel_pobj)
  (slot bel_pname)
  (slot bel_pval))

(deftemplate lighting-context
  (slot period (allowed-symbols day night))
  (slot road-light (allowed-symbols lit unlit))
  (slot weather (allowed-symbols clear dense-fog heavy-rain heavy-snow reduced-visibility))
  (slot oncoming (type NUMBER) (range -1 ?VARIABLE))
  (slot preceding (type NUMBER) (range -1 ?VARIABLE)))

(deftemplate lighting-proposal
  (slot beam (allowed-symbols off drl low high))
  (slot front (allowed-symbols on off))
  (slot rear (allowed-symbols on off)))

(deftemplate lighting-profile
  (slot beam)
  (slot front (default off))
  (slot rear (default off))
  (slot reason))

(deftemplate decision-time (slot seconds (type NUMBER)))
(deftemplate advisory (slot action (type SYMBOL)))
