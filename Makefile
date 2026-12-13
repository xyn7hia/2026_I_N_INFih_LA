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

.PHONY: docker_build docker_run

docker_build:
	docker build -t hello-world-printer .

docker_run: docker_build
	docker run \
		--name hello-world-printer-dev \
		-p 5000:5000 \
		-d hello-world-printer

TAG=$(USERNAME)/hello-world-printer:$(TAGNAME)
docker_push: docker_build
	@set -e; \
	trap 'docker logout' EXIT; \
	echo "$${DOCKER_PASSWORD}" | docker login --username $(USERNAME) --password-stdin; \
	docker tag hello-world-printer $(TAG); \
	docker push $(TAG)