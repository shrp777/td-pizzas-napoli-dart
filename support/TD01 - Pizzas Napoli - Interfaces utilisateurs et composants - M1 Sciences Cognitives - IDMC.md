# TD 01 - Pizzas Napoli

## **Interfaces utilisateurs et composants**

# **Contexte**

Votre projet consiste à concevoir et à développer une application mobile *cross-platform* avec le *SDK Flutter* et le langage *Dart* pour *"O'Munaciello"*, une pizzeria fictive du centre historique de Naples.
Forte de son succès, la pizzeria souhaite proposer à ses clients une solution de commande en ligne afin de fluidifier la logistique : préparation, livraison, gestion des stocks, suivi…

L'application s'adressera exclusivement aux utilisateurs *front office*. Elle permettra de créer un compte client, consulter la carte des pizzas et passer commande.  
L'application sera exécutée sur la plateforme de votre choix (émulateur de smartphone *Android* et/ou *iOS*).

# **Objectifs**

* Savoir employer les **types de données proposés par le langage *Dart***,  
* Comprendre le principe ***Null Safety***,  
* Appliquer les concepts de ***Programmation Orientée Objet***,  
* Créer des **classes avec constructeurs nommés** (*required*),  
* Utiliser des ***enums***,  
* Écrire des ***getters*** (*accesseurs*) pour accèder à des propriétés privées ou des ***propriétés calculées***,  
* Implémenter le *pattern* ***copyWith*** afin d'appliquer le **principe d'immutabilité**,  
* Manipuler des **listes** avec les méthodes ***fold*****, *where*, *map*, *indexWhere****,*  
* Appliquer un ***mapping*** entre les données *JSON* fournies par l'API et les modèles de données *Dart*.

# **Mise en place du projet Dart**

Dans un premier temps, vous allez travailler dans un **projet *Dart*** (sans *Flutter*). L'objectif est de vous familiariser avec le langage *Dart* et le modèle métier (cf. diagramme *UML* ci-après) sans vous préoccuper de *Flutter*.
Les classes réalisées dans ce TD seront utilisées sans modification dans les TD suivants qui intégreront *Flutter*.

Créez le projet ***Dart*** et ouvrez-le dans votre éditeur de code. Dans l'exemple ci-dessous, le projet est ouvert avec *VS Code.* Vous pouvez utiliser un autre éditeur de code.

A noter : le caractère ***"$"*** est informatif, il ne doit pas être saisi dans la commande. La présence de ce caractère en début d'instruction signifie qu'il s'agit d'une commande à saisir dans le terminal avec un utilisateur qui n'a pas besoin de disposer du rôle *root*.

Les commandes dans le terminal doivent toujours être réalisées depuis la racine du dossier du projet.

| $ dart create pizzas\_napoli $ cd pizzas\_napoli $ code .                                                 \# ← si VS Code utilisé |
| :---- |

