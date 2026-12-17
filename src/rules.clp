;  ----- Szablony ----- 

(deftemplate question
   (slot id (type SYMBOL))
   (multislot options (type SYMBOL)))

(deftemplate answer
   (slot question (type SYMBOL))
   (slot value (type SYMBOL)))

(deftemplate ask
   (slot question (type SYMBOL)))

(deftemplate career
   (slot id (type SYMBOL)))

;  ----- Pytania ----- 

(deffacts questions
   (question (id love-money) (options yes no))
   (question (id productive-work) (options yes no))
   (question (id can-code) (options yes no rusty))
   (question (id afraid-of-responsibility) (options yes no))
   (question (id grand-vision) (options yes no))
   (question (id has-money) (options yes no))
   (question (id has-conscience) (options yes no))
   (question (id exceptional-talent) (options yes no))
   (question (id bitter) (options yes no))
   (question (id excited-by-ideas) (options yes no fake-it))
   (question (id really) (options yes no))
   (question (id games-important) (options yes no))
   (question (id make-games-alone) (options yes no))
   (question (id basic-grammar) (options yes no))
   (question (id good-at-games) (options yes no))
   (question (id from-asia) (options korea china no))
   (question (id mind-underappreciated) (options yes no))
   (question (id visually-oriented) (options yes no))
   (question (id prefer-working) (options yes no))
   (question (id proper-artist) (options yes no))
   (question (id french) (options yes no))
   (question (id asian) (options yes no))
   (question (id crafting-crates) (options yes no))
   (question (id two-weeks-two-seconds) (options yes no))
   (question (id unfinished-tools) (options yes no))
   (question (id speak-spreadsheet) (options yes no))
   (question (id told-what-to-do) (options yes no))
   (question (id obsess-details) (options yes no))
   (question (id gore-fixation) (options yes no))
   (question (id like-alone) (options yes no))
   (question (id musical) (options yes no))
   (question (id shoot-or-blow-up) (options yes no))
   (question (id movies) (options yes no))
   (question (id celebrity) (options yes no))
   (question (id appearance) (options yes no))
   (question (id male) (options yes no))
   (question (id arts-and-crafts) (options yes no))
   (question (id mind-errors) (options yes no))
   (question (id choose-company) (options yes no)))

;  ----- Reguły dialogu ----- 

(defrule ask-love-money
   (logical (not (answer (question love-money))))
   => (assert (ask (question love-money))))

(defrule ask-productive-work
   (logical (answer (question love-money) (value yes))
            (not (answer (question productive-work))))
   => (assert (ask (question productive-work))))

(defrule ask-can-code
   (logical (answer (question productive-work) (value yes))
            (not (answer (question can-code))))
   => (assert (ask (question can-code))))

(defrule ask-afraid-of-responsibility
   (logical (answer (question productive-work) (value no))
            (not (answer (question afraid-of-responsibility))))
   => (assert (ask (question afraid-of-responsibility))))

(defrule ask-grand-vision
   (logical (answer (question afraid-of-responsibility) (value no))
            (not (answer (question grand-vision))))
   => (assert (ask (question grand-vision))))

(defrule ask-has-money
   (logical (answer (question grand-vision) (value no))
            (not (answer (question has-money))))
   => (assert (ask (question has-money))))

(defrule ask-has-conscience
   (logical (answer (question has-money) (value yes))
            (not (answer (question has-conscience))))
   => (assert (ask (question has-conscience))))

(defrule ask-exceptional-talent
   (logical (answer (question love-money) (value no))
            (not (answer (question exceptional-talent))))
   => (assert (ask (question exceptional-talent))))

(defrule ask-bitter
   (logical (answer (question exceptional-talent) (value no))
            (not (answer (question bitter))))
   => (assert (ask (question bitter))))

(defrule ask-excited-by-ideas
   (logical (answer (question exceptional-talent) (value yes))
            (not (answer (question excited-by-ideas))))
   => (assert (ask (question excited-by-ideas))))

(defrule ask-really
   (logical (answer (question excited-by-ideas) (value yes))
            (not (answer (question really))))
   => (assert (ask (question really))))

(defrule ask-games-important
   (logical (or (answer (question excited-by-ideas) (value no))
                (answer (question really) (value no)))
            (not (answer (question games-important))))
   => (assert (ask (question games-important))))

(defrule ask-make-games-alone
   (logical (answer (question games-important) (value yes))
            (not (answer (question make-games-alone))))
   => (assert (ask (question make-games-alone))))

(defrule ask-basic-grammar
   (logical (answer (question make-games-alone) (value no))
            (not (answer (question basic-grammar))))
   => (assert (ask (question basic-grammar))))

