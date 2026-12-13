# Simple Flask App

Aplikacja Dydaktyczna wyświetlająca imię i wiadomość w różnych formatach dla zajęć
o Continuous Integration, Continuous Delivery i Continuous Deployment.

- W projekcie wykorzystamy virtual environment, dla utworzenia hermetycznego środowisko dla aplikacji:

  ```
  # tworzymy hermetyczne środowisko dla bibliotek aplikacji:
  $ python -m venv .venv

  # aktywowanie hermetycznego środowiska
  $ source .venv/Scripts/activate
  $ pip install -r requirements.txt
  $ pip install -r test_requirements.txt

  # zobacz
  $ pip list
  ```

  Sprawdź: [tutorial venv](https://docs.python.org/3/tutorial/venv.html) oraz [biblioteki flask](http://flask.pocoo.org).

- Uruchamianie applikacji:

  ```
  # jako zwykły program
  $ python main.py

  # albo:
  $ PYTHONPATH=. FLASK_APP=hello_world flask run
  ```

- Uruchamianie testów (see: http://doc.pytest.org/en/latest/capture.html):

  ```
  $ PYTHONPATH=. py.test
  $ PYTHONPATH=. py.test --verbose -s
  ```

- Kontynuując pracę z projektem, aktywowanie hermetycznego środowiska dla aplikacji py:

  ```
  # deaktywacja
  $ deactivate
  ```

  ```
  # aktywacja 
  $ source .venv/Source/activate
  ```

- Integracja z TravisCI:

  ```
  # miejsce na twoje notatki
  ```

## Opis projektu i wdrożenia CI/CD

Aplikacja webowa napisana w języku Python (Flask) przygotowana w ramach laboratorium z przedmiotu *Narzędzia do automatyzacji budowy oprogramowania* (Weronika Zdanowicz).

### Uruchomienie i automatyzacja (`Makefile`)
* `make deps` – instalacja zależności projektu
* `make lint` – sprawdzenie jakości kodu (flake8 / pylint)
* `make test` – uruchomienie testów jednostkowych (`pytest`)
* `make run` – lokalne uruchomienie aplikacji
* `make docker_build` / `make docker_run` / `make docker_push` – budowa, uruchomienie oraz publikacja obrazu w repozytorium Docker Hub (`weronika86836/hello-world-printer`)

### Potok CI/CD (CircleCI + Azure)
Każdy push na gałąź `master` uruchamia w CircleCI workflow `build-deploy`:
1. **`build-and-test`** – instaluje zależności, uruchamia testy oraz linter, a następnie buduje obraz Docker i publikuje go na Docker Hubie z tagiem rewizji `SHA` oraz `latest`.
2. **`deploy`** – uwierzytelnia się bezhasłowo w chmurze Microsoft Azure (OIDC + Managed Identity), wdraża nową rewizję aplikacji w usłudze **Azure Container Apps** (`hello-world-printer`) i wykonuje test dymny (*Smoke test*).