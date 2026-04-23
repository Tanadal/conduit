class ArticlesController < ApplicationController
  def index
    @articles = Article.all
  end

  def new
    @article = Article.new
  end

  def edit
    @article = Article.find(params[:id])
  end

  def show
    @article = Article.find(params[:id])
  end

  # 16行目にあった end を消しました！

  def create
    @article = Article.new(article_params)
    if @article.save
      redirect_to articles_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
  # 1. まず、編集したい記事をデータベースから1件見つける
  @article = Article.find(params[:id])

  # 2. フォームから送られてきた新しい内容（article_params）で更新する
  if @article.update(article_params)
    # 3. 成功したら、その記事の詳細画面（show）へ移動する
    redirect_to article_path(@article)
  else
    # 4. 失敗したら、編集画面をもう一度出す
    render :edit, status: :unprocessable_entity
  end
  end

def destroy
  # 削除する記事を特定
  @article = Article.find(params[:id])
  # データベースから削除
  @article.destroy
  # 一覧画面に戻る（Rails 7以降は status: :see_other を推奨）
  redirect_to articles_path, status: :see_other
end

  private

  def article_params
    params.require(:article).permit(:title, :body, :description)
  end
end # クラスの終了は一番最後！