(defrule ask-good-at-games
   (logical (answer (question basic-grammar) (value no))
            (not (answer (question good-at-games))))
   => (assert (ask (question good-at-games))))

(defrule ask-from-asia
   (logical (answer (question good-at-games) (value yes))
            (not (answer (question from-asia))))
   => (assert (ask (question from-asia))))

(defrule ask-mind-underappreciated
   (logical (answer (question really) (value yes))
            (not (answer (question mind-underappreciated))))
   => (assert (ask (question mind-underappreciated))))

(defrule ask-visually-oriented
   (logical (answer (question mind-underappreciated) (value yes))
            (not (answer (question visually-oriented))))
   => (assert (ask (question visually-oriented))))

(defrule ask-prefer-working
   (logical (answer (question visually-oriented) (value yes))
            (not (answer (question prefer-working))))
   => (assert (ask (question prefer-working))))

(defrule ask-proper-artist
   (logical (answer (question prefer-working) (value yes))
            (not (answer (question proper-artist))))
   => (assert (ask (question proper-artist))))

(defrule ask-french
   (logical (answer (question proper-artist) (value yes))
            (not (answer (question french))))
   => (assert (ask (question french))))

(defrule ask-asian
   (logical (answer (question french) (value no))
            (not (answer (question asian))))
   => (assert (ask (question asian))))

(defrule ask-crafting-crates
   (logical (answer (question asian) (value no))
            (not (answer (question crafting-crates))))
   => (assert (ask (question crafting-crates))))

(defrule ask-two-weeks-two-seconds
   (logical (answer (question proper-artist) (value no))
            (not (answer (question two-weeks-two-seconds))))
   => (assert (ask (question two-weeks-two-seconds))))

(defrule ask-unfinished-tools
   (logical (answer (question visually-oriented) (value no))
            (not (answer (question unfinished-tools))))
   => (assert (ask (question unfinished-tools))))

(defrule ask-speak-spreadsheet
   (logical (answer (question unfinished-tools) (value no))
            (not (answer (question speak-spreadsheet))))
   => (assert (ask (question speak-spreadsheet))))

(defrule ask-told-what-to-do
   (logical (answer (question speak-spreadsheet) (value yes))
            (not (answer (question told-what-to-do))))
   => (assert (ask (question told-what-to-do))))

(defrule ask-obsess-details
   (logical (answer (question told-what-to-do) (value yes))
            (not (answer (question obsess-details))))
   => (assert (ask (question obsess-details))))

(defrule ask-gore-fixation
   (logical (answer (question obsess-details) (value yes))
            (not (answer (question gore-fixation))))
   => (assert (ask (question gore-fixation))))

(defrule ask-like-alone
   (logical (answer (question mind-underappreciated) (value no))
            (not (answer (question like-alone))))
   => (assert (ask (question like-alone))))

(defrule ask-musical
   (logical (answer (question like-alone) (value yes))
            (not (answer (question musical))))
   => (assert (ask (question musical))))

(defrule ask-shoot-or-blow-up
   (logical (answer (question musical) (value yes))
            (not (answer (question shoot-or-blow-up))))
   => (assert (ask (question shoot-or-blow-up))))

(defrule ask-movies
   (logical (answer (question like-alone) (value no))
            (not (answer (question movies))))
   => (assert (ask (question movies))))

(defrule ask-celebrity
   (logical (answer (question movies) (value yes))
            (not (answer (question celebrity))))
   => (assert (ask (question celebrity))))

(defrule ask-appearance
   (logical (answer (question celebrity) (value no))
            (not (answer (question appearance))))
   => (assert (ask (question appearance))))

(defrule ask-male
   (logical (answer (question appearance) (value yes))
            (not (answer (question male))))
   => (assert (ask (question male))))

(defrule ask-arts-and-crafts
   (logical (answer (question male) (value no))
            (not (answer (question arts-and-crafts))))
   => (assert (ask (question arts-and-crafts))))

(defrule ask-mind-errors
   (logical (answer (question movies) (value no))
            (not (answer (question mind-errors))))
   => (assert (ask (question mind-errors))))

(defrule ask-choose-company
   (logical (answer (question mind-errors) (value no))
            (not (answer (question choose-company))))
   => (assert (ask (question choose-company))))

; ----- Reguły wniosków końcowych ----- 

(defrule game-critic (logical (answer (question bitter) (value yes)))
   => (assert (career (id game-critic))))

(defrule game-reviewer (logical (answer (question bitter) (value no)))
   => (assert (career (id game-reviewer))))

(defrule marketer (logical (answer (question excited-by-ideas) (value fake-it)))
   => (assert (career (id marketer))))

