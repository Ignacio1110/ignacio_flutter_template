# Declare which targets(task) don't need to generate target-file.
.PHONY: all

##

check_all_before_commit: fix format analyze_lint

all: analyze format fix run_dev ## Run default tasks. Run in `make` and has no target.

analyze: analyze_lint

help: ## Know all commands.
	@IFS=$$'\n' ; \
	help_lines=(`fgrep -h "##" $(MAKEFILE_LIST) | fgrep -v fgrep | sed -e 's/\\$$//'`); \
	for help_line in $${help_lines[@]}; do \
			IFS=$$'#' ; \
			help_split=($$help_line) ; \
      help_command=`echo $${help_split[0]} | sed -e 's/^ *//' -e 's/ *$$//'` ; \
			help_info=`echo $${help_split[2]} | sed -e 's/^ *//' -e 's/ *$$//'` ; \
			printf "%-30s    %s\n" $$help_command $$help_info ; \
	done

## --- Basic ---

## Clean the environment.
clean:
	@echo "⚡︎Cleaning the project..."

	@rm -rf pubspec.lock
	@rm -rf ios/Podfile.lock
	@rm -rf ios/Pods
	@rm -rf ios/.symlinks
	@rm -rf ios/Flutter/Flutter.framework
	@rm -rf ios/Flutter/Flutter.podspec
	@rm -rf ~/.pub-cache
	@flutter clean

	@echo "⚡︎Project clean successfully!"

get: ## Get pub packages.
	@echo "⚡︎Getting flutter pub..."

	@flutter pub get
	@cd ios && pod install
	@cd ios && pod update

	@echo "⚡︎Flutter pub get successfully!"

upgrade: ## Upgrade pub packages.
	@echo "⚡︎Upgrading flutter pub..."

	@flutter pub upgrade

	@echo "⚡︎Flutter pub upgrade successfully!"

init: get build_runner ## Generate the files after get the packages.
	@echo "⚡︎Flutter pub get and build_runner successfully!"

clean_get: clean get ## Get packages after cleaning the environment.
	@echo "⚡︎Flutter pub clean and get successfully!"

analyze_lint: ## Analyze the code and find issues.
	@echo "⚡︎Analyzing code..."

	@dart analyze . || (echo "Error in analyzing, some code need to optimize."; exit 99)

	@echo "⚡︎Code is perfect."

format: ## Format the code.
	@echo "⚡︎Formatting code..."

	@dart format ./lib

	@echo "⚡︎Code format successfully!"

fix: ## Fix the code.
	@echo "Fixing code..."

	@dart fix --dry-run
	@dart fix --apply

	@echo "⚡︎Code fix successfully!"

## --- Run ---

run_unit_test: ## Run unit tests.
	@echo "⚡︎Start running unit tests."

	@flutter test || (echo "Error in testing."; exit 99)

	@echo "⚡︎All unit tests are good!"

run_dev_debug: ## Run app in debug (dev flavor).
	@flutter run --debug --flavor dev --target ./lib/main_dev.dart || (echo "Error in running dev."; exit 99)

run_dev_release: ## Run app in release (dev flavor).
	@flutter run --release --flavor dev --target ./lib/main_dev.dart || (echo "Error in running release."; exit 99)

run_prod_debug: ## Run app in debug (prod flavor).
	@flutter run --debug --flavor prod --target ./lib/main_prod.dart || (echo "Error in running prod dev."; exit 99)

run_prod_release: ## Run app in release (prod flavor).
	@flutter run --release --flavor prod --target ./lib/main_prod.dart || (echo "Error in running prod release."; exit 99)

##
## --- Generate ---

build_runner: ## Run build_runner and generate files automatically.
	@echo "⚡︎Running build_runner..."

	@dart run build_runner build -d

	@echo "⚡︎Run build_runner and generate files successfully!"

build_watch: ## Run build_runner and generate files automatically.
	@echo "⚡︎Running build_runner watch..."

	@dart run build_runner watch -d

	@echo "⚡︎Run build_runner and generate files successfully!"

slang: ## Generate i18n files.
	@dart run slang

fluttergen: ## Generate asset files.
	@fluttergen -c pubspec.yaml
