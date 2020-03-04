default: sync
	@echo "# log: $@: $^"

port?=8888
url?=http://localhost:${port}

help:
	@echo "### Usage:"
	@echo "# make sync"
	@echo "# make start"
	@echo "# make docker"

sync:
	-git.sh op wip
	git fetch --all
	git rebase -i team/master
	git difftool remotes/origin/master
	git push team
	git push to

setup:
	sudo apt-get install ruby
	sudo apt-get install ruby`ruby -e 'puts RUBY_VERSION[/\d+\.\d+/]'`-dev
	gem install gollum

start:
	ls *.md
	gollum --port ${port}

open:
	x-www-browser ${url}

build:
	sync

docker: docker-compose.yml
	-git commit -sam 'WIP: '
	docker-compose up --build

%.odt: %.md
	pandoc -f markdown -t odt < $< > $@

%.html: %.md
	pandoc -f markdown -t html < $< > $@