(defrule social-games-studio-employee (logical (answer (question games-important) (value no)))
   => (assert (career (id social-games-studio-employee))))

(defrule indie-developer (logical (answer (question make-games-alone) (value yes)))
   => (assert (career (id indie-developer))))

(defrule blogger (logical (answer (question basic-grammar) (value yes)))
   => (assert (career (id blogger))))

(defrule gamer-not-good (logical (answer (question good-at-games) (value no)))
   => (assert (career (id gamer))))

(defrule gamer-not-from-asia (logical (answer (question from-asia) (value no)))
   => (assert (career (id gamer))))

(defrule starcraft-cyberathlete (logical (answer (question from-asia) (value korea)))
   => (assert (career (id starcraft-cyberathlete))))

(defrule gold-farmer (logical (answer (question from-asia) (value china)))
   => (assert (career (id gold-farmer))))

(defrule programmer (logical (answer (question can-code) (value yes)))
   => (assert (career (id programmer))))

(defrule technical-lead (logical (answer (question can-code) (value rusty)))
   => (assert (career (id technical-lead))))

(defrule out-of-luck (logical (answer (question can-code) (value no)))
   => (assert (career (id out-of-luck))))

(defrule consultant (logical (answer (question afraid-of-responsibility) (value yes)))
   => (assert (career (id consultant))))
   
(defrule creative-director (logical (answer (question grand-vision) (value yes)))
   => (assert (career (id creative-director))))

(defrule producer (logical (answer (question has-money) (value no)))
   => (assert (career (id producer))))

(defrule studio-head (logical (answer (question has-conscience) (value yes)))
   => (assert (career (id studio-head))))

(defrule social-games-studio-head (logical (answer (question has-conscience) (value no)))
   => (assert (career (id social-games-studio-head))))

(defrule art-director (logical (answer (question prefer-working) (value no)))
   => (assert (career (id art-director))))

(defrule comic-artist (logical (answer (question french) (value yes)))
   => (assert (career (id comic-artist))))

(defrule concept-artist (logical (answer (question asian) (value yes)))
   => (assert (career (id concept-artist))))

(defrule environmental-artist (logical (answer (question crafting-crates) (value yes)))
   => (assert (career (id environmental-artist))))

(defrule artist-2d (logical (answer (question crafting-crates) (value no)))
   => (assert (career (id artist-2d))))

(defrule animator (logical (answer (question two-weeks-two-seconds) (value yes)))
   => (assert (career (id animator))))

(defrule artist-3d (logical (answer (question two-weeks-two-seconds) (value no)))
   => (assert (career (id artist-3d))))

(defrule level-designer (logical (answer (question unfinished-tools) (value yes)))
   => (assert (career (id level-designer))))

(defrule writer (logical (answer (question speak-spreadsheet) (value no)))
   => (assert (career (id writer))))

(defrule lead-game-designer (logical (answer (question told-what-to-do) (value no)))
   => (assert (career (id lead-game-designer))))

(defrule event-scripter (logical (answer (question obsess-details) (value no)))
   => (assert (career (id event-scripter))))

(defrule game-designer (logical (answer (question gore-fixation) (value no)))
   => (assert (career (id game-designer))))

(defrule combat-designer (logical (answer (question gore-fixation) (value yes)))
   => (assert (career (id combat-designer))))

(defrule office-it (logical (answer (question musical) (value no)))
   => (assert (career (id office-it))))

(defrule sound-designer
   (logical (answer (question shoot-or-blow-up) (value yes)))
   => (assert (career (id sound-designer))))

(defrule composer
   (logical (answer (question shoot-or-blow-up) (value no)))
   => (assert (career (id composer))))

(defrule voice-actor (logical (answer (question celebrity) (value yes)))
   => (assert (career (id voice-actor))))

(defrule motion-capture-actor
   (logical (answer (question appearance) (value no)))
   => (assert (career (id motion-capture-actor))))

(defrule military-shooter-packaging-model (logical (answer (question male) (value yes)))
   => (assert (career (id military-shooter-packaging-model))))

(defrule cosplayer (logical (answer (question arts-and-crafts) (value yes)))
   => (assert (career (id cosplayer))))

(defrule booth-babe (logical (answer (question arts-and-crafts) (value no)))
   => (assert (career (id booth-babe))))

(defrule quality-assurance (logical (answer (question mind-errors) (value yes)))
   => (assert (career (id quality-assurance))))

(defrule guild-leader (logical (answer (question choose-company) (value yes)))
   => (assert (career (id guild-leader))))

(defrule community-manager (logical (answer (question choose-company) (value no)))
   => (assert (career (id community-manager))))
