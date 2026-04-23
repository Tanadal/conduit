# Conduit

アプレンティス課題「Conduit」を実装しています。
現在は**ステップ2（記事のCRUD機能）**まで実装完了しています。

## 使用技術

* Ruby 3.3.6
* Ruby on Rails 8.0.0
* Haml (テンプレートエンジン)
* Importmap-rails (JavaScript管理)
* SQLite3 (開発環境データベース)

## ページ

* Articles
  * Home (articles/index.html.haml)
  * Create (articles/new.html.haml)
  * Edit (articles/edit.html.haml)
  * Article 詳細 (articles/show.html.haml)

## 機能

### CSSについて
* RealWorldの提供スタイルをベースに、`app/assets/stylesheets/conduit.scss` で管理。
* RealWorld指定の外部CDNからの読み込みエラーを回避するため、ローカルファイルにConduitテンプレが置いてあるgithubからscssファイルを読み込み、作成してます。(app/assets/stylesheets/counduit.scss等)

### 実装済み要件（ステップ2まで）
* `routes.rb` に記事関連のルーティングを設定
* 記事一覧表示機能（Home画面）
* 記事詳細表示機能
* 記事の新規投稿機能（Publish Articleボタンで保存）
* 記事の編集機能（既存の内容をフォームに表示・更新）
* 記事の削除機能（Delete Articleボタンによる物理削除）
* JavaScript (Turbo) による削除時の確認ダイアログ実装

## データベース設計

### articles
| column | type |
| --- | --- |
| id | integer |
| title | string |
| about | string |
| body | text |
| created_at | datetime |
| updated_at | datetime |

## 今後の実装予定
* ステップ3：ユーザー認証機能（Sign In / Sign Up）
* ステップ4：タグ機能・ページネーションの導入