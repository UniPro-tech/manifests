# ☸️ manifests

Kubernetes のマニフェストファイル群。

main ブランチの変更は、すべて FluxCD によって本番環境に適用されます。

## サービスのイメージ更新

> [!NOTE]
> WIP

## 開発環境

## セットアップ

このリポジトリでは [mise](https://mise.jdx.dev/) を使ってツールを管理しています。

1. miseをインストール・シェルで有効化
   - [Getting Started](https://mise.jdx.dev/getting-started.html) を参照
2. `mise run setup` を実行
   - 必要なツール・ファイル群がセットアップされます

## 書き方

原則として1アプリケーションごとに1つのディレクトリとしています。
ディレクトリ内には `kustomization.yaml` が設置されており、これを元にそれぞれのアプリケーションがデプロイされます。

それぞれのファイルの具体的な記述方法は、 [Kustomizeを使用したKubernetesオブジェクトの宣言的管理 | Kubernetes](https://kubernetes.io/ja/docs/tasks/manage-kubernetes-objects/kustomization/) などの公式ドキュメントや既存のディレクトリを参考にしてください。

また、このリポジトリの `main` ブランチを編集するには、Branch Protection により、PR 作成後、少なくとも1名以上の `Kubernetes` チームメンバーの承認が必要です。

### 既存アプリを編集する場合

1. 編集・追加・削除したいリソースのyamlファイルを操作します。
2. `/<app-name>/kustomization.yaml` の `resource` フィールドを必要に応じて更新します。

### アプリ自体を新しく追加する場合

1. 新しくディレクトリをルートに作り、リソースを記述します。このとき、ディレクトリ名は FluxCD における **アプリケーション名** となるため注意してください。
2. `./<app-name>/kustomization.yaml` から書いたリソースを適切に参照します。

## Secretの追加・編集方法

公開鍵暗号方式である [sops](https://getsops.io/docs/usage/identities/age/) と [age](https://github.com/FiloSottile/age) を使用しています。

これらは、[FluxCD に標準搭載された spos 復号機能](https://fluxcd.io/flux/guides/mozilla-sops/) によって本番環境に適用されます。

### 新規Secretの追加

1. Secretを書く
