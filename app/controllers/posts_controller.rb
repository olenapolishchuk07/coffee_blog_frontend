class PostsController < ApplicationController

  def index
    @posts = Post.all.order(created_at: :desc)
    @posts = @posts.where(category: params[:category]) if params[:category].present?
  end

  def show
    @post = Post.find(params[:id])
  end

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(post_params)
    if @post.save
      redirect_to posts_path, notice: "Рецепт успішно опубліковано!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @post = Post.find(params[:id])
  end

  def update
    @post = Post.find(params[:id])
    if @post.update(post_params)
      redirect_to post_path(@post), notice: "Зміни збережено!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @post = Post.find(params[:id])
    @post.destroy
    redirect_to posts_path, notice: "Запис видалено."
  end

  private

  def post_params
    params.require(:post).permit(:title, :body, :category)
  end
end