Structure générée par la commande initiale $ **dart create \<nom-du-projet\>** :  
**pizzas\_napoli/**  
**├── bin/**  
**│   └── pizzas\_napoli.dart   \# point d'entrée du programme (*main*)**  
**├── lib/**  
**│   └── pizzas\_napoli.dart**  
**├── test/**  
**│   └── pizzas\_napoli\_test.dart**  
**└── pubspec.yaml**

Organisez vos futurs fichiers sources dans le dossier **lib/** selon cette structure :  
**lib/**  
**├── models/**  
**│   ├── cart\_item.dart**  
**│   ├── cart.dart**  
**│   ├── menu.dart**  
**│   ├── order\_status.dart**  
**│   ├── order.dart**  
**│   ├── pizza\_base.dart**  
**│   ├── pizza\_category.dart**  
**│   ├── pizza.dart**  
**│   └── user.dart**  
**└── pizzas\_napoli.dart**

Attention, en *Dart*, les fichiers doivent toujours être nommés en ***snake\_case***.  
Les noms de classe doivent être nommés en ***PascalCase***.  
Les noms de variables, fonctions et méthodes doivent être nommés en ***camelCase***.  
Pour exécuter le projet via son point d'entrée : $ **dart run**
Pour exécuter directement un fichier : $ **dart run bin/pizzas\_napoli.dart**

# **Structure de l'API REST**

L'*API REST* conçue avec le ***CMS Headless Directus*** est mise à votre disposition à cette adresse [https://pizzas.shrp.dev](https://pizzas.shrp.dev)

* *Endpoint* principal : HTTP GET [https://pizzas.shrp.dev/items/pizzas](https://pizzas.shrp.dev/items/pizzas)  
* *URL* d'une image d'illustration associée à une pizza : <https://pizzas.shrp.dev/assets/**{image\_id}>**

Dans l'*URL* ci-dessus la valeur entourée par des accolades est **variable**.

| // GET /items/pizzas {   "data": \[ {   "id": "d088b172-ec12-44c9-8ca2-1d7096204316",   "name": "Margherita",   "price": 7,   "base": "Tomate",   "ingredients": \["Mozzarella", "Basilic"\],   "image": "6bd2f684-64fa-482c-a25f-81438064549e",   "category": "tradition" }, {...}, {...}   \] } |
| :---- |

## Menu des pizzas disponibles

| Nom | Prix | Base | Catégorie |
| :---- | :---- | :---- | :---- |
| Margherita | 7 € | Tomate | tradition |
| Marinara | 6 € | Tomate | tradition |
| Regina | 9 € | Tomate | tradition |
| Calabrese | 10 € | Tomate | contemporaine |
| Diavola | 10 € | Tomate | contemporaine |
| Rustica | 11 € | Tomate | contemporaine |
| Romana | 11 € | Tomate | contemporaine |
| Siciliana | 11 € | Tomate | contemporaine |
| Quattro Stagioni | 12 € | Tomate | contemporaine |
| Quattro Formaggi | 12 € | Crème | contemporaine |
| Rucola | 12 € | Nature | contemporaine |
| Pescatora | 12 € | Tomate | contemporaine |
| Ortolana | 12 € | Tomate | végétarienne |

Dans les prochains TD, les données pourront provenir :

* soit d’une source locale (*Menu*).  
* soit d’une *API* distante.

# **Syntaxe Dart**

## Types de base et Null Safety

*Dart* est un langage fortement typé. Chaque variable possède un type *déclaré* ou *inféré* par le compilateur. Cette caractéristique est une garantie de cohérence et de performance du programme.

Par défaut, une variable ne peut pas valoir la valeur ***null***. Pour autoriser la valeur ***null***, on fait suivre le type par un point d'interrogation (ex: *String?*).

String? id;

Ci-dessus la variable ***id*** peut être de type ***String*** ou ***null***.

Les types de base disponibles sont :

* ***String*** (chaîne de caractères),
* ***int*** (entier),
* ***double*** (nombre décimal),
* ***bool*** (booléen : true ou false),
* et les ***types génériques List\<T\>*** et ***Map\<K,V\>***.

* Le mot-clé ***var*** permet à *Dart* d'inférer le type automatiquement.
* Les mot-clé ***final*** et ***const*** désignent une variable qui ne peut être assignée qu'une seule fois.
* La valeur d'une constante définie avec le mot clé ***const*** est connue au moment de l'écriture du programme tandis qu'elle est résolue à l'exécution du programme lorsqu'elle est déclarée avec le mot clé ***final***. Dans tous les cas, la valeur est **immuable**.

Les opérateurs liés au principe ***Null Safety*** :

* **??** retourne la valeur de gauche si la valeur de gauche est *non-null*, sinon retourne la valeur de droite,
* **?.** permet d'accéder à une propriété ou méthode sur une valeur potentiellement *null* sans provoquer d'erreur.  
* **\!.** permet de forcer l'accès à une propriété ou méthode sur une valeur potentiellement égale à *null*, ce qui peut provoquer une erreur si la valeur est effectivement égale à *null*.

## Constructeurs nommés et paramètres requis

En *Dart*, les **paramètres d'un constructeur** de classe, d'une méthode ou d'une fonction peuvent être **positionnels** ou **nommés** (placés entre accolades). Un paramètre nommé est optionnel par défaut. Le mot-clé ***required*** rend la transmission de valeur obligatoire.

La syntaxe ***required this.attribut*** dans un constructeur de classe est un **raccourci** : elle déclare le paramètre et assigne directement l'attribut correspondant.

Dans une classe, le mot clé l'emploi du mot clé ***this*** est optionnel (excepté dans un constructeur avec syntaxe raccourcie, cf. ci-avant).

## Getters

Un ***getter*** (accesseur) est une ***propriété calculée***.

Un *getter* se déclare avec le mot-clé ***get***.
Il s'appelle sans parenthèses, comme un attribut classique.
Par convention, on préfère employer un ***getter*** à une méthode sans paramètre quand la valeur retournée représente une caractéristique de l'objet, qu'il s'agisse d'accéder à la valeur d'un attribut privé ou d'une caractéristique calculée (ex: concaténation, calcul, formattage…).

## copyWith

Flutter favorise **l'immutabilité** des données (concept issu de la *Programmation Fonctionnelle* et du *Paradigme Déclaratif*) : on ne modifie pas un objet, on crée un nouvel objet avec les attributs souhaités modifiés.
Pour ce faire, le *pattern* ***copyWith*** est la convention : la méthode accepte tous les attributs comme paramètres nommés optionnels et **retourne une nouvelle instance**. Pour chaque attribut, elle utilise la valeur passée en paramètre si elle n'est pas nulle, sinon conserve la valeur de l'instance courante grâce à l'opérateur ***??***

## Méthodes sur les listes

*Dart* propose des méthodes inspirées de la *Programmation Fonctionnelle* et du *Paradigme Déclaratif* sur les listes. Ces méthodes itératives permettent d'éviter l'emploi de boucles impératives pouvant provoquer des effets de bord à l'exécution.

* ***fold(valeurInitiale, (accumulateur, element) \=\> ...)*** : parcourt toute la liste et accumule une valeur. Ex: utile pour calculer un total.  
* ***where((element) \=\> condition)*** : retourne un ***Iterable*** contenant uniquement les éléments satisfaisant la condition.  
* ***map((element) \=\> transformation)*** : retourne un ***Iterable*** où chaque élément a été transformé.  
* ***indexWhere((element) \=\> condition)*** : retourne l'index du premier élément satisfaisant la condition, ou \-1 si aucun élément ne convient.  
* ***toList()*** : convertit un ***Iterable*** en ***List*** concrète.  
* ***\[...liste, nouvelElement\]*** \- opérateur ***spread*** : crée une nouvelle liste en étendant la liste existante et en ajoutant un élément.

## Factory constructor

Un ***factory constructor*** est un **constructeur de classe nommé** proposé par une classe en alternative au constructeur de classe générique.
Un ***factory constructor*** est préfixé par le mot-clé ***factory***. Il peut effectuer des calculs ou des transformations avant de construire l'objet. Il est courant d'utiliser ce type de constructeur pour construire un objet à partir d'un format de données tiers (ex: depuis un *Map JSON* par exemple) ou depuis un autre objet du *Domaine* (ex: pour gérer une relation).

# **1 \- Variables et fonctions**

Cet exercice vous permet de vous familiariser avec le projet et la syntaxe Dart de base avant d'aborder les classes.

Écrivez l'intégralité du code dans la fonction ***main()*** du fichier **bin/pizzas\_napoli.dart** (point d'entrée du programme) et exécutez-le avec la commande $ **dart run** (dans le terminal) après chaque question.

* Déclarez les variables suivantes avec le type *Dart* approprié :
* le nom d'une pizza (ex: *Margherita)*,
* le prix d'une pizza (ex: le prix de la pizza *Margherita*),
* la disponibilité (vraie ou faux),
* la description *nullable* initialisée à *null*.
* Affichez les valeurs dans le terminal avec la fonction ***print***.  
* Tentez d'assigner *null* à une variable *non-nullable*. Observez le message d'erreur du compilateur. Corrigez en utilisant le type *nullable* approprié.  
* Déclarez une liste ***ingredients*** ne pouvant contenir que des items de type chaînes de caractères, avec les ingrédients de la pizza *Diavola* (*Saucisson Piquant, Origan, Olives Noires*).
* Affichez dans le terminal, par programmation :
  * le nombre d'ingrédients contenus dans la liste,
  * vérifiez si *Mozzarella* est présente dans la liste.  
* Écrivez une fonction ***buildImageUrl*** qui prend **2 paramètres nommés requis** (*baseUrl* et *imageId*) et retourne l'*URL* complète de l'image.
* Testez la fonction avec le valeur de ***baseUrl*** de l'*API* (<https://pizzas.shrp.dev>) et un *UUID* (ex: 79e11824-6a06-412c-9508-c5a446aa9e38). Le résultat attendu doit être : <https://pizzas.shrp.dev/assets/79e11824-6a06-412c-9508-c5a446aa9e38>  
* Écrivez une fonction ***formatPrice*** prenant en paramètre une valeur ***price*** de type ***int*** et un paramètre optionnel ***currency*** (par défaut  *'€'*). La fonction retourne une chaîne formatée.
* Testez avec différentes devises (attention, la devise "$" étant un caractère utilisé dans Dart pour effectuer des interpolations de chaînes de caractères, il est nécessaire d'échapper le caractère : "\\$").

Assurez-vous de bien comprendre la différence :

* entre une variable précédée du mot clé *final* et une variable précédée du mot clé *var*,
* entre *String* et *String?*

**Chaque erreur de compilation affichée dans le terminal est un message d'aide : prenez l'habitude de lire attentivement ces messages avant de corriger.**

**Consultez également l'onglet *"problèmes"* dans votre éditeur de code.**

# **2 \- Enums et classe Pizza**

Vous allez créer :

* l'enum ***PizzaBase*** (lib/models/pizza\_base.dart),  
* l'enum ***PizzaCategory*** (lib/models/pizza\_category.dart)  
* la classe ***Pizza*** dans lib/models/pizza.dart.

Importez ces fichier dans bin/pizzas\_napoli.dart pour tester vos classes.

## 2.1  Énumérations

* Créez l'***enum*** ***PizzaBase*** avec 3 valeurs possibles :
  * *tomate,*
  * *creme,*
  * *nature.*

  Ces valeurs correspondent à l'attribut ***base*** du ***JSON*** retourné par l'API.

* Créez l'***enum*** ***PizzaCategory*** avec 3 valeurs possibles :
  * *tradition,*
  * *contemporaine,*
  * *vegetarienne.*
* Ces valeurs correspondent à l'attribut ***category*** du ***JSON*** retourné par l'*API*.  
* Écrivez une fonction ***baseLabel(PizzaBase base)*** qui retourne le libellé en français de chaque *base* (ex : *"Sauce tomate"*) en utilisant une structure conditionnelle *switch*. Vérifiez que le compilateur signale une erreur si vous omettez un cas.

## 2.2  Classe Pizza

Créez la classe ***Pizza*** avec les attributs suivants, tous précédés par le mot clé  ***final*** :

* ***id*** : chaîne de caractères (identifiant unique de type *UUID*).  
* ***name*** : chaîne de caractères (nom de la pizza).  
* ***price*** : nombre (prix en €).  
* ***base*** : valeur appartenant à l'*enum* ***PizzaBase***.  
* ***ingredients*** : liste ne pouvant contenir que des items de type chaîne de caractères.  
* ***imageId*** : chaîne de caractères nullable (l'image peut être absente).  
* ***category*** : valeur appartenant à l'*enum* ***PizzaCategory***.

La classe doit exposer :

* Un **constructeur** avec tous les paramètres nommés sachant que ***imageId*** est optionnel (soit, non *required*).  
* Un *getter* ***imageUrl*** qui retourne *null* si ***imageId*** est *null*, sinon construit l'URL complète : **<https://pizzas.shrp.dev/assets/{imageId}>**  
* Un *getter* ***formattedPrice*** qui retourne le prix suivi du symbole €.  
* Un *getter* ***isVegetarian*** qui retourne ***true*** si la *catégorie* est *végétarienne*.  
* Un *getter* ***baseLabel*** qui retourne le libellé français de la ***base***.  
* La méthode ***copyWith*** qui retourne une copie de la pizza avec les attributs fournis modifiés.  
* Un *override* de ***toString*** affichant le *nom*, le *prix formaté* et la *catégorie* de l'objet.

* Instanciez la pizza *Margherita* avec ses données réelles (cf. tableau de l'API).  
* Vérifiez que ***imageUrl*** retourne la bonne *URL* complète.  
* Créez une copie de la pizza *Margherita* avec un prix de 5 € via ***copyWith***. Vérifiez que l'original est inchangé.  
* Vérifiez que ***isVegetarian*** retourne ***false*** pour la pizza *Margherita* et ***true*** pour la pizza *Ortolana*.

# **3 \- CartItem et Cart**

***CartItem*** représente une ligne de panier (une pizza \+ une quantité).
***Cart*** est l'ensemble du panier.
Créez lib/models/cart\_item.dart et lib/models/cart.dart.

L'immutabilité est au cœur de la conception : aucune méthode ne modifie l'objet courant, toutes retournent un nouvel objet.

## 3.1  Classe CartItem

Créez la classe ***CartItem*** avec deux attributs précédés du mot clé ***final*** :

* ***pizza*** de type ***Pizza***,
* ***quantity*** de type entier.

La classe doit exposer :

* Un constructeur avec les deux paramètres nommés requis.  
* Un ***getter*** ***subtotal*** qui retourne le prix total de la ligne (prix unitaire × quantité), de type entier.  
* Un ***getter formattedSubtotal*** qui retourne le sous-total suivi du symbole €.  
* La méthode ***copyWith*** selon le même pattern que ***Pizza***.  
* Un ***override*** de ***toString***.

## 3.2  Classe Cart

Créez la classe ***Cart*** avec un seul attribut *final* : ***items*** (liste ne pouvant contenir que des valeurs de type ***CartItem***), initialisé par défaut à une liste vide.

***Getters*** **à implémenter :**

* ***total*** (entier) : somme des sous-totaux de tous les articles, calculée avec ***fold***,  
* ***itemCount*** (entier) : nombre total d'articles (somme des quantités), calculé avec ***fold***,  
* ***isEmpty*** (valeur booléenne) : ***true*** si le panier ne contient aucun article,  
* ***formattedTotal*** (chaîne de caractères) : valeur de ***total*** formaté avec le symbole €

**Méthodes à implémenter (chacune retourne un nouveau Cart) :**

* ***addItem(Pizza pizza, {int quantity \= 1})*** : si la pizza est déjà dans le panier (même id), incrémente d'une unité sa quantité, sinon l'ajoute comme nouvel article. Utilisez la méthode ***indexWhere*** pour tester la présence.  
* ***removeItem(String pizzaId)*** : retourne un nouveau ***Cart*** sans l'article correspondant à cet id. Utilisez la méthode ***where***.  
* ***updateQuantity(String pizzaId, int quantity)*** : met à jour la quantité. Si la nouvelle quantité est inférieure ou égale à zéro, supprime l'article (déléguer à ***removeItem***). Utilisez la méthode ***map***.  
* ***clear()*** : retourne un ***Cart*** vide.  
* ***contains(String pizzaId) (bool)*** : retourne true si une pizza avec cet id se trouve dans le panier.

* Créez un panier vide, ajoutez la pizza *Margherita*, puis ajoutez-la de nouveau. Vérifiez que ***itemCount*** vaut 2 et non 1\.  
* Ajoutez la pizza *Diavola*. Vérifiez que ***itemCount*** vaut 3 et que ***total*** vaut 24\.  
* Mettez à jour la quantité de *Margherita* à 1 et vérifiez que *total* vaut 17\.  
* Mettez à jour la quantité à 0\. Vérifiez que la pizza *Margherita* a disparu du panier.  
* Videz le panier et vérifiez que ***isEmpty*** retourne **true**.

## 4 \- User et Order

***User*** représente l'utilisateur authentifié.
***Order*** représente une commande passée.

Créez lib/models/user.dart et lib/models/order.dart. Le ***factory constructor*** ***Order.fromCart*** permet de créer une commande directement depuis l'état courant du panier.

### 4.1  Classe User

Créez la classe ***User*** avec les attributs précédés par le mot clé final suivants :

* ***id*** (String),
* ***email*** (String),
* ***firstName*** (String),
* ***lastName*** (String).

Tous sont ***required***.

Ajoutez un *getter* ***fullName*** qui concatène le prénom et le nom.

### 4.2  Enum OrderStatus

Créez l'***enum*** ***OrderStatus*** avec les valeurs suivantes :

* ***pending*** (en attente),
* ***confirmed*** (confirmée),
* ***preparing*** (en préparation),
* ***ready*** (prête),
* ***delivered*** (livrée),
* ***cancelled*** (annulée).

### 4.3  Classe Order

Créez la classe ***Order*** avec les attributs ***final*** suivants :

* ***id*** : chaîne de caractère,  
* ***user*** : ***User***,  
* ***items*** : liste ne pouvant contenir que items de type ***CartItem***,  
* ***total*** : nombre,  
* ***status*** : ***OrderStatus***,  
* ***createdAt*** : ***DateTime***.

La classe doit exposer :

* Un constructeur avec tous les paramètres nommés ***required***.  
* Un ***getter*** ***itemCount*** calculé avec ***fold***.  
* Un ***getter isActive*** **(bool)** qui retourne true si le statut est ***pending***, ***confirmed*** ou ***preparing***, sinon ***false***.  
* Un ***factory constructor Order.fromCart*** qui prend ***id (String), user (User)*** et ***cart (Cart)*** comme paramètres nommés ***required***, et construit un ***Order*** dont la valeur de ***status*** est ***OrderStatus.pending*** et ***createdAt*** est l'instant présent obtenu via une méthode de la classe ***DateTime***.

* Créez un ***User***, un ***Cart*** non vide, puis un ***Order*** via ***Order.fromCart***.  
* Vérifiez que ***isActive*** retourne ***true***.  
* Écrivez une ***fonction statusLabel(OrderStatus status)*** qui retourne le libellé français de chaque statut passé en paramètre.
