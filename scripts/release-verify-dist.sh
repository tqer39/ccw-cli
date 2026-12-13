#!/usr/bin/env bash
# 公開後に、Release の asset と homebrew-tap の Formula が揃ったことを確かめる。
# .standards/repository.yml の release.verifyCommand から呼ぶ。
# release.sh は Release が既にあると公開を飛ばすので、goreleaser が途中で止まった版を
# 再実行で成功扱いにしないよう、配布物そのものを確かめる。
#
# 使い方: bash scripts/release-verify-dist.sh vX.Y.Z
# 環境変数: GH_REPO  操作するリポジトリ（release.sh が渡す）
set -euo pipefail

[ "$#" -eq 1 ] || {
  echo "usage: release-verify-dist.sh vX.Y.Z" >&2; exit 2
}
tag="$1"
version="${tag#v}"
: "${GH_REPO:?GH_REPO が必要（release.sh から呼ぶ）}"

fail() {
  echo "release: 中止: $*" >&2
  exit 1
}

# .goreleaser.yaml の builds（darwin/linux × amd64/arm64）と checksum に合わせる。
assets="$(gh release view "${tag}" --repo "${GH_REPO}" --json assets --jq '.assets[].name')"
for name in checksums.txt \
  "ccw_${version}_darwin_amd64.tar.gz" "ccw_${version}_darwin_arm64.tar.gz" \
  "ccw_${version}_linux_amd64.tar.gz" "ccw_${version}_linux_arm64.tar.gz"; do
  grep -qxF "${name}" <<<"${assets}" \
    || fail "Release ${tag} に ${name} がない。release.yml の run を確かめ、配布物を揃えてから再実行する"
done

formula="$(gh api repos/tqer39/homebrew-tap/contents/Formula/ccw.rb --jq .content | base64 --decode)"
grep -qxF "  version \"${version}\"" <<<"${formula}" \
  || fail "homebrew-tap の Formula/ccw.rb が ${version} になっていない"

echo "release: ${tag} の Release の asset と homebrew-tap の Formula を確かめた"
