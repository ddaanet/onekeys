import 'plugin-dev/release.just'

precommit: check-refs check-size check-frontmatter check-modes
	jq . .claude-plugin/plugin.json > /dev/null
	jq . hooks/hooks.json > /dev/null
	bash -n scripts/*.sh
	shellcheck scripts/*.sh tests/*.sh
	bash tests/hook-test.sh

# Checks that run before a release. Add slow or paid checks here.
prerelease: precommit
