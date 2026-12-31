# bible

supports de mes cours de Bible.

Les polices utilisées pour le Grec et l'Hébreu sont respectivement SBL Greek et SBL Hebrew.
La police pour le texte "romain" est Libertinus

Lorsque les langues sont en vis-à-vis (hébreu ou grec sur les pages de gauche, français sur les pages de droite), un seul fichier tex contient les deux textes, synchronisés verset par verset grâce au paquet paracol, avec \verset{langue originale}{français}.
Les macros et leur syntaxe sont décrites dans assets/versets.tex, commun à Galates et Ézéchiel :
- chaque ligne dans \verset est une ligne du PDF ;
- les > en début de ligne donnent le niveau d'indentation ;
- un / après les > met toute la ligne en italique.
Les titres (\section*, \subsection*) et les espacements écrits hors de \verset ne s'écrivent qu'une fois, du côté français.

Chaque cours a un document principal, qui appelle les différentes parties et produit le PDF final : c'est lui qu'il faut compiler.
Ce qui est commun aux cours est dans assets/ :
- style.tex : mise en page, polices et titres (\stylestructure passe le texte biblique en 14pt avec des titres de structure) ;
- versets.tex : macros des versets ;
- methode.tex : méthode de lecture d'un texte biblique.
- plan.lua : plan automatique du texte (\plandutexte affiche les titres, les versets et les pages du texte qui suit \stylestructure).
Après une modification dans assets/, recompiler les deux cours.

Pour Galates, le texte est dans galates/Ga texte.tex et l'introduction dans galates/Ga introduction.tex, inclus dans galates/Cours sur Galates.tex.
Pour Ézéchiel, le texte est dans ezechiel/Ez 33-37.tex, inclus dans ezechiel/Cours sur Ezechiel.tex, qui produit directement le PDF final (introduction, puis hébreu et français en vis-à-vis).

La compilation se fait par LuaLaTeX


Pour définir un environnement LaTeX dans VSCode, installer l'extension LaTeX Workshop, et installer latexindent:
brew install perl
brew install cpanm
cpanm YAML::Tiny
cpanm File::HomeDir