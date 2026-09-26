.PHONY: install serve build docker

install:
	bundle install
	npm ci

serve:
	bundle exec jekyll serve --drafts

build:
	JEKYLL_ENV=production NODE_ENV=production bundle exec jekyll build --verbose

docker:
	docker compose up --build
