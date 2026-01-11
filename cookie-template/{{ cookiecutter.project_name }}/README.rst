.. _Python: https://www.python.org
.. _virtualenv: https://virtualenv.pypa.io
.. _pip: https://pip.pypa.io

{{ '=' * cookiecutter.project_title|length }}
{{ cookiecutter.project_title }}
{{ '=' * cookiecutter.project_title|length }}


Install
*******

Base requirements are `Python`_>=3.10, `pip`_, `virtualenv`_ and Makefile.

Then you can start to install this project: ::

    make install


Usage
*****

Le projet contient un Makefile avec toute les commandes nécessaires dont la commande
principale pour générer la documentation (avec les rapports d'analyses) en HTML: ::

    make html

Une version similaire existe pour générer la version PDF: ::

    make pdf

La version HTML est la version de référence pour rédiger la documentation et pour ce
faire vous pouvez démarrer un serveur simple qui servira la documentation HTML avec la
commande suivante: ::

    make livedoc

Il est nécessaire au préalable de construire la documentation HTML au moins une fois
avant de lancer ce serveur. De plus le serveur surveille les sources et reconstruit la
documentation lorsque ses sources sont modifiées.
