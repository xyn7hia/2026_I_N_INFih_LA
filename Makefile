.PHONY: deps lint test run

deps:
	pip install -r requirements.txt
	pip install -r test_requirements.txt

lint:
	flake8 --exclude=.venv

test:
	PYTHONPATH=. pytest --verbose -s

run:
	python main.py
