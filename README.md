# bible

supports de mes cours de Bible.

Les polices utilisées pour le grec et l'hébreu sont respectivement SBL Greek et SBL Hebrew, à installer sur l'ordinateur.
SBL Greek n'a pas d'italique : il est simulé en penchant les lettres.
La police du texte français est Linux Libertine (fournie avec TeX Live).

Lorsque les langues sont en vis-à-vis (hébreu ou grec sur les pages de gauche, français sur les pages de droite), un seul fichier tex contient les deux textes, synchronisés verset par verset grâce au paquet paracol, avec \verset{langue originale}{français}.
Les macros et leur syntaxe sont décrites dans assets/versets.tex, commun à Galates et Ézéchiel :
- chaque ligne dans \verset est une ligne du PDF ;
- les > en début de ligne donnent le niveau d'indentation ;
- un / après les > met toute la ligne en italique.
Les titres (\section, \subsection...) et les espacements écrits hors de \verset ne s'écrivent qu'une fois. Ils s'affichent d'un seul côté, réglé par \colonnetitres au début du texte :
- 0 : au-dessus de la langue originale, page de gauche (Galates) ;
- 1 : au-dessus du français, page de droite (valeur par défaut, Ézéchiel).

Chaque cours a un document principal, qui appelle les différentes parties et produit le PDF final : c'est lui qu'il faut compiler.
Ce qui est commun aux cours est dans assets/ :
- style.tex : mise en page, polices et titres (\stylestructure passe le texte biblique en 14pt avec des titres de structure) ;
- versets.tex : macros des versets ;
- methode.tex : méthode de lecture d'un texte biblique ;
- plan.lua : plan automatique du texte (\plandutexte affiche les titres, les versets et les pages du texte qui suit \stylestructure) ;
- cotes-anatolie.tex et cotes-proche-orient.tex : fonds des cartes (Natural Earth, domaine public) ;
- seminaire_lyon.pdf et seminaire_lyon.svg : logo du séminaire (LaTeX utilise le PDF).
Après une modification dans assets/, recompiler les deux cours.

Commandes utiles dans le texte français (définies dans style.tex) :
- \grec{πίστις} : mot grec dans une phrase ;
- \papyrus{46} : sigle d'un papyrus (P gothique, numéro en exposant).

Pour Galates, le document principal est galates/Cours sur Galates.tex, qui inclut dans l'ordre :
- Ga introduction.tex, avec les cartes Ga carte.tex et Ga carte voyages.tex ;
- assets/methode.tex ;
- Ga rhetorique.tex : éléments rhétoriques de la lettre ;
- Ga bibliographie.tex, puis Ga traduction.tex (textes bibliques utilisés) ;
- Ga plan.tex : plan automatique ;
- Ga texte.tex : grec et français en vis-à-vis.

Pour Ézéchiel, le document principal est ezechiel/Cours sur Ezechiel.tex, qui inclut dans l'ordre :
- Ez prophetisme.tex, avec la carte de la déportation Ez carte.tex ;
- Ez chronologie.tex et Ez plan.tex ;
- Ez vocabulaire.tex ;
- assets/methode.tex ;
- Ez bibliographie.tex ;
- Ez 33-37.tex : hébreu et français en vis-à-vis.

La compilation se fait par LuaLaTeX
Les PDF finaux ne sont pas dans le dépôt : il faut compiler le document principal de chaque cours pour les obtenir.


Pour définir un environnement LaTeX dans VSCode, installer l'extension LaTeX Workshop, et installer latexindent:
brew install perl
brew install cpanm
cpanm YAML::Tiny
cpanm File::HomeDir