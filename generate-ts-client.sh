#!/bin/bash
# Usage: ./generate-ts-client.sh [release version]
set -euo pipefail
cd "$(dirname "$0")"
sdk=formkiq-client-sdk-typescript
version=${1:-$(node -p "require('./$sdk/package.json').version")}
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "Expected X.Y.Z" >&2; exit 1; }

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
spec=docs/openapi/openapi-jwt.yaml
tag=v$version
if git -C ../formkiq-core show-ref --verify --quiet "refs/tags/$tag" 2>/dev/null; then
  git -C ../formkiq-core show "refs/tags/$tag:$spec" > "$work/spec.yaml"
else
  curl -fsSL "https://raw.githubusercontent.com/formkiq/formkiq-core/refs/tags/$tag/$spec" -o "$work/spec.yaml"
fi
grep -Fxq "  version: $version" "$work/spec.yaml" || { echo "Spec version mismatch" >&2; exit 1; }

# Stage generation so templates cannot overwrite the maintained npm and TypeScript settings.
out=$work/client
openapi-generator generate -i "$work/spec.yaml" -g typescript-axios -o "$out" \
  --additional-properties="supportsES6=true,withInterfaces=true,npmName=@formkiq/client-sdk-typescript,npmVersion=$version"
grep -Fq "The version of the OpenAPI document: $version" "$out/api.ts"

# Keep the hand-written introductions and example in the two READMEs.
for readme in README.md "$sdk/README.md"; do
  sed '/^### Consuming/,$d' "$readme" > "$work/README.md"
  sed -n '/^### Consuming/,$p' "$out/README.md" >> "$work/README.md"
  grep -Fq "@formkiq/client-sdk-typescript@$version" "$work/README.md"
  cp "$work/README.md" "$readme"
done
cp "$out"/*.ts "$sdk/"
cp "$out"/docs/*.md "$sdk/docs/"
cp "$out"/.openapi-generator/{FILES,VERSION} "$sdk/.openapi-generator/"
cd "$sdk"
npm version "$version" --no-git-tag-version --ignore-scripts --allow-same-version
