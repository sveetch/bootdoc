.. _Cookiecutter: https://github.com/audreyr/cookiecutter
.. _Python: https://www.python.org
.. _virtualenv: https://virtualenv.pypa.io
.. _pip: https://pip.pypa.io


==================
Boot documentation
==================

A cookiecutter template to start a new documentation with Sphinx.


Install
*******

Vous devez au préalable avoir `Python`_>=3.10, `pip`_, `virtualenv`_ et Makefile.

Vous pouvez ensuite exécuter la commande suivante: ::

    make install


Usage
*****

Une fois installé, vous pouvez créer un nouveau projet avec la commande: ::

    make project

Un nouveau répertoire au nom de votre projet sera créé dans le répertoire ``dist/``,
vous pouvez déplacer le répertoire du projet où vous le souhaitez avant de l'installer.


Template options
****************

``project_title``
    Nom complet du projet qui est utilisé comme titre de la documentation.

``project_name``
    Nom du module à créer pour contenir votre project de documentation. Par défaut il
    est automatiquement construit d'après ``project_title`` mais vous pouvez le
    modifier si besoin. Ce doit être un nom de module Python valide.

``author_name``
    Le nom de l'auteur ayant créé la documentation.


Unicode support in PDF
**********************

La générateur PDF n'a pas un support intégral des plages Unicode, si vous utilisez des
caractères des plages non supportés les contenus contenant ce genre de caractères
seront partiellement tronqués.

Les caractères Emoji font partie de ces plages Unicode, n'en utilisez pas ou bien vous
devrez trouver une meilleur configuration pour générer la version PDF de la
documentation.
