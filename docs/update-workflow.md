# イメージ更新ワークフローの使用方法

このワークフローは、このリポジトリ内の予め設定しておいた `kustomization.yaml` の `images` フィールドを更新するためのワークフローです。

## 事前準備

このリポジトリで、下記操作を行なってください。

1. `.github/image-updater-allowlist.json` に情報を追記してください。
   各項目の内容は他のプロジェクトの設定を参考にしてください。
2. PR を作成し [@UniPro-tech/Kubernetes](https://github.com/orgs/UniPro-tech/teams/kubernetes) チームにレビューと GitHub Apps の Workflow Federation の設定を依頼してください。

### Kubernetes チームへ

GitHub Apps の設定を編集してやる必要があります。

1. [Kubernetes Image Updater](https://github.com/organizations/UniPro-tech/settings/apps/kubernetes-manifests-updater/workload_federation_policies) の設定ページへ移動する
2. ポリシーを追加する。下記に指定したもの以外はデフォルトで追加する
   - 名前: `<repo>/branch`
   - Repository: リクエストに準ずる
   - Workflow file: リクエストに準ずる
   - Branch: リクエストされたブランチのデフォルト
   - Trigger events: 基本的には `push` のみ

## プロジェクトリポジトリ側の設定

GitHub Workflow を作成します。

### Release Please のあるプロジェクト

Release Please のあるプロジェクトの設定例です。

[UniPro-tech/Lume:main:.github/workflows/update-manifests.yml](https://github.com/UniPro-tech/Lume/tree/main/.github/workflows/update-manifests.yml)
